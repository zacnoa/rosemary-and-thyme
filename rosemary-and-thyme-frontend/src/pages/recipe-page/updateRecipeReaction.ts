import { getRequestEvent } from "@solidjs/web"
import { env } from "node:process"

/**
 * Sends a recipe reaction to the API with the current session cookie.
 *
 * @param {string} id - ID of the recipe to update.
 * @param {"like" | "unlike" | "made"} reaction - Action to send to the API.
 * @returns {Promise<number>} The HTTP response status.
 */
export async function updateRecipeReaction(id: string, reaction: "like" | "unlike" | "made") {
  "use server"

  const cookie = getRequestEvent()?.request.headers.get("cookie")
  const endpoint = reaction === "made" ? "made" : "like"
  const url = new URL(`/recipe/${encodeURIComponent(id)}/${endpoint}`, env.API_URL)
  const response = await fetch(url, {
    method: reaction === "unlike" ? "DELETE" : "POST",
    headers: cookie ? { cookie } : {},
    redirect: "error",
  })

  return response.status
}
