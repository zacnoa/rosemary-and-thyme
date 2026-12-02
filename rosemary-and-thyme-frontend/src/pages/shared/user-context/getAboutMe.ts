import { getRequestEvent } from "@solidjs/web"
import { env } from "node:process"
import { HttpError } from "../error-page/routeError";


export interface User {
  id: string,
  username: string,
  email: string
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
  return { ok: true, user }

}

/**
 * Loads the current user.
 *
 * @returns The user, or null when the session is missing or invalid.
 * @throws {@link HttpError} When the server reports an HTTP failure other than 401.
 */
export async function getAboutMe(): Promise<User | null> {
  const result = await requestAboutMe()

  if (!result.ok && result.status===401) {
    return null
  }
  else if(!result.ok){
    throw new HttpError(result.status)
  }
  return result.user
}
