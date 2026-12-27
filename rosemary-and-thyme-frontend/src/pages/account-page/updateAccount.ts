import { getRequestEvent } from "@solidjs/web"
import { env } from "node:process"

const accountActions = {
  password: { path: "/user/password-reset/request", method: "POST" },
  schedule: { path: "/user/delete", method: "POST" },
  cancel: { path: "/user/delete", method: "DELETE" },
} as const

export type AccountAction = keyof typeof accountActions

/** Runs an account action for the current session and returns any updated deletion date. */
export async function updateAccount(action: AccountAction): Promise<
  { ok: true; deletionScheduledFor?: string } | { ok: false; status: number }
> {
  "use server"

  if (!Object.hasOwn(accountActions, action)) return { ok: false, status: 400 }

  const cookie = getRequestEvent()?.request.headers.get("cookie")
  if (!cookie) return { ok: false, status: 401 }

  const { path, method } = accountActions[action]
  const response = await fetch(new URL(path, env.API_URL), { method, headers: { cookie } })
  if (!response.ok) return { ok: false, status: response.status }

  if (action !== "schedule") return { ok: true }

  const account = await response.json().catch(() => null)
  const date = account?.deletionScheduledFor
  if (typeof date !== "string" || !Number.isFinite(Date.parse(date))) {
    return { ok: false, status: 502 }
  }

  return { ok: true, deletionScheduledFor: date }
}

export async function updateLanguage(language: string | null) {
  "use server"
  const cookie = getRequestEvent()?.request.headers.get("cookie")
  if (!cookie) return false
  const response = await fetch(new URL("/user/language", env.API_URL), {
    method: "PATCH",
    headers: { cookie, "content-type": "application/json" },
    body: JSON.stringify({ language }),
    signal: AbortSignal.timeout(15000),
  })
  return response.ok
}
