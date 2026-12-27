import type { User } from "../shared/user-context/getAboutMe"
import { RecipeContext } from "./recipeContext"
import RecipeEditorContent from "./recipeEditorContent"
import { createRecipeStore } from "./recipeStore"

function newRecipe(user: User) {
  return createRecipeStore({
    id: crypto.randomUUID(),
    userId: user.id,
    userName: user.username,
    language: user.preferredLanguage ?? user.browserLanguage,
    title: "",
    description: "",
    likes: 0,
    timesMade: 0,
    portions: 1,
    difficulty: 1,
    cookTime: "0",
    sideNote: "",
    createdDate: new Date(),
    images: {},
    ingredients: {},
    instructions: {},
    ingredientsOrder: [],
    instructionsOrder: [],
    heroImagesOrder: [],
    isPrivate: false,
    likedByViewer: false,
    version: 0,
  })
}

export default function NewRecipePage(props: { user: User }) {
  return (
    <main>
      <RecipeContext value={newRecipe(props.user)}>
        <RecipeEditorContent isNew />
      </RecipeContext>
    </main>
  )
}
