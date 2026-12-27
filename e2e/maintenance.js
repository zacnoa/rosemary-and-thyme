import assert from "node:assert/strict"
import { setTimeout as delay } from "node:timers/promises"
import { readFile } from "node:fs/promises"
import { client, credentials, recipe } from "./client.js"
import { sql, state, control } from "./fixtures.js"

const title = "Maintenance soup"
const search = "/recipe/search?q=Maintenance%20soup&ingredient=krumpir&language=hr"
const recipes = async () => (await client()("GET", search)).data
const markDue = () => sql("UPDATE recipe_image_cleanup SET next_attempt_at = now() - interval '1 minute' WHERE deleted_at IS NULL")

async function until(condition) {
  for (let i = 0; i < 80; i++) {
    if (await condition()) return
    await delay(150)
  }
  assert.fail("Timed out waiting for " + condition)
}

if (process.argv[2] === "prepare") {
  const owner = client()
  await owner("POST", "/auth/login", 200, credentials("ana"))
  const draft = { ...recipe(["krumpir"]), title }
  await owner("POST", "/recipe", 201, draft)
  assert.equal((await recipes()).length, 1)
  await sql("UPDATE recipes SET ts_ingredients = ''::tsvector WHERE id = $1", [draft.id])
  assert.equal((await recipes()).length, 0)
  const account = client()
  await account("POST", "/auth/login", 200, credentials("marko"))
  await account("POST", "/user/delete")
  await sql("UPDATE app_auth.users SET deletion_requested_at = now() - interval '31 days' WHERE email = $1", [credentials("marko").email])
  const queue = await sql("SELECT status FROM recipe_image_cleanup WHERE deleted_at IS NULL")
  for (const status of ["REMOVED", "PENDING"]) assert.ok(queue.rows.some(row => row.status === status))
  assert.ok((await state()).keys.length >= 4)
  await control({ failDelete: true })
  await markDue()
}

if (process.argv[2] === "retry") {
  await until(async () => (await recipes()).length === 1)
  await client()("POST", "/auth/login", 401, credentials("marko"))
  assert.equal((await sql("SELECT id FROM app_auth.users WHERE email = $1", [credentials("marko").email])).rowCount, 0)
  await until(async () => (await state()).failedDeletes > 0)
  const pending = await sql("SELECT image_id FROM recipe_image_cleanup WHERE deleted_at IS NULL AND next_attempt_at > now()")
  const keys = (await state()).keys
  assert.ok(keys.length >= 4)
  assert.ok(keys.every(key => pending.rows.some(row => key.endsWith("/" + row.image_id))))
  await control({ failDelete: false })
  await markDue()
  console.log("Passed: scheduled deletion, ingredient refresh and retry after storage failure")
}

if (process.argv[2] === "verify") {
  await until(async () => (await state()).keys.length === 0)
  await until(async () => (await sql("SELECT 1 FROM recipe_image_cleanup WHERE deleted_at IS NULL")).rowCount === 0)
  const before = (await recipes())[0]
  const counts = async () => (await sql("SELECT is_seed, count(*) FROM ingredients GROUP BY is_seed ORDER BY is_seed")).rows
  const initial = await counts()
  assert.equal(initial.length, 2)
  await sql(await readFile("../rosemary-and-thyme-backend/db/ingredients/reset.sql", "utf8"))
  assert.deepEqual(await counts(), initial.filter(row => row.is_seed))
  assert.deepEqual((await recipes())[0], before)
  console.log("Passed: storage cleanup retry and seed reset without recipe loss")
}
