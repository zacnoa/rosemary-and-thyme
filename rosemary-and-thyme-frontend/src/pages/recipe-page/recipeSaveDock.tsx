import { createSignal, useContext } from "solid-js"
import Button from "../shared/button"
import { DockModule } from "../shared/dock-context/dockContext"
import DockIcon from "../shared/dock-context/dockIcon"
import { dockButtonDecoration } from "../shared/dock-context/styles/dockStyles"
import { NotificationContext } from "../shared/notification-context/notificationContext"
import { UserContext } from "../shared/user-context/userContext"
import { RecipeContext } from "./recipeContext"
import { validateRecipeSaveContent, type RecipeSaveContent } from "./recipeSaveContent"
import { putRecipe, requestRecipeImageUploads } from "./saveRecipe"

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

/**
 * Registers the save panel for the recipe editor.
 * Validates a snapshot, uploads new PNGs to R2, then submits the versioned recipe.
 * Marks the submitted snapshot as saved so later edits remain pending.
 */
export default function RecipeSaveDock() {
  const { recipe, editContent, savedContent, markSaved } = useContext(RecipeContext)
  const { notify } = useContext(NotificationContext)
  const user = useContext(UserContext)
  const [saving, setSaving] = createSignal(false)
  const changed = () => editContent() !== savedContent()
  const canSave = () => user()?.id === recipe.userId
  let inFlight = false

  function reportErrors(errors: string[]) {
    notify({
      message: ["Fix these issues before saving:", ...errors.map(error => `• ${error}`)].join("\n"),
      severity: "error",
    })
  }

  function reportFailure(status: number, detail?: string) {
    if (status === 400 && detail) {
      reportErrors(detail.split("\n").filter(Boolean))
      return
    }

    const message = status === 401
      ? "Sign in again to save this recipe."
      : status === 409
        ? detail ?? "The recipe could not be saved because its version or images changed."
        : status === 403 || status === 404
          ? "This recipe is unavailable or you don’t have permission to save it."
          : "Couldn’t save the recipe. Your changes are still here. Try again."
    notify({ message, severity: "error" })
  }

  async function save() {
    if (inFlight || !canSave() || !changed()) return

    const snapshot = editContent()
    const content = JSON.parse(snapshot) as RecipeSaveContent
    const errors = validateRecipeSaveContent(content)
    if (errors.length) {
      reportErrors(errors)
      return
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
      if (newImages.length) {
        const files = new Map<string, Blob>()
        const imageErrors: string[] = []
        for (const [index, { imageId, file }] of newImages.entries()) {
          try {
            if (!file) throw new Error("Missing image file.")
            const png = await toPng(file)
            if (!png.size || png.size > maxImageBytes) {
              imageErrors.push(`New image ${index + 1} must be no larger than 10 MiB as PNG.`)
            } else {
              files.set(imageId, png)
            }
          } catch {
            imageErrors.push(`Replace new image ${index + 1} with a readable image file.`)
          }
        }
        if (imageErrors.length) {
          reportErrors(imageErrors)
          return
        }

        const imageSizes = Object.fromEntries([...files].map(([imageId, file]) => [imageId, file.size]))
        const grants = await requestRecipeImageUploads(id, content.imageIds, imageSizes)
        if (!grants.ok) {
          reportFailure(grants.status, grants.detail)
          return
        }

        for (const grant of grants.value) {
          const file = files.get(grant.imageId)
          if (!file) throw new Error("Missing image file.")
          const upload = await fetch(grant.uploadUrl, {
            method: "PUT",
            headers: grant.headers,
            body: file,
            signal: AbortSignal.timeout(45_000),
          })
          if (!upload.ok && upload.status !== 412) throw new Error("Image upload failed.")
        }
      }

      const saved = await putRecipe(id, content, version)
      if (!saved.ok) {
        reportFailure(saved.status, saved.detail)
        return
      }
      if (!Number.isSafeInteger(saved.value.version)) throw new Error("Missing recipe version.")

      markSaved(snapshot, saved.value.version)
      notify({ message: "Recipe saved.", severity: "info", miliseconds: 3000 })
    } catch {
      reportFailure(500)
    } finally {
      inFlight = false
      setSaving(false)
    }
  }

  return (
    <DockModule
      id="save-recipe"
      label="Save recipe"
      icon={() => <DockIcon class="text-green" path="M5 3h12l4 4v13a1 1 0 0 1-1 1H4a1 1 0 0 1-1-1V5a2 2 0 0 1 2-2Zm2 0v6h10V3M7 21v-8h10v8" />}
      render={() => (
        <div class="space-y-3">
          <p role="status" class="text-sm">
            {!canSave()
              ? "Only the recipe owner can save changes."
              : changed()
                ? "You have unsaved changes."
                : "All changes are saved."}
          </p>
          <Button
            decoration={`${dockButtonDecoration} border-background/45 disabled:cursor-default disabled:opacity-60`}
            disabled={!canSave() || !changed() || saving()}
            onClick={() => void save()}
          >
            {saving() ? "Saving…" : "Save changes"}
          </Button>
        </div>
      )}
    />
  )
}
