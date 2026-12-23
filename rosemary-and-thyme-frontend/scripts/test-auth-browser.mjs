import assert from "node:assert/strict"
import { spawn } from "node:child_process"
import { mkdtemp, rm } from "node:fs/promises"
import { tmpdir } from "node:os"
import { join } from "node:path"
import { setTimeout as delay } from "node:timers/promises"

const { CHROMIUM_BIN, AUTH_TEST_EMAIL, AUTH_TEST_PASSWORD } = process.env
assert.ok(CHROMIUM_BIN && AUTH_TEST_EMAIL && AUTH_TEST_PASSWORD,
  "Set CHROMIUM_BIN, AUTH_TEST_EMAIL, and AUTH_TEST_PASSWORD to run this test.")
const origin = process.env.AUTH_TEST_ORIGIN ?? "http://127.0.0.1:3000"
const profile = await mkdtemp(join(tmpdir(), "recipe-auth-browser-"))
const browser = spawn(CHROMIUM_BIN, [
  "--headless", "--no-sandbox", "--remote-debugging-port=0", `--user-data-dir=${profile}`, "about:blank",
], { stdio: ["ignore", "ignore", "pipe"] })
const browserExit = new Promise(resolve => browser.once("close", resolve))
let socket

async function waitFor(check, description) {
  const deadline = Date.now() + 10_000
  while (Date.now() < deadline) {
    if (await check()) return
    await delay(50)
  }
  assert.fail(description)
}

try {
  let port
  let startupError
  browser.once("error", error => { startupError = error })
  browser.stderr.setEncoding("utf8")
  browser.stderr.on("data", chunk => {
    port ??= chunk.match(/DevTools listening on ws:\/\/127\.0\.0\.1:(\d+)/)?.[1]
  })
  await waitFor(() => {
    if (startupError) throw startupError
    return port
  }, "Chromium did not start")

  const [page] = await (await fetch(`http://127.0.0.1:${port}/json/list`)).json()
  socket = new WebSocket(page.webSocketDebuggerUrl)
  await new Promise((resolve, reject) => {
    socket.addEventListener("open", resolve, { once: true })
    socket.addEventListener("error", reject, { once: true })
  })

  let nextId = 0
  const responses = new Map()
  socket.addEventListener("message", ({ data }) => {
    const message = JSON.parse(data)
    if (message.id) {
      responses.get(message.id)?.(message)
      responses.delete(message.id)
    }
  })

  async function send(method, params = {}) {
    const id = ++nextId
    const response = await new Promise(resolve => {
      responses.set(id, resolve)
      socket.send(JSON.stringify({ id, method, params }))
    })
    assert.ok(!response.error, response.error?.message)
    return response.result
  }

  async function evaluate(expression) {
    const { result, exceptionDetails } = await send("Runtime.evaluate", { expression, returnByValue: true })
    assert.ok(!exceptionDetails, exceptionDetails?.exception?.description)
    return result.value
  }

  async function open(path, heading) {
    const url = new URL(path, origin).href
    await send("Page.navigate", { url })
    await waitFor(() => evaluate(`
      location.href === ${JSON.stringify(url)}
        && document.querySelector("h1")?.textContent.trim() === ${JSON.stringify(heading)}
    `), `Expected ${heading} at ${path}`)
  }

  async function checkCredentialsForm() {
    await evaluate(`Array.from(document.querySelectorAll("button")).find(b => b.textContent.trim() === "Show")?.click()`)
    await waitFor(() => evaluate(`document.querySelector("#auth-password")?.type === "text"`), "Password control did not hydrate")
    assert.equal(await evaluate(`document.querySelectorAll("#auth-password").length`), 1)
    assert.equal(await evaluate(`document.querySelectorAll("main form").length`), 1)
    assert.equal(await evaluate(`document.body.innerText.includes("Uncaught Client Exception")`), false)
  }

  await open("/auth?mode=register", "Create an account")
  await checkCredentialsForm()
  assert.equal(await evaluate(`document.querySelectorAll("#auth-username").length`), 1)

  await open("/auth", "Sign in")
  await checkCredentialsForm()
  await evaluate(`
    document.querySelector("#auth-email").value = ${JSON.stringify(AUTH_TEST_EMAIL)};
    document.querySelector("#auth-password").value = ${JSON.stringify(AUTH_TEST_PASSWORD)};
    document.querySelector("#auth-password").form.requestSubmit();
  `)
  await waitFor(() => evaluate(`location.pathname === "/recipes"`), "Sign-in did not reach recipe search")
  await open("/dashboard", "Dashboard")
  console.log("Auth browser checks passed")
} finally {
  socket?.close()
  browser.kill()
  await browserExit
  await rm(profile, { recursive: true, force: true })
}
