import { getRequestEvent } from "@solidjs/web"
import { env } from "node:process"
import { HttpError } from "../shared/error-page/routeError"
import type { RecipeDTO } from "./recipeStore"

type RecipeResponse = Omit<RecipeDTO, "images"> & {
  images: Record<string, string>
}

type RecipeResult =
  | { ok: true; recipe: RecipeResponse }
  | { ok: false; status: number }

/**
 * Fetches a recipe from Kotlin using the current session.
 *
 * @param id - Recipe identifier.
 * @returns The recipe payload or the HTTP failure status.
 */
async function requestRecipe(id: string): Promise<RecipeResult> {
  "use server"

  if (!id) {
    return { ok: false, status: 404 }
  }

  const cookie = getRequestEvent()?.request.headers.get("cookie")
  const url = new URL(`/recipe/${encodeURIComponent(id)}`, env.API_URL)
  const response = await fetch(url, {
    headers: cookie ? { cookie } : {},
  })

  if (!response.ok) {
    return { ok: false, status: response.status }
  }

  const recipe = (await response.json()) as RecipeResponse
  return { ok: true, recipe }
}

/**
 * Loads a recipe for the viewer or editor.
 *
 * @param id - Recipe identifier.
 * @returns The normalized recipe, or null when it is not found.
 * @throws {@link HttpError} When the server reports an HTTP failure other than 404.
 */
export async function getRecipe(id: string): Promise<RecipeDTO | null> {
  const result = await requestRecipe(id)

  if (!result.ok) {
    if (result.status === 404) return null
    throw new HttpError(result.status)
  }

  const recipe = result.recipe
  return {
    ...recipe,
    images: Object.fromEntries(
      Object.entries(recipe.images).map(([id, url]) => [id, { id, url }])
    ),
  }
}
