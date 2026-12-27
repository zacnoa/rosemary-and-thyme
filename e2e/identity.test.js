import test from "node:test"
import assert from "node:assert/strict"
import { request } from "playwright"
import { client, credentials } from "./client.js"
import { sql, state, control } from "./fixtures.js"

test("register, expire code, resend, verify, expire session and reset using delivered mail", async () => {
  const send = client()
  const username = "Tester" + crypto.randomUUID().slice(0, 8)
  const email = username.toLowerCase() + "@example.com"
  const password = "LocalTest!12345"
  const messages = async () => (await state()).mail.filter(message => message.to.includes(email))
  const expire = async table => {
    const result = await sql(`UPDATE app_auth.${table} SET expires_at = now() - interval '1 minute'
      WHERE user_id = (SELECT id FROM app_auth.users WHERE email = $1)`, [email])
    assert.ok(result.rowCount > 0)
  }
  const register = await send("POST", "/auth/register", 200, { email, username, password })
  assert.equal(register.data.emailSent, true)
  const code = index => messages().then(list => list[index].text.match(/\b\d{6}\b/)[0])
  const verify = async (index, status) => send("POST", "/auth/verify-email", status, { email, code: await code(index) })
  await expire("email_verification_tokens")
  await verify(0, 400)
  await send("POST", "/auth/verify-email/resend", 200, { email })
  await verify(1, 200)
  await send("GET", "/user/aboutme")
  await expire("sessions")
  await send("GET", "/user/aboutme", 401)
  const newPassword = password + "new"
  for (const status of [400, 200]) {
    await send("POST", "/auth/password-reset/request", 200, { email })
    const link = (await messages()).at(-1).text.match(/http[^\s]+/)[0]
    const token = new URL(link).searchParams.get("token")
    assert.ok(token)
    if (status === 400) await expire("password_reset_tokens")
    await send("POST", "/auth/password-reset/confirm", status, { token, newPassword })
  }
  await send("POST", "/auth/login", 401, { email, password })
  await send("POST", "/auth/login", 200, { email, password: newPassword })
})

test("OIDC creates an account and links an existing account to its matching identity", async t => {
  const api = await request.newContext({ baseURL: "http://127.0.0.1:4818", ignoreHTTPSErrors: true })
  t.after(() => api.dispose())
  const me = async () => {
    const response = await api.get("/user/aboutme")
    assert.equal(response.status(), 200)
    return response.json()
  }
  async function google(link = false) {
    const response = link ? await api.post("/auth/google/link") : await api.get("/auth/google")
    assert.equal(response.status(), 200)
    return me()
  }
  const email = "google@example.com"
  await control({ email })
  assert.equal((await google()).email, email)
  await api.post("/auth/logout")
  const data = credentials("ana")
  await api.post("/auth/login", { data })
  const original = await me()
  await control({ email: data.email })
  assert.equal((await google(true)).id, original.id)
  await api.post("/auth/logout")
  assert.equal((await google()).id, original.id)
})
