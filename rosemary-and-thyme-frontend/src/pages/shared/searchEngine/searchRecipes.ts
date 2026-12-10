import { getRequestEvent } from "@solidjs/web"
import { env } from "node:process"

export type RecipeFeedItem = {
  recipeId: string
  userId: string
  username: string
  public: boolean
  title: string
  description: string
  difficulty: number
  portions: number
  cookTime: string
  createdDate: string
  likes: number
  likedByViewer: boolean
  timesMade: number
  imageId: string | null
  imageUrl: string | null
}

/**
 * Fetches one page of recipe summaries for the current viewer.
 * @param {string} query - Recipe title to search for.
 * @param {number} limit - Maximum number of results.
 * @param {string} [cursor] - Cursor from the previous page.
 * @returns The recipe summaries and the next cursor.
 * @throws If the search request fails.
 */
export async function searchRecipes(query: string, limit: number, cursor?: string) {
  "use server"

  const url = new URL("/recipe/search", env.API_URL)
  url.searchParams.set("q", query)
  url.searchParams.set("limit", String(limit))
  if (cursor) url.searchParams.set("cursor", cursor)

  const cookie = getRequestEvent()?.request.headers.get("cookie")
  const response = await fetch(url, {
    headers: cookie ? { cookie } : {},
    cache: "no-store",
  })

  if (!response.ok) {
    throw new Error(`Recipe search failed (${response.status}).`)
  }

  return {
    items: (await response.json()) as RecipeFeedItem[],
    nextCursor: response.headers.get("X-Next-Cursor"),
  }
}
