import type { RecipeSaveProblem } from "./recipeStore"
import { requestRecipeImageUploads } from "./saveRecipe"

const maxImageBytes = 10 * 1024 * 1024

async function toPng(file: Blob) {
  if (file.type === "image/png") return file

  const bitmap = await createImageBitmap(file)
  try {
    const canvas = document.createElement("canvas")
    canvas.width = bitmap.width
    canvas.height = bitmap.height
    const context = canvas.getContext("2d")
    if (!context) throw new Error("Could not encode image.")
    context.drawImage(bitmap, 0, 0)
    return await new Promise<Blob>((resolve, reject) => {
      canvas.toBlob(png => {
        if (png) resolve(png)
        else reject(new Error("Could not encode image."))
      }, "image/png")
    })
  } finally {
    bitmap.close()
  }
}

/** Prepares new images and uploads them before the versioned recipe save. */
export async function uploadRecipeImages(
  recipeId: string,
  imageIds: string[],
  images: { imageId: string; file?: Blob }[],
): Promise<RecipeSaveProblem | undefined> {
  if (!images.length) return

  const files = new Map<string, Blob>()
  const errors: string[] = []
  for (const [index, { imageId, file }] of images.entries()) {
    try {
      if (!file) throw new Error("Missing image file.")
      const png = await toPng(file)
      if (!png.size || png.size > maxImageBytes) {
        errors.push(`New image ${index + 1} must be no larger than 10 MiB as PNG.`)
      } else {
        files.set(imageId, png)
      }
    } catch {
      errors.push(`Replace new image ${index + 1} with a readable image file.`)
    }
  }
  if (errors.length) return { kind: "validation", errors }

  const imageSizes = Object.fromEntries([...files].map(([id, file]) => [id, file.size]))
  const grants = await requestRecipeImageUploads(recipeId, imageIds, imageSizes)
  if (!grants.ok) return { kind: "failure", status: grants.status, detail: grants.detail }

  for (const grant of grants.value) {
    const file = files.get(grant.imageId)
    if (!file) throw new Error("Missing image file.")
    const response = await fetch(grant.uploadUrl, {
      method: "PUT",
      headers: grant.headers,
      body: file,
      signal: AbortSignal.timeout(45_000),
    })
    // A previous attempt may already have uploaded the same image.
    if (!response.ok && response.status !== 412) throw new Error("Image upload failed.")
  }
}
