import { createRoot, flush } from "solid-js"
import { afterEach, expect, test, vi } from "vitest"
import { postRecipe, putRecipe } from "./saveRecipe"
import { createRecipeStore, type RecipeDTO } from "./recipeStore"

function recipe(): RecipeDTO {
  return {
    id: "recipe",
    userId: "owner",
    userName: "Ada",
    language: "en",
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

vi.mock("./saveRecipe", () => ({ postRecipe: vi.fn(), putRecipe: vi.fn() }))

test("retries a failed creation with the same ID and uses PUT after creation", async () => {
  const id = crypto.randomUUID()
  const { store, dispose } = createRoot(dispose => ({
    store: createRecipeStore({ ...recipe(), id, version: 0 }),
    dispose,
  }))
  try {
    expect(postRecipe).not.toHaveBeenCalled()
    store.setTitle("New soup")
    flush()
    vi.mocked(postRecipe)
      .mockResolvedValueOnce({ ok: false, status: 500 })
      .mockResolvedValueOnce({ ok: true, value: { recipeId: id, version: 1 } })
    expect(await store.save()).toMatchObject({ kind: "failure" })
    expect(store.changed()).toBe(true)
    expect(await store.save()).toEqual({ kind: "saved" })
    expect(store.changed()).toBe(false)
    expect(vi.mocked(postRecipe).mock.calls.map(call => call[0])).toEqual([id, id])

    store.setTitle("Updated soup")
    flush()
    vi.mocked(putRecipe).mockResolvedValueOnce({ ok: true, value: { version: 2 } })
    await store.save()
    expect(putRecipe).toHaveBeenCalledWith(id, expect.objectContaining({ title: "Updated soup" }), 1)
  } finally {
    dispose()
  }
})
