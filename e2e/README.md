# Functional tests

Run from this directory on Linux as a non-root user. Install JDK 21 (including
keytool), Node.js 22+ with npm, pnpm, OpenSSL, curl and PostgreSQL 17 with
pg_trgm and btree_gist. Put initdb and pg_ctl on PATH. The host needs the
Playwright system libraries for each selected browser.

```sh
(cd ../rosemary-and-thyme-frontend && pnpm install --frozen-lockfile)
npm ci
npx playwright install chromium --only-shell
npm test
```

To run the same suite in another browser use the following commands.

```sh
npx playwright install firefox webkit
BROWSER=firefox npm test
BROWSER=webkit npm test
```

The runner creates a temporary database with a random password, loads the
schema and demo data, generates jOOQ sources and builds both applications.
Keep loopback ports 4818–4822 and 55482 free. The runner stops its processes
and removes the database and temporary TLS keys on exit.

| Port | Service |
| --- | --- |
| 4818 | Kotlin API |
| 4819 | Built frontend |
| 4820 | Local email, object storage and media fixtures |
| 4821 | HTTPS OIDC provider and WebKit storage endpoint |
| 4822 | HTTPS frontend proxy for WebKit's Secure cookies |
| 55482 | Disposable PostgreSQL |

The tests use public HTTP routes and browser interactions. SQL prepares
expired credentials, scheduled work and stale search data. After the Node
test suite, run.sh restarts the backend twice to run the real startup jobs.
The first storage deletion reports an error. The second checks recovery.
The final check runs the catalog reset script against the temporary database.

Use npm test for each run. The internal test:running command consumes one-time
credentials and writes catalog data. It requires the isolated services and
fixtures created by run.sh.

The local servers implement the requests used here. These tests do not check
external email delivery, Google consent, R2 signature enforcement or Cloudflare
Worker authorization. The jobs run at startup with prepared deadlines, so
the suite does not measure real scheduler intervals.

## Browser observations

- On HTTP loopback WebKit redirected authenticated editors to the sign-in flow.
  The WebKit run uses a temporary HTTPS origin with the original Secure cookie.
- With a corrupt JPEG in the banner, Chromium reported that another section
  intercepted clicks on the remove button. The recovery test uses Enter on the
  button. Pointer removal of broken previews still needs a UI fix and a retest.
- The editor supports adding and removing rows. Reordering is covered by
  submitting explicit ingredient and instruction order through the API.
