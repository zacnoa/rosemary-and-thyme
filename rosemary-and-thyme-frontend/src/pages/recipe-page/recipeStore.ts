import { createMemo, createSignal, createStore } from "solid-js"
import { getRecipeSaveContent } from "./recipeSaveContent"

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

  function markSaved(content: string, version: number) {
    setRecipe(draft => { draft.version = version })
    setSavedContent(content)
  }

  /**
   * Updates the recipe title.
   *
   * @param {string} title - New title.
   */
  const setTitle = (title: string) => {
    setRecipe(draft => { draft.title = title })
  }
  /**
   * Adds a hero image with a local preview.
   *
   * @param {Blob} file - Image data.
   */
  const addHeroImage = (file: Blob) => {
    setRecipe(draft => {
      const uuid=crypto.randomUUID()
      const previewURL=URL.createObjectURL(file)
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
      const previewURL = draft.images[imageId]?.previewURL
      if (previewURL) URL.revokeObjectURL(previewURL)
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
   * @param {Partial<Pick<IngredientDTO, "name" | "amount">>} changes - Fields to update.
   */
  const editIngredient = (
    ingredientId: string,
    changes: Partial<Pick<IngredientDTO, "name" | "amount">>,
  ) => {
    setRecipe(draft => {
      const ingredient = draft.ingredients[ingredientId]
      if (!ingredient) return

      if (changes.name !== undefined) ingredient.name = changes.name
      if (changes.amount !== undefined) ingredient.amount = changes.amount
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
      const previewURL=URL.createObjectURL(file)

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
      const previewURL = draft.images[imageId]?.previewURL
      if (previewURL) URL.revokeObjectURL(previewURL)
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
        const previewURL = draft.images[imageId]?.previewURL
        if (previewURL) URL.revokeObjectURL(previewURL)
        delete draft.images[imageId]
      }
      delete draft.instructions[instructionId]
      const index = draft.instructionsOrder.indexOf(instructionId)
      if (index !== -1) draft.instructionsOrder.splice(index, 1)
    })
  }
  return {
    recipe,
    savedContent,
    editContent,
    markSaved,
    setTitle,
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

