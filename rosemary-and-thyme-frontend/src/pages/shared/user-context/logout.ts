import type { StartRequestEvent } from "@solidjs/vite-plugin"
import { getRequestEvent } from "@solidjs/web"
import { env } from "node:process"

/** Ends the current session on Kotlin and forwards the cookie deletion to the browser. */
export async function logout(): Promise<boolean> {
  "use server"

  const event = getRequestEvent() as StartRequestEvent | undefined
  if (!event) return false

  try {
    const cookie = event.request.headers.get("cookie")
    const response = await fetch(new URL("/auth/logout", env.API_URL), {
      method: "POST",
      headers: cookie ? { cookie } : {},
      redirect: "error",
      signal: AbortSignal.timeout(15_000),
    })
    if (!response.ok && response.status !== 401) return false

    const cookies = response.headers.getSetCookie()
    for (const value of cookies) event.response.headers.append("set-cookie", value)
    if (!cookies.length) {
      event.response.headers.append("set-cookie", "user_session=; Path=/; Max-Age=0; HttpOnly; Secure")
    }
    return true
  } catch {
    return false
  }
}
