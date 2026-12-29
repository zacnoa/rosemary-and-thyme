import type { RecipeTag } from "../shared/recipeTagCatalog"

export type RecipeSaveProblem =
  | { kind: "validation"; errors: string[] }
  | { kind: "failure"; status: number; detail?: string }

export type RecipeSaveOutcome = { kind: "saved" } | RecipeSaveProblem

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
