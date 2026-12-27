import { createMemo, createSignal, createStore, onCleanup } from "solid-js"
import { getRecipeSaveContent, validateRecipeSaveContent, type RecipeSaveContent } from "./recipeSaveContent"
import type { RecipeTag } from "../shared/recipeTagCatalog"
import { postRecipe, putRecipe } from "./saveRecipe"
import { uploadRecipeImages } from "./uploadRecipeImages"

export type RecipeSaveProblem =
  | { kind: "validation"; errors: string[] }
  | { kind: "failure"; status: number; detail?: string }

type RecipeSaveOutcome = { kind: "saved" } | RecipeSaveProblem

export interface RecipeDTO {
  id: string,
  userId: string,
  userName: string,
  language: string,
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
      const uploadProblem = await uploadRecipeImages(id, content.imageIds, newImages)
      if (uploadProblem) return uploadProblem

      const saved = version === 0
        ? await postRecipe(id, content)
        : await putRecipe(id, content, version)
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

  const setTitle = (title: string) => setRecipe(draft => { draft.title = title })
  const setIsPrivate = (isPrivate: boolean) => setRecipe(draft => { draft.isPrivate = isPrivate })
  const setDescription = (description: string) => setRecipe(draft => { draft.description = description })
  const setLikes = (likes: number) => setRecipe(draft => { draft.likes = likes })
  const setTimesMade = (made: number) => setRecipe(draft => { draft.timesMade = made })
  const setPortions = (portions: number) => setRecipe(draft => { draft.portions = portions })
  const setDifficulty = (difficulty: number) => setRecipe(draft => { draft.difficulty = difficulty })
  const setCookTime = (cookTime: string) => setRecipe(draft => { draft.cookTime = cookTime })
  const setSideNote = (sideNote: string) => setRecipe(draft => { draft.sideNote = sideNote })

  function addImage(draft: RecipeDTO, order: string[], file: Blob) {
    const id = crypto.randomUUID()
    draft.images[id] = { id, fileBlob: file, previewURL: createPreview(file) }
    order.push(id)
  }

  function deleteImage(draft: RecipeDTO, imageId: string) {
    releasePreview(draft.images[imageId]?.previewURL)
    delete draft.images[imageId]
  }

  function removeImage(draft: RecipeDTO, order: string[], imageId: string) {
    const index = order.indexOf(imageId)
    if (index === -1) return
    order.splice(index, 1)
    deleteImage(draft, imageId)
  }

  /**
   * Adds a hero image with a local preview.
   *
   * @param {Blob} file - Image data.
   */
  const addHeroImage = (file: Blob) => {
    setRecipe(draft => addImage(draft, draft.heroImagesOrder, file))
  }

  /** Removes the image from the gallery and releases its local preview. */
  const removeHeroImage = (imageId: string) => {
    setRecipe(draft => removeImage(draft, draft.heroImagesOrder, imageId))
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
      const instruction = draft.instructions[instructionId]
      if (instruction) addImage(draft, instruction.images, file)
    })
  }

  /** Removes the image from the instruction and releases its local preview. */
  const removeInstructionImage = (instructionId: string, imageId: string) => {
    setRecipe(draft => {
      const instruction = draft.instructions[instructionId]
      if (instruction) removeImage(draft, instruction.images, imageId)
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
      for (const imageId of instruction?.images ?? []) deleteImage(draft, imageId)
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
    setLanguage: (language: string) => setRecipe(draft => { draft.language = language }),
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
