import { getRequestEvent } from "@solidjs/web"
import { env } from "node:process"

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
