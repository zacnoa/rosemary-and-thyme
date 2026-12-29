import { createRoot, flush } from "solid-js"
import { afterEach, expect, test, vi } from "vitest"
import { postRecipe, putRecipe } from "./saveRecipe"
import { createRecipeStore } from "./recipeStore"
import type { RecipeDTO } from "./recipeTypes"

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

test("keeps a shared image until the last instruction stops using it", () => {
  const initial = recipe()
  initial.images.photo = { id: "photo" }
  initial.instructionsOrder = ["a", "b"]
  for (const id of initial.instructionsOrder) {
    initial.instructions[id] = { id, text: "", images: ["photo"] }
  }
  const { store, dispose } = createRoot(dispose => ({ store: createRecipeStore(initial), dispose }))
  try {
    store.removeInstruction("a")
    flush()
    expect(store.recipe.images.photo.id).toBe("photo")
    store.removeInstructionImage("b", "photo")
    flush()
    expect(store.recipe.images.photo).toBeUndefined()
  } finally {
    dispose()
  }
})

test("liking and unliking update the viewer and count without editing the recipe", () => {
  const { store, dispose } = createRoot(dispose => ({ store: createRecipeStore(recipe()), dispose }))
  try {
    for (const liked of [true, false]) {
      store.setLikedByViewer(liked)
      flush()
      expect(store.recipe.likedByViewer).toBe(liked)
      expect(store.recipe.likes).toBe(Number(liked))
      expect(store.changed()).toBe(false)
    }
  } finally {
    dispose()
  }
})

test("edits made during a save remain pending for the next version", async () => {
  const { store, dispose } = createRoot(dispose => ({ store: createRecipeStore(recipe()), dispose }))
  try {
    vi.mocked(putRecipe)
      .mockResolvedValueOnce({ ok: true, value: { version: 2 } })
      .mockResolvedValueOnce({ ok: true, value: { version: 3 } })
    store.setTitle("First edit")
    flush()
    const saving = store.save()
    store.setTitle("Second edit")
    flush()
    expect(await saving).toEqual({ kind: "saved" })
    expect(putRecipe).toHaveBeenLastCalledWith("recipe", expect.objectContaining({ title: "First edit" }), 1)
    expect(store.changed()).toBe(true)
    expect(await store.save()).toEqual({ kind: "saved" })
    expect(putRecipe).toHaveBeenLastCalledWith("recipe", expect.objectContaining({ title: "Second edit" }), 2)
    expect(store.changed()).toBe(false)
  } finally {
    dispose()
  }
})
