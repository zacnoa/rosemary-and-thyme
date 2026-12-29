import type { RecipeDTO } from "./recipeTypes"

/** Builds the editable recipe payload used for change detection and saving. */
export function getRecipeSaveContent(recipe: RecipeDTO) {
  return {
    language: recipe.language,
    title: recipe.title,
    description: recipe.description,
    portions: recipe.portions,
    difficulty: recipe.difficulty,
    sideNote: recipe.sideNote,
    tagIds: (recipe.tagIds ?? recipe.tags?.map(tag => tag.id) ?? []).slice().sort(),
    imageIds: Object.keys(recipe.images).sort(),
    ingredients: recipe.ingredients,
    instructions: recipe.instructions,
    ingredientsOrder: recipe.ingredientsOrder,
    instructionsOrder: recipe.instructionsOrder,
    heroImagesOrder: recipe.heroImagesOrder,
    isPrivate: recipe.isPrivate,
    cookTime: recipe.cookTime,
  }
}

export type RecipeSaveContent = ReturnType<typeof getRecipeSaveContent>

export const maxIngredientUnitLength = 32

const uuidGroups = /^\+?[0-9a-f]+(?:-\+?[0-9a-f]+){4}$/i

function isUuid(id: string) {
  // UUID.fromString also accepts abbreviated hexadecimal groups.
  return id.length <= 36 && id.trim() === id && uuidGroups.test(id) &&
    id.split("-").every(group => BigInt(`0x${group.replace(/^\+/, "")}`) <= 0x7fffffffffffffffn)
}

function isCompleteOrder(order: string[], keys: string[]) {
  const ids = new Set(order)
  return order.length === keys.length && ids.size === keys.length && keys.every(id => ids.has(id))
}

function hasInvalidIds(order: string[], entries: [string, { id: string }][]) {
  return order.some(id => !isUuid(id)) || entries.some(([key, item]) => !isUuid(key) || !isUuid(item.id))
}

function validateImageReferences(
  heroImagesOrder: string[],
  imageIds: Set<string>,
  instructionImages: Set<string>,
  errors: string[],
) {
  if (new Set(heroImagesOrder).size !== heroImagesOrder.length) {
    errors.push("Remove duplicate images from the recipe gallery.")
  }
  if (heroImagesOrder.some(id => !imageIds.has(id))) {
    errors.push("The recipe gallery references an image that is missing.")
  }
  if ([...instructionImages].some(id => !imageIds.has(id))) {
    errors.push("An instruction references an image that is missing.")
  }
  if (heroImagesOrder.some(id => instructionImages.has(id))) {
    errors.push("An image cannot appear in both the gallery and an instruction.")
  }
}

/** Mirrors Kotlin's validateRecipe rules and the numeric DTO bounds. */
export function validateRecipeSaveContent(content: RecipeSaveContent) {
  const errors: string[] = []
  const ingredients = Object.entries(content.ingredients)
  const instructions = Object.entries(content.instructions)
  const imageIds = new Set(content.imageIds)
  const instructionImages = new Set(instructions.flatMap(([, instruction]) => instruction.images))

  if (!content.title.trim()) errors.push("Enter a recipe title.")
  if (content.title.length > 60) errors.push("Shorten the title to 60 characters or fewer.")
  if (imageIds.size > 20) errors.push("Keep at most 20 images in the recipe.")
  if ([...imageIds, ...content.heroImagesOrder, ...instructionImages].some(id => !isUuid(id))) {
    errors.push("Every recipe image must have a valid ID.")
  }
  if (hasInvalidIds(content.ingredientsOrder, ingredients)) {
    errors.push("Every ingredient must have a valid ID.")
  }
  if (hasInvalidIds(content.instructionsOrder, instructions)) {
    errors.push("Every instruction must have a valid ID.")
  }
  if (ingredients.some(([, ingredient]) => ingredient.name.length > 40)) {
    errors.push("Shorten ingredient names to 40 characters or fewer.")
  }
  if (instructions.some(([, instruction]) => instruction.text.length > 1000)) {
    errors.push("Shorten each instruction to 1,000 characters or fewer.")
  }
  if (!Number.isInteger(content.difficulty) || content.difficulty < 1 || content.difficulty > 5) {
    errors.push("Choose a difficulty between 1 and 5.")
  }
  if (content.description.length > 1000) errors.push("Shorten the description to 1,000 characters or fewer.")
  if (content.cookTime.length > 20) errors.push("Shorten the preparation time to 20 characters or fewer.")
  if (!isCompleteOrder(content.instructionsOrder, Object.keys(content.instructions))) {
    errors.push("The instruction order must include each instruction exactly once.")
  }
  if (instructions.some(([id, instruction]) => id !== instruction.id)) {
    errors.push("An instruction ID does not match its stored entry.")
  }
  if (!isCompleteOrder(content.ingredientsOrder, Object.keys(content.ingredients))) {
    errors.push("The ingredient order must include each ingredient exactly once.")
  }
  if (ingredients.some(([id, ingredient]) => id !== ingredient.id)) {
    errors.push("An ingredient ID does not match its stored entry.")
  }
  validateImageReferences(content.heroImagesOrder, imageIds, instructionImages, errors)
  if (!Number.isInteger(content.portions) || content.portions < 1 || content.portions > 32767) {
    errors.push("Enter a whole number of portions between 1 and 32,767.")
  }
  if (ingredients.some(([, ingredient]) => (ingredient.unit?.length ?? 0) > maxIngredientUnitLength)) {
    errors.push("Shorten ingredient units to 32 characters or fewer.")
  }
  if (ingredients.some(([, ingredient]) => !Number.isFinite(ingredient.amount))) {
    errors.push("Enter a valid amount for every ingredient.")
  }
  return errors
}
