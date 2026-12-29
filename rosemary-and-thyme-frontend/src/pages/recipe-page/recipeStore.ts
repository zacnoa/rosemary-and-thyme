import { createStore } from "solid-js"
import type { IngredientDTO, RecipeDTO } from "./recipeTypes"
import { createRecipeImageStore } from "./recipeImageStore"
import { createRecipeSave } from "./recipeSave"

/**
 * Creates an editable recipe store.
 *
 * @param {RecipeDTO} initialRecipe - Initial recipe data.
 * @returns The reactive recipe and its mutation methods.
 */
export function createRecipeStore(initialRecipe: RecipeDTO) {
  const [recipe, setRecipe] = createStore(initialRecipe)
  const { addImage, removeImage, deleteImage } = createRecipeImageStore()
  const { changed, saving, save } = createRecipeSave(recipe, initialRecipe, version => {
    setRecipe(draft => { draft.version = version })
  })

  const setTitle = (title: string) => setRecipe(draft => { draft.title = title })
  const setIsPrivate = (isPrivate: boolean) => setRecipe(draft => { draft.isPrivate = isPrivate })
  const setDescription = (description: string) => setRecipe(draft => { draft.description = description })
  const setLikedByViewer = (liked: boolean) => setRecipe(draft => {
    if (draft.likedByViewer === liked) return
    draft.likedByViewer = liked
    draft.likes += liked ? 1 : -1
  })
  const setTimesMade = (made: number) => setRecipe(draft => { draft.timesMade = made })
  const setPortions = (portions: number) => setRecipe(draft => { draft.portions = portions })
  const setDifficulty = (difficulty: number) => setRecipe(draft => { draft.difficulty = difficulty })
  const setCookTime = (cookTime: string) => setRecipe(draft => { draft.cookTime = cookTime })
  const setSideNote = (sideNote: string) => setRecipe(draft => { draft.sideNote = sideNote })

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
      delete draft.instructions[instructionId]
      for (const imageId of instruction?.images ?? []) deleteImage(draft, imageId)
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
    setLikedByViewer,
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
