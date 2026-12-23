import { getRequestEvent } from "@solidjs/web"
import { env } from "node:process"
import { createHttpError } from "../shared/error-page/createHttpError"
import type { IngredientDTO, InstructionDTO, RecipeDTO } from "./recipeStore"

type RecipeResponse = Omit<RecipeDTO, "images" | "createdDate" | "ingredients" | "instructions"> & {
  images: Record<string, string>
  createdDate: string
  ingredients: Record<string, Omit<IngredientDTO, "amount"> & Partial<Pick<IngredientDTO, "amount">>>
  instructions: Record<string, Pick<InstructionDTO, "id"> & Partial<Pick<InstructionDTO, "text" | "images">>>
}

type RecipeResult =
  | { ok: true; recipe: RecipeResponse }
  | { ok: false; status: number }

/**
 * Fetches a recipe from Kotlin using the current session.
 *
 * @param {string} id - ID of the recipe to fetch.
 * @returns {Promise<RecipeResult>} The recipe payload or the HTTP failure status.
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
 * @param {string} id - ID of the recipe to load.
 * @returns {Promise<RecipeDTO>} The normalized recipe.
 * @throws {Error} An error carrying the HTTP status when the server reports a failure.
 */
export async function getRecipe(id: string): Promise<RecipeDTO> {
  const result = await requestRecipe(id)

  if (!result.ok) {
    throw createHttpError(result.status)
  }

  const recipe = result.recipe
  return {
    ...recipe,
    createdDate: new Date(recipe.createdDate),
    ingredients: Object.fromEntries(
      Object.entries(recipe.ingredients).map(([id, ingredient]) => [id, {
        ...ingredient,
        amount: ingredient.amount ?? 0,
      }])
    ),
    instructions: Object.fromEntries(
      Object.entries(recipe.instructions).map(([id, instruction]) => [id, {
        ...instruction,
        text: instruction.text ?? "",
        images: instruction.images ?? [],
      }])
    ),
    images: Object.fromEntries(
      Object.entries(recipe.images).map(([id, url]) => [id, { id, url }])
    ),
  }
}
