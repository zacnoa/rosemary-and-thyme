import test from "node:test"
import assert from "node:assert/strict"
import { login, recipe } from "./client.js"
import { state } from "./fixtures.js"

test("upload covers and a step photo, change cover, remove a photo and delete the recipe", async t => {
  const send = await login(t)
  const { id, ...content } = recipe()
  const path = "/recipe/" + id
  const imageIds = Array.from({ length: 4 }, () => crypto.randomUUID())
  const [first, second, step, abandoned] = imageIds
  const presign = (imageSizes, status, ids = imageIds) =>
    send("POST", path + "/images/presign", status, { imageIds: ids, imageSizes })
  await presign({ [first]: 10485761 }, 400, [first])
  const png = Buffer.from("iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAQAAAC1HAwCAAAAC0lEQVR42mNk+A8AAQUBAScY42YAAAAASUVORK5CYII=", "base64")
  const sizes = Object.fromEntries(imageIds.map(id => [id, png.length]))
  const grants = (await presign(sizes, 200)).data
  assert.equal(grants.length, 4)
  for (const grant of grants) {
    const response = await fetch(grant.uploadUrl, { method: "PUT", headers: grant.headers, body: png })
    assert.equal(response.status, 200)
  }
  assert.deepEqual((await presign(sizes, 200)).data, [])
  const instruction = { id: crypto.randomUUID(), text: "Mix", images: [step] }
  const fields = {
    ...content, imageIds: [first, second, step], heroImagesOrder: [second, first],
    instructions: { [instruction.id]: instruction },
  }
  await send("POST", "/recipe", 201, { ...fields, id })
  const read = async () => (await send("GET", path)).data
  const cover = async () => {
    const result = await send("GET", "/recipe/search?q=" + encodeURIComponent(content.title))
    return result.data.find(item => item.recipeId === id).imageId
  }
  const original = await read()
  assert.deepEqual(original.instructions, fields.instructions)
  assert.equal(await cover(), second)
  for (const image of fields.imageIds) {
    const response = await fetch(original.images[image])
    assert.deepEqual(Buffer.from(await response.arrayBuffer()), png)
  }
  await send("PUT", path, 200, { ...fields, version: original.version, heroImagesOrder: [first, second] })
  assert.equal(await cover(), first)
  await send("PUT", path, 200, { ...fields, version: (await read()).version, imageIds: [second, step], heroImagesOrder: [second] })
  assert.equal(await cover(), second)
  assert.equal((await read()).images[first], undefined)
  await send("DELETE", path, 204)
  await send("GET", path, 404)
  const keys = (await state()).keys
  for (const image of [first, second, step, abandoned]) assert.ok(keys.some(k => k.endsWith("/" + image)))
})
