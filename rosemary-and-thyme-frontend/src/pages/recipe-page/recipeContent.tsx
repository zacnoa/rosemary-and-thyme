import { useContext } from "solid-js"
import { RecipeContext } from "./recipeContext"
import RecipeHeader, { RecipeDate, RecipeDescription, RecipeStats, RecipeTitle } from "./recipeHeader/recipeHeader"
import RecipeInformationLayout, { RecipeIngredients, RecipeInformation } from "./recipeInformation/recipeInformation"
import RecipeInstructionsLayout, { RecipeInstructions } from "./recipeInstructions/recipeInstructions"
import RecipeSideNotesLayout, { RecipeSideNotes } from "./recipeSideNotes/recipeSideNotes"



export default function RecipeContent() {

  const {recipe} = useContext(RecipeContext)


  return (
    <article class="md:mt-5 mt-3 mx-auto w-full md:max-w-3xl px-4 flex flex-col gap-y-15">
      <RecipeHeader
        title={<RecipeTitle title={recipe.title} />}
        stats={<RecipeStats likes={recipe.likes} timesMade={recipe.timesMade} />}
        description={<RecipeDescription description={recipe.description} />}
        datum={<RecipeDate date={recipe.createdDate} />}
      />
      <RecipeInformationLayout
        ingredients={
          <RecipeIngredients
            ingredients={recipe.ingredients}
            ingredientsOrder={recipe.ingredientsOrder}
          />
        }
        information={
          <RecipeInformation
            cookTime={recipe.cookTime}
            portions={recipe.portions}
            difficulty={recipe.difficulty}
          />
        }
      />
      <RecipeInstructionsLayout
        instructions={
          <RecipeInstructions
            instructions={recipe.instructions}
            instructionsOrder={recipe.instructionsOrder}
          />
        }
      />
      <RecipeSideNotesLayout notes={<RecipeSideNotes text={recipe.sideNote} />} />
    </article>
  )

}
