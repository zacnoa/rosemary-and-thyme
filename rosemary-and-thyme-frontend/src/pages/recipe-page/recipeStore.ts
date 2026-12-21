import { createMemo, createSignal, createStore, onCleanup } from "solid-js"
import { getRecipeSaveContent, validateRecipeSaveContent, type RecipeSaveContent } from "./recipeSaveContent"
import type { RecipeTag } from "../shared/recipeTagCatalog"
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

type RecipeSaveOutcome =
  | { kind: "saved" }
  | { kind: "validation"; errors: string[] }
  | { kind: "failure"; status: number; detail?: string }

export interface RecipeDTO {
  id: string,
  userId: string,
  userName: string,
  title: string,
  description: string,
  likes: number,
  timesMade: number,
  portions: number,
  difficulty: number,
  cookTime: string,
  sideNote: string,
  createdDate: Date,

  tags?: RecipeTag[],
  tagIds?: string[],
  images: Record<string, ImageDTO>,
  ingredients: Record<string, IngredientDTO>,
  instructions: Record<string, InstructionDTO>,

  ingredientsOrder: Array<string>,
  instructionsOrder: Array<string>,
  heroImagesOrder: Array<string>,

  isPrivate: boolean,
  isDraft: boolean,
  likedByViewer: boolean,
  version: number
}

export interface IngredientDTO {
  id: string,
  name: string,
  amount: number
  unit?: string
}
export interface InstructionDTO {
  id: string,
  text: string,
  images: Array<string>
}

export interface ImageDTO {
  id: string,
  url?: string,
  fileBlob?: Blob,
  previewURL?: string
}
/**
 * Creates an editable recipe store.
 *
 * @param {RecipeDTO} initialRecipe - Initial recipe data.
 * @returns The reactive recipe and its mutation methods.
 */
export function createRecipeStore(initialRecipe: RecipeDTO) {
  const [recipe, setRecipe] = createStore(initialRecipe)
  const [savedContent, setSavedContent] = createSignal(JSON.stringify(getRecipeSaveContent(initialRecipe)))
  const editContent = createMemo(() => JSON.stringify(getRecipeSaveContent(recipe)))

  const changed = () => editContent() !== savedContent()
  const [saving, setSaving] = createSignal(false)
  const previewUrls = new Set<string>()
  let inFlight = false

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
          return { kind: "validation", errors: imageErrors }
        }

        const imageSizes = Object.fromEntries([...files].map(([imageId, file]) => [imageId, file.size]))
        const grants = await requestRecipeImageUploads(id, content.imageIds, imageSizes)
        if (!grants.ok) {
          return { kind: "failure", status: grants.status, detail: grants.detail }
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
        return { kind: "failure", status: saved.status, detail: saved.detail }
      }
      if (!Number.isSafeInteger(saved.value.version)) throw new Error("Missing recipe version.")

      setRecipe(draft => { draft.version = saved.value.version })
      setSavedContent(snapshot)
      return { kind: "saved" }
    } catch {
      return { kind: "failure", status: 500 }
    } finally {
      inFlight = false
      setSaving(false)
    }
  }

  /**
   * Updates the recipe title.
   *
   * @param {string} title - New title.
   */
  const setTitle = (title: string) => {
    setRecipe(draft => { draft.title = title })
  }
  const setIsPrivate = (isPrivate: boolean) => {
    setRecipe(draft => { draft.isPrivate = isPrivate })
  }

  /**
   * Adds a hero image with a local preview.
   *
   * @param {Blob} file - Image data.
   */
  const addHeroImage = (file: Blob) => {
    setRecipe(draft => {
      const uuid=crypto.randomUUID()
      const previewURL = createPreview(file)
      draft.images[uuid] = {id:uuid,fileBlob:file,previewURL:previewURL}
      draft.heroImagesOrder.push(uuid)
    })
  }
  /**
   * Removes a hero image and releases its local preview.
   *
   * @param {string} imageId - Image identifier.
   */
  const removeHeroImage = (imageId: string) => {
    setRecipe(draft => {
      const index = draft.heroImagesOrder.indexOf(imageId)
      if (index === -1) return

      draft.heroImagesOrder.splice(index, 1)
      releasePreview(draft.images[imageId]?.previewURL)
      delete draft.images[imageId]
    })
  }
  /**
   * Updates the recipe description.
   *
   * @param {string} description - New description.
   */
  const setDescription = (description: string) => {
    setRecipe(draft => { draft.description = description })
  }
  /**
   * Updates the like count.
   *
   * @param {number} likes - New like count.
   */
  const setLikes = (likes: number) => {
    setRecipe(draft => { draft.likes = likes })
  }
  /**
   * Updates the number of times the recipe was made.
   *
   * @param {number} made - New count.
   */
  const setTimesMade = (made: number) => {
    setRecipe(draft => { draft.timesMade = made })
  }
  /**
   * Updates the number of portions.
   *
   * @param {number} portions - New portion count.
   */
  const setPortions = (portions: number) => {
    setRecipe(draft => { draft.portions = portions })
  }
  /**
   * Updates the recipe difficulty.
   *
   * @param {number} difficulty - New difficulty value.
   */
  const setDifficulty = (difficulty: number) => {
    setRecipe(draft => {
      draft.difficulty = difficulty
    })
  }
  /**
   * Updates the cooking time.
   *
   * @param {string} cookTime - New cooking time.
   */
  const setCookTime = (cookTime: string) => {
    setRecipe(draft => {
      draft.cookTime = cookTime
    })
  }
  /**
   * Updates the recipe note.
   *
   * @param {string} sideNote - New note.
   */
  const setSideNote = (sideNote: string) => {
    setRecipe(draft => {
      draft.sideNote = sideNote
    })
  }
  /** Appends an empty ingredient. */
  const addIngredient = () => {
    setRecipe(draft => {
      const uuid = crypto.randomUUID()
      draft.ingredients[uuid] = { id: uuid, name: "", amount: 0 }
      draft.ingredientsOrder.push(uuid)
    })
  }
  /**
   * Updates the supplied fields of an existing ingredient.
   *
   * @param {string} ingredientId - Ingredient identifier.
   * @param {Partial<Pick<IngredientDTO, "name" | "amount" | "unit">>} changes - Fields to update.
   */
  const editIngredient = (
    ingredientId: string,
    changes: Partial<Pick<IngredientDTO, "name" | "amount" | "unit">>,
  ) => {
    setRecipe(draft => {
      const ingredient = draft.ingredients[ingredientId]
      if (!ingredient) return

      if (changes.name !== undefined) ingredient.name = changes.name
      if (changes.amount !== undefined) ingredient.amount = changes.amount
      if (changes.unit !== undefined) ingredient.unit = changes.unit
    })
  }

  /**
   * Removes an ingredient from the recipe and its display order.
   *
   * @param {string} ingredientId - Ingredient identifier.
   */
  const removeIngredient = (ingredientId: string) => {
    setRecipe(draft => {
      delete draft.ingredients[ingredientId]
      const index = draft.ingredientsOrder.indexOf(ingredientId)
      if (index !== -1) draft.ingredientsOrder.splice(index, 1)
    })
  }
  /** Appends an empty instruction. */
  const addInstruction = () => {
    setRecipe(draft => {
      const uuid = crypto.randomUUID()
      draft.instructions[uuid] = { id: uuid, text: "", images: [] }
      draft.instructionsOrder.push(uuid)
    })
  }
  /**
   * Attaches an image with a local preview to an instruction.
   *
   * @param {string} instructionId - Instruction identifier.
   * @param {Blob} file - Image data.
   */
  const addInstructionImage = (instructionId: string, file: Blob) => {
    setRecipe(draft => {
      const uuid=crypto.randomUUID()
      draft.instructions[instructionId].images.push(uuid)
      const previewURL = createPreview(file)

      draft.images[uuid] ={id:uuid,fileBlob:file,previewURL:previewURL}
    })
  }
  /**
   * Removes an image from an instruction and releases its local preview.
   *
   * @param {string} instructionId - Instruction identifier.
   * @param {string} imageId - Image identifier.
   */
  const removeInstructionImage = (instructionId: string, imageId: string) => {
    setRecipe(draft => {
      const instruction = draft.instructions[instructionId]
      if (!instruction) return
      const index = instruction.images.indexOf(imageId)
      if (index === -1) return

      instruction.images.splice(index, 1)
      releasePreview(draft.images[imageId]?.previewURL)
      delete draft.images[imageId]
    })
  }
  /**
   * Updates the text of an existing instruction.
   *
   * @param {string} instructionId - Instruction identifier.
   * @param {string} text - Updated instruction text.
   */
  const editInstruction = (instructionId: string, text: string) => {
    setRecipe(draft => {
      const instruction = draft.instructions[instructionId]
      if (instruction) instruction.text = text
    })
  }
  /**
   * Removes an instruction and its images.
   *
   * @param {string} instructionId - Instruction identifier.
   */
  const removeInstruction = (instructionId: string) => {
    setRecipe(draft => {
      const instruction = draft.instructions[instructionId]
      for (const imageId of instruction?.images ?? []) {
        releasePreview(draft.images[imageId]?.previewURL)
        delete draft.images[imageId]
      }
      delete draft.instructions[instructionId]
      const index = draft.instructionsOrder.indexOf(instructionId)
      if (index !== -1) draft.instructionsOrder.splice(index, 1)
    })
  }
  return {
    recipe,
    changed,
    saving,
    save,
    setTitle,
    setIsPrivate,
    setTagIds: (tagIds: string[]) => setRecipe(draft => { draft.tagIds = tagIds }),
    addHeroImage,
    removeHeroImage,
    setDescription,
    setLikes,
    setTimesMade,
    setPortions,
    setDifficulty,
    setCookTime,
    setSideNote,
    addIngredient,
    editIngredient,
    removeIngredient,
    addInstruction,
    addInstructionImage,
    removeInstructionImage,
    editInstruction,
    removeInstruction
  }
}

export type RecipeStore = ReturnType<typeof createRecipeStore>

