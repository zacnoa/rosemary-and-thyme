import { getRequestEvent } from "@solidjs/web"
import { env } from "node:process"
import type { RecipeSaveContent } from "./recipeSaveContent"

interface ImageUpload {
  imageId: string
  uploadUrl: string
  headers: Record<string, string>
}

type RecipeSaveResult<T> =
  | { ok: true; value: T }
  | { ok: false; status: number; detail?: string }

async function recipeRequest<T>(path: string, method: "POST" | "PUT", body: object): Promise<RecipeSaveResult<T>> {
  const cookie = getRequestEvent()?.request.headers.get("cookie")
  const response = await fetch(new URL(path, env.API_URL), {
    method,
    headers: { "content-type": "application/json", ...(cookie ? { cookie } : {}) },
    body: JSON.stringify(body),
    redirect: "error",
    signal: AbortSignal.timeout(15_000),
  })

  if (response.ok) return { ok: true, value: await response.json() as T }
  const problem = await response.json().catch(() => null) as { detail?: unknown } | null
  return { ok: false, status: response.status, detail: typeof problem?.detail === "string" ? problem.detail : undefined }
}

/**
 * Requests signed R2 uploads for the recipe's new image files.
 *
 * @param imageIds - All image IDs referenced by the submitted recipe.
 * @param imageSizes - PNG byte counts keyed by new image ID.
 */
export async function requestRecipeImageUploads(id: string, imageIds: string[], imageSizes: Record<string, number>) {
  "use server"
  return recipeRequest<ImageUpload[]>(`/recipe/${encodeURIComponent(id)}/images/presign`, "POST", { imageIds, imageSizes })
}

/** Submits the recipe against its last saved version after any new images have uploaded. */
export async function putRecipe(id: string, content: RecipeSaveContent, version: number) {
  "use server"
  return recipeRequest<{ version: number }>(`/recipe/${encodeURIComponent(id)}`, "PUT", { ...content, version })
}

/** Allocates a draft that the signed-in user can open in the recipe editor. */
export async function createRecipeDraft() {
  "use server"

  return recipeRequest<{ recipeId: string }>("/recipe", "POST", {
    title: "Untitled recipe",
    cookTime: "0",
  })
}
