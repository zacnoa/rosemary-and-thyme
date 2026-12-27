import test from "node:test"
import assert from "node:assert/strict"
import { client, credentials, login, recipe } from "./client.js"

test("guest, invalid password, sign-in and logout", async () => {
  const guest = client()
  await guest("GET", "/user/aboutme", 401)
  await guest("GET", "/recipe/search?likedOnly=true", 401)
  await guest("POST", "/recipe", 401, recipe())
  const account = credentials("ana")
  await guest("POST", "/auth/login", 401, { ...account, password: "wrong" })
  await guest("POST", "/auth/login", 200, account)
  assert.equal((await guest("GET", "/user/aboutme")).data.email, account.email)
  await guest("POST", "/auth/logout")
  await guest("GET", "/user/aboutme", 401)
})

test("invalid first save, concurrent creation, competing updates and deletion", async t => {
  const owner = await login(t)
  const tab = await login(t)
  const draft = recipe(["rajčica"])
  const { id, ...fields } = draft
  const path = "/recipe/" + id
  await owner("POST", "/recipe", 400, { ...draft, portions: 0 })
  await owner("GET", path, 404)
  const creates = await Promise.all([owner, tab].map(send => send("POST", "/recipe", [201, 409], draft)))
  assert.deepEqual(creates.map(r => r.status).sort(), [201, 409])
  const first = (await tab("GET", path)).data
  assert.deepEqual(first.ingredients, draft.ingredients)
  const edits = ["Juha", "Salata"].map(title => ({ ...fields, title, version: first.version }))
  const saves = await Promise.all([owner, tab].map((send, i) => send("PUT", path, [200, 409], edits[i])))
  assert.deepEqual(saves.map(r => r.status).sort(), [200, 409])
  const saved = (await owner("GET", path)).data
  assert.equal(saved.title, edits[saves.findIndex(r => r.status === 200)].title)
  assert.equal(saved.version, first.version + 1)
  await tab("PUT", path, 400, { ...fields, version: saved.version, portions: 0 })
  assert.deepEqual((await owner("GET", path)).data, saved)
  await owner("DELETE", path, 204)
  await tab("PUT", path, 404, { ...fields, version: saved.version })
  await tab("GET", path, 404)
})

test("publish, react, filter liked, unpublish and check access from other accounts", async t => {
  const owner = await login(t)
  const viewer = await login(t, "marko")
  const guest = client()
  const draft = recipe()
  const path = "/recipe/" + draft.id
  const search = "/recipe/search?q=" + encodeURIComponent(draft.title)
  const liked = search + "&likedOnly=true"
  await owner("POST", "/recipe", 201, draft)
  await guest("GET", path)
  await viewer("DELETE", path, 404)
  await viewer("PATCH", path + "/private", 404)
  const { id, ...fields } = draft
  await viewer("PUT", path, 404, { ...fields, version: 1 })
  await viewer("POST", path + "/images/presign", 404, { imageIds: [] })
  await owner("POST", path + "/like", 400)
  await viewer("POST", path + "/like")
  await viewer("POST", path + "/like", 400)
  await viewer("POST", path + "/made")
  const result = (await viewer("GET", liked)).data
  assert.deepEqual(result.map(item => item.recipeId), [id])
  assert.equal(result[0].likes, 1)
  assert.equal(result[0].timesMade, 1)
  assert.deepEqual((await viewer("GET", liked + "&ownOnly=true")).data, [])
  await viewer("DELETE", path + "/like")
  assert.deepEqual((await viewer("GET", liked)).data, [])
  await viewer("POST", path + "/like")
  await owner("PATCH", path + "/private")
  for (const send of [guest, viewer]) {
    await send("GET", path, 404)
    assert.deepEqual((await send("GET", search)).data, [])
  }
  for (const action of ["made", "like"]) await viewer("POST", path + "/" + action, 404)
  assert.deepEqual((await viewer("GET", liked)).data, [])
  assert.equal((await owner("GET", path)).data.isPrivate, true)
  assert.equal((await owner("GET", search + "&ownOnly=true")).data[0].recipeId, id)
})

test("language preference and cancellation of scheduled account deletion survive a new login", async t => {
  const account = await login(t, "marko")
  const me = async send => (await send("GET", "/user/aboutme")).data
  const original = await me(account)
  assert.equal(original.deletionScheduledFor ?? null, null)
  const language = original.preferredLanguage === "hr" ? "en" : "hr"
  try {
    await account("PATCH", "/user/language", 204, { language })
    await account("PATCH", "/user/language", 400, { language: "invalid" })
    const fresh = await login(t, "marko")
    assert.equal((await me(fresh)).preferredLanguage, language)
    const scheduled = (await account("POST", "/user/delete")).data
    assert.ok(Date.parse(scheduled.deletionScheduledFor) > Date.now())
    assert.equal((await me(fresh)).deletionScheduledFor, scheduled.deletionScheduledFor)
    await fresh("DELETE", "/user/delete")
    assert.equal((await me(account)).deletionScheduledFor ?? null, null)
  } finally {
    if ((await me(account)).deletionScheduledFor) await account("DELETE", "/user/delete")
    await account("PATCH", "/user/language", 204, { language: original.preferredLanguage ?? null })
  }
})

test("rejected image uploads leave the saved recipe unchanged", async t => {
  const owner = await login(t)
  const draft = recipe()
  const path = "/recipe/" + draft.id
  await owner("POST", "/recipe", 201, draft)
  const before = (await owner("GET", path)).data
  const images = Array.from({ length: 21 }, () => crypto.randomUUID())
  await client()("POST", path + "/images/presign", 401, { imageIds: [] })
  for (const imageIds of [["invalid"], images]) {
    await owner("POST", path + "/images/presign", 400, { imageIds })
  }
  assert.deepEqual((await owner("GET", path)).data, before)
})

test("verification and password reset are single-use and reset ends existing sessions", async () => {
  const account = client()
  const other = client()
  const email = "test@example.com"
  const original = { email, password: credentials("ana").password }
  const verify = (code, status) => account("POST", "/auth/verify-email", status, { email, code })
  const newPassword = "E2EnewPass2026!"
  const reset = (token, status) => account("POST", "/auth/password-reset/confirm", status, { token, newPassword })
  await account("POST", "/auth/login", 403, original)
  await verify("111111", 400)
  await verify("123456", 200)
  await verify("123456", 400)
  await account("GET", "/user/aboutme")
  await other("POST", "/auth/login", 200, original)
  await reset("b".repeat(43), 400)
  await other("GET", "/user/aboutme")
  await reset("a".repeat(43), 200)
  await reset("a".repeat(43), 400)
  await account("GET", "/user/aboutme", 401)
  await other("GET", "/user/aboutme", 401)
  await account("POST", "/auth/login", 401, original)
  await account("POST", "/auth/login", 200, { email, password: newPassword })
  await account("GET", "/user/aboutme")
  await account("POST", "/auth/logout")
})

test("invalid edits do not replace a recipe; a valid reorder survives reload", async t => {
  const owner = await login(t)
  const { id, ...fields } = recipe(["jabuka", "kruška"])
  const steps = [crypto.randomUUID(), crypto.randomUUID()]
  fields.instructions = Object.fromEntries(steps.map((key, index) => [key, { id: key, text: "Step " + index }]))
  await owner("POST", "/recipe", 201, { ...fields, id })
  const path = "/recipe/" + id
  const saved = (await owner("GET", path)).data
  const version = saved.version
  const ingredient = Object.values(fields.ingredients)[0]
  for (const change of [
    { title: " " }, { title: "x".repeat(61) }, { portions: -1 }, { difficulty: 0 }, { difficulty: 6 },
    { description: "x".repeat(1001) }, { cookTime: "x".repeat(21) }, { language: "invalid" },
    { ingredientsOrder: [] }, { instructionsOrder: [steps[0], steps[0]] },
    { instructions: { [steps[0]]: { id: steps[0], text: "x".repeat(1001) } } },
    { ingredients: { [ingredient.id]: { ...ingredient, unit: "x".repeat(33) } } },
    { ingredients: { [ingredient.id]: { ...ingredient, name: "x".repeat(41) } } },
  ]) await owner("PUT", path, 400, { ...fields, version, ...change })
  assert.deepEqual((await owner("GET", path)).data, saved)
  const ingredientsOrder = Object.keys(fields.ingredients).reverse()
  const instructionsOrder = steps.reverse()
  await owner("PUT", path, 200, { ...fields, version, ingredientsOrder, instructionsOrder })
  const changed = (await owner("GET", path)).data
  assert.deepEqual(changed.ingredientsOrder, ingredientsOrder)
  assert.deepEqual(changed.instructionsOrder, instructionsOrder)
})
