import { createMemo, createSignal } from "solid-js"
import type { RecipeDTO, RecipeSaveOutcome } from "./recipeTypes"
import { getRecipeSaveContent, validateRecipeSaveContent, type RecipeSaveContent } from "./recipeSaveContent"
import { postRecipe, putRecipe } from "./saveRecipe"
import { uploadRecipeImages } from "./uploadRecipeImages"

export function createRecipeSave(recipe: RecipeDTO, initialRecipe: RecipeDTO, setVersion: (version: number) => void) {
  const [savedContent, setSavedContent] = createSignal(JSON.stringify(getRecipeSaveContent(initialRecipe)))
  const editContent = createMemo(() => JSON.stringify(getRecipeSaveContent(recipe)))

  const changed = () => editContent() !== savedContent()
  const [saving, setSaving] = createSignal(false)
  let inFlight = false

  async function save(): Promise<RecipeSaveOutcome | undefined> {
    if (inFlight || !changed()) return

    const snapshot = editContent()
    const content = JSON.parse(snapshot) as RecipeSaveContent
    const errors = validateRecipeSaveContent(content)
    if (errors.length) {
      return { kind: "validation", errors }
    }

    const id = recipe.id
    const version = recipe.version
    const savedImageIds = new Set((JSON.parse(savedContent()) as RecipeSaveContent).imageIds)
    const newImages = content.imageIds
      .filter(imageId => !savedImageIds.has(imageId))
      .map(imageId => ({ imageId, file: recipe.images[imageId]?.fileBlob }))

    inFlight = true
    setSaving(true)

    try {
      const uploadProblem = await uploadRecipeImages(id, content.imageIds, newImages)
      if (uploadProblem) return uploadProblem

      const saved = version === 0
        ? await postRecipe(id, content)
        : await putRecipe(id, content, version)
      if (!saved.ok) {
        return { kind: "failure", status: saved.status, detail: saved.detail }
      }
      if (!Number.isSafeInteger(saved.value.version)) throw new Error("Missing recipe version.")

      setVersion(saved.value.version)
      setSavedContent(snapshot)
      return { kind: "saved" }
    } catch {
      return { kind: "failure", status: 500 }
    } finally {
      inFlight = false
      setSaving(false)
    }
  }

  return { changed, saving, save }
}
