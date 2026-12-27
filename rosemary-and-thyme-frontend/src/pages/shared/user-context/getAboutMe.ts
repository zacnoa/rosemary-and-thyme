import { browserLanguage, getLanguages } from "../languages"
import { getRequestEvent } from "@solidjs/web"
import { env } from "node:process"
import { createHttpError } from "../error-page/createHttpError";


export interface User {
  id: string,
  preferredLanguage?: string | null,
  browserLanguage: string,
  username: string,
  email: string,
  deletionScheduledFor: string | null
}
type UserResult =
  | { ok: true; user: User }
  | { ok: false; status: number }

/**
 * Looks up the current session's user on the server.
 *
 * @returns The user payload or the HTTP failure status.
 */
async function requestAboutMe(): Promise<UserResult> {
  "use server"

  const cookie = getRequestEvent()?.request.headers.get("cookie")
  const url = new URL("/user/aboutme", env.API_URL)
  const response = await fetch(url, {
    headers: cookie ? { cookie } : {}
  })
  if (!response.ok) {
    return { ok: false, status: response.status }
  }

  const user = (await response.json()) as User
  const header = getRequestEvent()?.request.headers.get("accept-language") ?? ""
  return { ok: true, user: { ...user, browserLanguage: browserLanguage(header, await getLanguages().catch(() => [])) } }

}

/**
 * Loads the current user.
 *
 * @returns The user, or null when the session is missing or invalid.
 * @throws An error with the HTTP status for a failure other than 401.
 */
export async function getAboutMe(): Promise<User | null> {
  const result = await requestAboutMe()

  if (!result.ok && result.status===401) {
    return null
  }
  else if(!result.ok){
    throw createHttpError(result.status)
  }
  return result.user
}
