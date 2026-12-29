#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")"
backend=../rosemary-and-thyme-backend
frontend=../rosemary-and-thyme-frontend
work=$(mktemp -d)
cleanup() {
  if [[ -n ${ui_pid:-} ]]; then kill "$ui_pid" 2>/dev/null || true; fi
  if [[ -n ${api_pid:-} ]]; then kill "$api_pid" 2>/dev/null || true; fi
  if [[ -n ${proxy_pid:-} ]]; then kill "$proxy_pid" 2>/dev/null || true; fi
  if [[ -n ${services_pid:-} ]]; then kill "$services_pid" 2>/dev/null || true; fi
  if [[ -f $work/db/postmaster.pid ]]; then pg_ctl -D "$work/db" -m fast stop; fi
  rm -rf -- "$work"
}
trap cleanup EXIT
for port in 4818 4819 4820 4821 4822 55482; do
  if (echo >/dev/tcp/127.0.0.1/"$port") 2>/dev/null; then
    echo "Port $port already in use" >&2
    exit 1
  fi
done

export DB_USER=user DB_PASSWORD=$(openssl rand -hex 20)
export DB_URL=jdbc:postgresql://127.0.0.1:55482/postgres
printf '%s\n' "$DB_PASSWORD" >"$work/password"
initdb -D "$work/db" -U "$DB_USER" --pwfile="$work/password" --auth=scram-sha-256 --locale=C.UTF-8 >/dev/null
pg_ctl -D "$work/db" -l "$work/db.log" -o "-h 127.0.0.1 -p 55482 -k $work" start
node --input-type=module <<'JS'
import pg from "pg"
import { readFile } from "node:fs/promises"
const db = new pg.Client({
  host: "127.0.0.1", port: 55482, database: "postgres",
  user: process.env.DB_USER, password: process.env.DB_PASSWORD,
})
await db.connect()
try {
  for (const file of ["db/schema.sql", "db/ingredients/catalog.sql", "docker/seed.sql", "src/test/sql/ingredients.sql"]) {
    await db.query(await readFile("../rosemary-and-thyme-backend/" + file, "utf8"))
  }
  // Model delivered credentials without contacting an external mail provider.
  await db.query(`
    INSERT INTO app_auth.users (id, password, username, username_normalized, email, email_verified)
    SELECT gen_random_uuid(), password, 'E2E User', 'e2e user', 'test@example.com', false
    FROM app_auth.users WHERE email = 'seed-ana@example.com';

    INSERT INTO app_auth.email_verification_tokens (user_id, token_hash, expires_at)
    SELECT id, encode(sha256(convert_to(id::text || ':123456', 'UTF8')), 'hex'), now() + interval '1 hour'
    FROM app_auth.users WHERE email = 'test@example.com';

    INSERT INTO app_auth.password_reset_tokens (user_id, token_hash, expires_at)
    SELECT id, encode(sha256(convert_to(repeat('a', 43), 'UTF8')), 'hex'), now() + interval '1 hour'
    FROM app_auth.users WHERE email = 'test@example.com';
  `)
} finally {
  await db.end()
}
JS

(cd "$backend" && ./gradlew jooqCodegen && ./gradlew installDist)
(cd "$frontend" && pnpm build)
export FRONTEND_URL=http://127.0.0.1:4819 API_URL=http://127.0.0.1:4818
export PRIVATE_KEY=$(openssl genpkey -algorithm RSA 2>/dev/null | sed '/^-/d' | tr -d '\n')
export RESEND_API_KEY=test RESEND_FROM=test@example.com
export S3_ACCOUNT_ID=test S3_ACCESS_KEY_ID=test S3_SECRET_ACCESS_KEY=test S3_BUCKET=test
export CLIENT_ID=test CLIENT_SECRET=test
export RECIPE_MEDIA_WORKER_URL=http://127.0.0.1:4820
if [[ ${BROWSER:-chromium} == webkit ]]; then
  export RECIPE_MEDIA_WORKER_URL=https://127.0.0.1:4821
  export NODE_EXTRA_CA_CERTS="$work/cert.pem"
fi
openssl req -x509 -newkey rsa:2048 -nodes -days 1 -subj /CN=localhost -addext subjectAltName=IP:127.0.0.1 \
  -keyout "$work/key.pem" -out "$work/cert.pem" 2>/dev/null
keytool -importcert -noprompt -file "$work/cert.pem" -keystore "$work/trust.p12" -storepass changeit
sed -e '/^google:/a\  issuer: "https://127.0.0.1:4821"' \
    -e '/^s3Client:/a\  endpoint: "$RECIPE_MEDIA_WORKER_URL"' \
    -e '/^resend:/a\  baseUrl: "http://127.0.0.1:4820"' \
    "$backend/src/main/resources/application.yaml" >"$work/application.yaml"
node services.js "$work" &
services_pid=$!
node secure-ui.js "$work" &
proxy_pid=$!

start_api() {
  JAVA_OPTS="-Djavax.net.ssl.trustStore=$work/trust.p12 -Djavax.net.ssl.trustStorePassword=changeit" \
    "$backend/build/install/backend/bin/backend" -config="$work/application.yaml" -host=127.0.0.1 -port=4818 >"$work/api.log" 2>&1 &
  api_pid=$!
  wait_for_service "$api_pid" "$API_URL/languages" "$work/api.log"
}
(cd "$frontend" && HOST=127.0.0.1 PORT=4819 exec node dist/server/node.js) >"$work/ui.log" 2>&1 &
ui_pid=$!

wait_for_service() {
  for attempt in {1..60}; do
    if ! kill -0 "$1" 2>/dev/null; then break; fi
    if curl --max-time 2 -fs "$2" >/dev/null; then return; fi
    sleep 1
  done
  tail -50 "$3" >&2
  exit 1
}
wait_for_service "$services_pid" "http://127.0.0.1:4820/state" "$work/api.log"
start_api
wait_for_service "$ui_pid" "$FRONTEND_URL/auth" "$work/ui.log"
npm run test:running

# Both production jobs run at startup. Move fixture deadlines instead of sleeping for days.
for phase in prepare retry; do
  node maintenance.js "$phase"
  kill "$api_pid"
  wait "$api_pid" || true
  start_api
done
node maintenance.js verify
