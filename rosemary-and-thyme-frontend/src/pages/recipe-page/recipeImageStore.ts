import { onCleanup } from "solid-js"
import type { RecipeDTO } from "./recipeTypes"

export function createRecipeImageStore() {
  const previewUrls = new Set<string>()

  onCleanup(() => {
    for (const url of previewUrls) URL.revokeObjectURL(url)
    previewUrls.clear()
  })

  function createPreview(file: Blob) {
    const url = URL.createObjectURL(file)
    previewUrls.add(url)
    return url
  }

  function releasePreview(url?: string) {
    if (url && previewUrls.delete(url)) URL.revokeObjectURL(url)
  }

  function addImage(draft: RecipeDTO, order: string[], file: Blob) {
    const id = crypto.randomUUID()
    draft.images[id] = { id, fileBlob: file, previewURL: createPreview(file) }
    order.push(id)
  }

  function deleteImage(draft: RecipeDTO, imageId: string) {
    if (Object.values(draft.instructions).some(step => step.images.includes(imageId))) return
    releasePreview(draft.images[imageId]?.previewURL)
    delete draft.images[imageId]
  }

  function removeImage(draft: RecipeDTO, order: string[], imageId: string) {
    const index = order.indexOf(imageId)
    if (index === -1) return
    order.splice(index, 1)
    deleteImage(draft, imageId)
  }

  return { addImage, removeImage, deleteImage }
}
