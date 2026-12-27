import type { RecipeSearchFilters } from "./useRecipeSearch"
import { ingredientParameter } from "./useRecipeSearch"
import { getRequestEvent } from "@solidjs/web"
import { env } from "node:process"

export type RecipeFeedItem = {
  recipeId: string
  userId: string
  username: string
  public: boolean
  language: string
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
 * @param {string|null} [cursor] - Cursor from the previous page, or null for the first page.
 * @param {boolean} [ownOnly] - Restrict results to the current viewer’s recipes.
 * @param [filters] - Difficulty, ingredients, tags, likes, and sort settings for all pages.
 * @returns The recipe summaries and the next cursor.
 * @throws If the search request fails.
 */
export async function searchRecipes(query: string, limit: number, cursor: string | null = null, ownOnly = false, filters?: RecipeSearchFilters) {
  "use server"

  const url = new URL("/recipe/search", env.API_URL)
  url.searchParams.set("q", query)
  url.searchParams.set("limit", String(limit))
  if (ownOnly) url.searchParams.set("ownOnly", "true")
  if (filters?.likedOnly) url.searchParams.set("likedOnly", "true")
  if (filters?.language) url.searchParams.set("language", filters.language)
  if (filters?.difficulty) url.searchParams.set("difficulty", filters.difficulty)
  if (filters?.sort && filters.sort !== "most-liked") url.searchParams.set("sort", filters.sort)
  for (const ingredient of filters?.ingredients ?? []) {
    url.searchParams.append(ingredientParameter(ingredient.requirement), ingredient.name)
  }
  for (const id of filters?.tagIds ?? []) url.searchParams.append("tag", id)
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
