import assert from "node:assert/strict"

export const origin = process.env.BROWSER === "webkit" ? "https://127.0.0.1:4822" : "http://127.0.0.1:4819"
export const credentials = name => ({ email: `seed-${name}@example.com`, password: "SeedRecipe!2026" })

export function client() {
  let cookie = ""
  const request = async (method, path, status = 200, body) => {
    const response = await fetch("http://127.0.0.1:4818" + path, {
      method, redirect: "manual", signal: AbortSignal.timeout(10000),
      headers: { cookie, "Content-Type": "application/json" },
      body: JSON.stringify(body),
    })
    const session = response.headers.get("set-cookie")
    if (session) cookie = session.split(";")[0]
    const text = await response.text()
    if (path === "/recipe" && response.status === 201) request.created.add(body.id)
    assert.ok([status].flat().includes(response.status),
      `${method} ${path}: expected ${status}, got ${response.status} ${text.slice(0, 180)}`)
    return {
      status: response.status,
      cursor: response.headers.get("x-next-cursor"),
      data: text && response.headers.get("content-type")?.includes("json") ? JSON.parse(text) : text,
    }
  }
  request.created = new Set()
  return request
}

export async function login(t, name = "ana") {
  const request = client()
  await request("POST", "/auth/login", 200, credentials(name))
  t.after(async () => {
    for (const id of request.created) await request("DELETE", "/recipe/" + id, [204, 404])
    await request("POST", "/auth/logout")
  })
  return request
}

export function recipe(names = []) {
  const ingredients = {}
  for (const name of names) {
    const id = crypto.randomUUID()
    ingredients[id] = { id, name, amount: 1.5, unit: "kg" }
  }
  return {
    id: crypto.randomUUID(), title: "Test " + crypto.randomUUID().slice(0, 8),
    language: "hr", cookTime: "15", isPrivate: false, ingredients,
  }
}
