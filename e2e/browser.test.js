import test from "node:test"
import assert from "node:assert/strict"
import { chromium, firefox, webkit } from "playwright"
import { client, credentials, login, origin, recipe } from "./client.js"

async function openBrowser(t, width = 1280) {
  const engine = { chromium, firefox, webkit }[process.env.BROWSER || "chromium"]
  const browser = await engine.launch()
  const errors = []
  t.after(async () => {
    await browser.close()
    assert.deepEqual(errors, [])
  })
  const context = await browser.newContext({ baseURL: origin, ignoreHTTPSErrors: true, viewport: { width, height: 844 } })
  await context.route("**/*", route => [origin, process.env.RECIPE_MEDIA_WORKER_URL].includes(new URL(route.request().url()).origin) ? route.continue() : route.abort())
  context.setDefaultTimeout(6000)
  context.on("page", page => page.on("pageerror", error => errors.push(error.message)))
  return context.newPage()
}

async function signIn(page) {
  const { email, password } = credentials("ana")
  await page.goto("/auth")
  await page.getByLabel("Email address").fill(email)
  await page.locator("#auth-password").fill(password)
  await page.locator("form button[type=submit]").click()
  await page.waitForURL("**/recipes")
}

const button = (page, name) => page.getByRole("button", { name, exact: true })
async function save(page) {
  const submit = button(page, "Save changes")
  if (!await submit.isVisible()) await button(page, "Save recipe").click()
  await submit.click()
}

test("mobile guest sees 404 and must sign in to create a recipe", async t => {
  const page = await openBrowser(t, 390)
  const response = await page.goto("/recipes/" + crypto.randomUUID())
  assert.equal(response.status(), 404)
  await page.getByRole("heading", { name: "Recipe not found" }).waitFor()
  await page.getByRole("link", { name: "Browse recipes" }).click()
  await page.waitForURL("**/recipes")
  await page.goto("/recipes/20000000-0000-4000-8000-000000000119")
  await page.getByText("Sopa fría de pepino", { exact: true }).first().waitFor()
  assert.equal(await page.evaluate(() => document.documentElement.scrollWidth), 390)
  for (const path of ["/recipes/new", "/dashboard"]) {
    await page.goto(path)
    await page.waitForURL("**/auth")
    await page.locator("#auth-email").waitFor()
  }
})

test("write a recipe, recover from network loss, edit and find by ingredient", async t => {
  const page = await openBrowser(t)
  const owner = await login(t)
  await signIn(page)
  await page.goto("/recipes/new")
  const title = recipe().title
  const field = page.getByLabel("Recipe title")
  await field.fill(title)
  await page.getByLabel("Language").first().selectOption("hr")
  await button(page, "Add ingredient").click()
  const ingredient = page.getByRole("combobox", { name: "Ingredient 1 name" })
  await ingredient.fill("raj")
  await page.getByRole("option", { name: "rajčica", exact: true }).click()
  await page.getByLabel("Amount").first().fill("1.5")
  await page.getByLabel("Preparation").fill("15")
  await button(page, "Add instruction").click()
  await page.getByLabel("Step 1 instructions").fill("Skuhaj.")
  await page.context().setOffline(true)
  await save(page)
  await page.getByText(/Your changes are still here/).first().waitFor()
  assert.equal(await field.inputValue(), title)
  await page.context().setOffline(false)
  await save(page)
  await page.waitForURL(/\/recipes\/[0-9a-f-]+\/edit$/)
  const id = new URL(page.url()).pathname.split("/")[2]
  owner.created.add(id)
  await page.reload()
  assert.equal(await field.inputValue(), title)
  assert.equal(await ingredient.inputValue(), "rajčica")
  assert.equal(await page.getByLabel("Step 1 instructions").inputValue(), "Skuhaj.")
  const saved = (await owner("GET", "/recipe/" + id)).data
  assert.equal(Object.values(saved.ingredients)[0].amount, 1.5)
  await field.fill(title + " Juha")
  await save(page)
  await page.getByText("Recipe saved.", { exact: true }).first().waitFor()
  await page.goto("/recipes?language=hr&ingredient=rajčice&q=" + encodeURIComponent(title))
  const card = page.getByText(title + " Juha", { exact: true }).first()
  await card.click()
  await page.waitForURL("**/recipes/" + id)
  await page.getByText("Skuhaj.", { exact: true }).first().waitFor()
  assert.ok(await button(page, "Decrease portions").isDisabled())
  await button(page, "Increase portions").click()
  await page.getByText("3 rajčica", { exact: true }).waitFor()
  assert.equal((await client()("GET", "/recipe/" + id)).data.version, saved.version + 1)
})

test("a stale editor keeps its unsaved text without overwriting the other tab", async t => {
  const first = await openBrowser(t)
  const owner = await login(t)
  const draft = recipe()
  await owner("POST", "/recipe", 201, draft)
  await signIn(first)
  const second = await first.context().newPage()
  const path = "/recipes/" + draft.id + "/edit"
  await Promise.all([first.goto(path), second.goto(path)])
  await first.getByLabel("Recipe title").fill("First tab")
  await second.getByLabel("Recipe title").fill("Second tab")
  await save(first)
  await first.getByText("Recipe saved.", { exact: true }).first().waitFor()
  await save(second)
  await second.getByText(/modified|version or images changed/i).first().waitFor()
  assert.equal(await second.getByLabel("Recipe title").inputValue(), "Second tab")
  assert.equal((await owner("GET", "/recipe/" + draft.id)).data.title, "First tab")
})

test("editor validates, removes rows, toggles tags and saves private visibility", async t => {
  const page = await openBrowser(t)
  const owner = await login(t)
  const draft = recipe()
  await owner("POST", "/recipe", 201, draft)
  await signIn(page)
  const path = "/recipe/" + draft.id
  await page.goto("/recipes/" + draft.id + "/edit")
  const title = page.getByLabel("Recipe title")
  await title.waitFor()
  await button(page, "Save recipe").click()
  const submit = button(page, "Save changes")
  await submit.waitFor()
  assert.ok(await submit.isDisabled())
  await title.fill("")
  await save(page)
  await page.getByText("Enter a recipe title.", { exact: false }).first().waitFor()
  await title.fill(draft.title)
  if (await submit.isVisible()) await button(page, "Save recipe").click()
  for (const index of [1, 2]) {
    await button(page, "Add ingredient").click()
    await page.getByLabel(`Ingredient ${index} name`).fill(index === 1 ? "salt" : "milk")
    await button(page, "Add instruction").click()
    await page.getByLabel(`Step ${index} instructions`).fill("Step " + index)
  }
  await button(page, "Remove ingredient 1").click()
  await button(page, "Remove step 1").click()
  await page.evaluate(() => window.scrollTo(0, document.body.scrollHeight))
  await page.locator("summary").first().click()
  await page.getByRole("checkbox").first().check()
  if (!await submit.isVisible()) await button(page, "Save recipe").click()
  await page.getByLabel("Visibility").selectOption("private")
  await save(page)
  const success = page.getByText("Recipe saved.", { exact: true }).first()
  await success.waitFor()
  await client()("GET", path, 404)
  const saved = (await owner("GET", path)).data
  assert.equal(saved.tags.length, 1)
  assert.deepEqual(Object.values(saved.ingredients).map(x => x.name), ["milk"])
  assert.deepEqual(Object.values(saved.instructions).map(x => x.text), ["Step 2"])
  await page.reload()
  await page.evaluate(() => window.scrollTo(0, document.body.scrollHeight))
  await page.locator("summary").first().click()
  await page.getByRole("checkbox", { checked: true }).first().uncheck()
  await save(page)
  await success.waitFor()
  assert.deepEqual((await owner("GET", path)).data.tags, [])
})

test("image upload failure, progress, retry and rendered cover", async t => {
  const owner = await login(t)
  const page = await openBrowser(t)
  await signIn(page)
  const draft = recipe()
  await owner("POST", "/recipe", 201, draft)
  await page.goto("/recipes/" + draft.id + "/edit")
  const picker = page.locator("input[type=file]").first()
  await page.emulateMedia({ reducedMotion: "reduce" })
  await picker.setInputFiles({ name: "broken.jpg", mimeType: "image/jpeg", buffer: Buffer.from("invalid") })
  await save(page)
  await page.getByText(/readable image file/).first().waitFor()
  await button(page, "Remove image 1").press("Enter")
  const png = Buffer.from("iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAQAAAC1HAwCAAAAC0lEQVR42mNk+A8AAQUBAScY42YAAAAASUVORK5CYII=", "base64")
  await picker.setInputFiles({ name: "cover.png", mimeType: "image/png", buffer: png })
  await button(page, "Remove image 1").waitFor()
  const upload = "**/test/users/**"
  let animations
  await page.route(upload, async route => {
    if (route.request().method() !== "PUT") return route.fallback()
    await page.getByRole("progressbar").waitFor()
    animations = await page.getByRole("progressbar").evaluate(el => el.getAnimations({ subtree: true }).length)
    await route.abort()
  })
  await save(page)
  await page.getByText(/Your changes are still here/).first().waitFor()
  await page.unroute(upload)
  assert.equal(animations, 0)
  await save(page)
  await page.getByText("Recipe saved.", { exact: true }).first().waitFor()
  await page.goto("/recipes?q=" + encodeURIComponent(draft.title))
  const cover = page.locator('img[src*="/recipe-images/"]').first()
  await cover.waitFor()
  await cover.evaluate(image => image.decode())
  assert.ok((await cover.getAttribute("src")).includes(draft.id))
})

test("keyboard search, filter history and empty state on a tablet with reduced motion", async t => {
  const page = await openBrowser(t, 768)
  await page.emulateMedia({ reducedMotion: "reduce" })
  const original = "/recipes?language=hr&ingredient=raj%C4%8Dica"
  await page.goto(original)
  const input = page.getByLabel("Recipe name", { exact: true })
  await input.fill("NoSuchRecipeXYZ")
  await input.press("Enter")
  await page.getByText("No recipes found.").waitFor()
  const empty = page.url()
  assert.equal(new URL(empty).searchParams.get("ingredient"), "rajčica")
  await page.goBack()
  await page.waitForURL(url => !url.searchParams.has("q"))
  await page.goForward()
  await page.waitForURL(empty)
  await page.reload()
  await page.getByText("No recipes found.").waitFor()
  assert.equal(await input.inputValue(), "NoSuchRecipeXYZ")
  if (!await button(page, "Clear filters").isVisible()) await button(page, "Filters").click()
  await button(page, "Clear filters").click()
  await button(page, "Apply filters").click()
  await page.waitForURL(url => !url.searchParams.has("ingredient") && !url.searchParams.has("language"))
  assert.equal(await page.evaluate(() => document.documentElement.scrollWidth), 768)
})

test("direct navigation and reload preserve public and signed-in routes", async t => {
  const page = await openBrowser(t, 320)
  const failedModules = []
  page.on("response", response => {
    if (response.request().resourceType() === "script" && (!response.ok() ||
        !response.headers()["content-type"]?.includes("javascript"))) failedModules.push(response.url())
  })
  async function check(path, text) {
    await page.goto(path)
    for (const reload of [false, true]) {
      if (reload) assert.equal((await page.reload()).status(), 200)
      await page.getByText(text).first().waitFor()
      assert.equal(new URL(page.url()).pathname, path)
      assert.doesNotMatch(await page.locator("body").innerText(), /Uncaught Client Exception|Something went wrong/)
    }
  }
  await check("/", /Your recipes, ready when you cook/)
  await check("/privacy-policy", /Privacy Policy/i)
  await check("/auth/reset-password", /missing a token/)
  await check("/auth", /Open your personal recipe collection/)
  await signIn(page)
  await check("/dashboard", /Search my recipes/)
  await check("/account", /My Account/i)
  await check("/recipes/new", /Recipe title/)
  assert.deepEqual(failedModules, [])
})

test("loading another page disables the button and appends unique recipes", async t => {
  const page = await openBrowser(t, 430)
  await page.goto("/recipes")
  const more = button(page, "Load more")
  await more.waitFor()
  const cards = page.locator("article a")
  const links = () => cards.evaluateAll(items => items.map(item => item.pathname))
  const before = await links()
  assert.ok(before.length > 0)
  const gate = Promise.withResolvers()
  await page.route("**/*", async route => {
    if (["fetch", "xhr"].includes(route.request().resourceType())) await gate.promise
    await route.fallback()
  })
  try {
    await more.press("Enter")
    const loading = button(page, "Loading…")
    await loading.waitFor()
    assert.ok(await loading.isDisabled())
    assert.deepEqual(await links(), before)
  } finally {
    gate.resolve()
  }
  await cards.nth(before.length).waitFor()
  const after = await links()
  assert.deepEqual(after.slice(0, before.length), before)
  assert.equal(new Set(after).size, after.length)
})
