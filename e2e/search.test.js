import test from "node:test"
import assert from "node:assert/strict"
import { client, login, recipe } from "./client.js"

test("suggestions start at three characters and respect the selected language", async () => {
  const guest = client()
  const path = "/recipe/ingredients?language="
  await guest("GET", path + "hr&q=ra", 400)
  const suggestions = async language => (await guest("GET", path + language + "&q=raj")).data.map(x => x.name)
  assert.ok((await suggestions("hr")).includes("rajčica"))
  assert.ok(!(await suggestions("en")).includes("rajčica"))
})

test("combined tag, language, difficulty, required and optional ingredient filters", async t => {
  const owner = await login(t)
  const guest = client()
  const tags = (await guest("GET", "/recipe/tags")).data.map(group => group.tags[0].id)
  const a = { ...recipe(["Rajčica", "krumpir"]), difficulty: 4, tagIds: tags.slice(0, 2) }
  const b = { ...recipe(["krumpir"]), title: a.title, tagIds: tags.slice(0, 1) }
  const c = { ...recipe(["tomato"]), title: a.title, language: "en" }
  for (const draft of [a, b, c]) await owner("POST", "/recipe", 201, draft)
  async function ids(filters) {
    const path = "/recipe/search?q=" + encodeURIComponent(a.title) + "&" + filters
    return (await guest("GET", path)).data.map(item => item.recipeId)
  }
  assert.deepEqual(await ids("language=en"), [c.id])
  assert.deepEqual(await ids("difficulty=4&language=hr"), [a.id])
  assert.deepEqual(await ids("tag=" + tags[0] + "&tag=" + tags[1]), [a.id])
  assert.deepEqual(await ids("ingredient=rajčice&ingredient=krumpir"), [a.id])
  assert.deepEqual(await ids("ingredient=rajčica&ingredient=mlijeko"), [])
  assert.deepEqual(await ids("ingredient=rajčica&ingredient=mlijeko&ingredientMatch=any"), [a.id])
  await owner("POST", "/recipe/" + b.id + "/made")
  assert.deepEqual(await ids("ingredient=krumpir&sort=most-made"), [b.id, a.id])
  assert.deepEqual(await ids("ingredient=krumpir&sort=most-made&optionalIngredient=rajčica"), [a.id, b.id])
})

for (const sort of ["most-liked", "most-made", "most-recent"]) {
  test("cursor matches complete result without gaps or duplicates: " + sort, async t => {
    const owner = await login(t)
    const title = recipe().title
    const drafts = Array.from({ length: 5 }, () => ({ ...recipe(), title }))
    for (const draft of drafts) await owner("POST", "/recipe", 201, draft)
    const path = "/recipe/search?sort=" + sort + "&q=" + encodeURIComponent(title)
    const all = (await owner("GET", path)).data.map(item => item.recipeId)
    assert.deepEqual(new Set(all), new Set(drafts.map(draft => draft.id)))
    const pages = []
    let cursor = null
    for (const size of [2, 2, 1]) {
      const page = await owner("GET", path + "&limit=2" + (cursor ? "&cursor=" + encodeURIComponent(cursor) : ""))
      assert.equal(page.data.length, size)
      pages.push(...page.data.map(item => item.recipeId))
      cursor = page.cursor
      assert.equal(Boolean(cursor), size === 2)
    }
    assert.deepEqual(pages, all)
  })
}

test("private ingredients stay out of suggestions; publication excludes quantity phrases", async t => {
  const owner = await login(t)
  const guest = client()
  const suffix = Array.from(crypto.getRandomValues(new Uint8Array(8)), n => String.fromCharCode(97 + n % 26)).join("")
  const name = "rajčica " + suffix
  const phrase = "čaša mlijeka"
  const draft = { ...recipe([name, phrase]), isPrivate: true }
  const suggestions = async q => (await guest("GET", "/recipe/ingredients?language=hr&q=" + encodeURIComponent(q))).data.map(x => x.name)
  await owner("POST", "/recipe", 201, draft)
  assert.ok(!(await suggestions(name)).includes(name))
  await owner("PATCH", "/recipe/" + draft.id + "/private")
  assert.ok((await suggestions(name)).includes(name))
  assert.ok(!(await suggestions(phrase)).includes(phrase))
  const published = (await guest("GET", "/recipe/" + draft.id)).data
  assert.deepEqual(published.ingredients, draft.ingredients)
})

test("optional ingredients rank filtered pages even when the most popular recipe matches none", async t => {
  const owner = await login(t)
  const title = recipe().title
  const ids = []
  for (const extra of [[], ["mlijeko"], ["mlijeko", "sol"]]) {
    const draft = { ...recipe(["krumpir", ...extra]), title }
    await owner("POST", "/recipe", 201, draft)
    ids.unshift(draft.id)
  }
  await owner("POST", "/recipe/" + ids[2] + "/made")
  await owner("POST", "/recipe/" + ids[2] + "/made")
  await owner("POST", "/recipe/" + ids[0] + "/made")
  await owner("POST", "/recipe", 201, { ...recipe(["sol", "mlijeko"]), title })
  const path = "/recipe/search?sort=most-made&limit=1&language=hr&ingredient=krumpir" +
    "&optionalIngredient=mlijeko&optionalIngredient=sol&q=" + encodeURIComponent(title)
  let cursor = null
  for (const id of ids) {
    const page = await owner("GET", path + (cursor ? "&cursor=" + encodeURIComponent(cursor) : ""))
    assert.deepEqual(page.data.map(item => item.recipeId), [id])
    cursor = page.cursor
  }
  assert.equal(cursor, null)
})

test("non-Latin ingredients can be found after saving", async t => {
  const owner = await login(t)
  for (const [language, ingredient] of [["ja", "じゃがいも"], ["ar", "بطاطس"], ["ru", "картофель"]]) {
    const draft = { ...recipe([ingredient]), language }
    await owner("POST", "/recipe", 201, draft)
    const params = new URLSearchParams({ language, ingredient, q: draft.title })
    const page = await owner("GET", "/recipe/search?" + params)
    assert.deepEqual(page.data.map(item => item.recipeId), [draft.id])
  }
})
