import pg from "pg"
import assert from "node:assert/strict"

export const services = "http://127.0.0.1:4820"
export const state = async () => (await fetch(services + "/state")).json()
export async function control(settings) {
  const response = await fetch(services + "/control", { method: "POST", body: JSON.stringify(settings) })
  assert.equal(response.status, 204)
}

// Only arrange time-dependent fixtures and inspect effects that have no public read API.
export async function sql(statement, values = []) {
  const db = new pg.Client({
    host: "127.0.0.1", port: 55482, database: "postgres",
    user: "user", password: process.env.DB_PASSWORD,
  })
  await db.connect()
  try {
    return await db.query(statement, values)
  } finally {
    await db.end()
  }
}
