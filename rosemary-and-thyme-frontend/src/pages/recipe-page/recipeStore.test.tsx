import { createRoot, flush } from "solid-js"
import { afterEach, expect, test, vi } from "vitest"
import { createRecipeStore, type RecipeDTO } from "./recipeStore"

function recipe(): RecipeDTO {
  return {
    id: "recipe",
    userId: "owner",
    userName: "Ada",
    title: "Soup",
    description: "",
    likes: 0,
    timesMade: 0,
    portions: 1,
    difficulty: 1,
    cookTime: "10m",
    sideNote: "",
    createdDate: new Date(0),
    images: {},
    ingredients: {},
    instructions: {},
    ingredientsOrder: [],
    instructionsOrder: [],
    heroImagesOrder: [],
    isPrivate: false,
    isDraft: false,
    likedByViewer: false,
    version: 1,
  }
}

afterEach(() => vi.unstubAllGlobals())

test("removes image references and releases only the previews belonging to those images", () => {
  const createObjectURL = vi.fn()
    .mockReturnValueOnce("blob:gallery")
    .mockReturnValueOnce("blob:instruction")
  const revokeObjectURL = vi.fn()
  vi.stubGlobal("URL", Object.assign(class extends URL {}, { createObjectURL, revokeObjectURL }))

  const { store, dispose } = createRoot(dispose => ({ store: createRecipeStore(recipe()), dispose }))
  try {
    const image = new Blob([], { type: "image/png" })
    store.addInstruction()
    store.addHeroImage(image)
    flush()

    const instructionId = store.recipe.instructionsOrder[0]
    store.addInstructionImage(instructionId, image)
    flush()

    const galleryId = store.recipe.heroImagesOrder[0]
    const instructionImageId = store.recipe.instructions[instructionId].images[0]
    expect(instructionImageId).not.toBe(galleryId)

    store.removeInstruction(instructionId)
    store.addInstructionImage(instructionId, image)
    flush()

    expect(store.recipe.instructionsOrder).toEqual([])
    expect(Object.keys(store.recipe.images)).toEqual([galleryId])
    expect(revokeObjectURL.mock.calls).toEqual([["blob:instruction"]])

    store.removeHeroImage(galleryId)
    flush()
    expect(store.recipe.heroImagesOrder).toEqual([])
    expect(Object.keys(store.recipe.images)).toEqual([])
    expect(revokeObjectURL.mock.calls).toEqual([["blob:instruction"], ["blob:gallery"]])
  } finally {
    dispose()
  }
})
