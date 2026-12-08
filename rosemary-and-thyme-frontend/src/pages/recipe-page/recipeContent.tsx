import { createSignal, Show, useContext } from "solid-js"
import { RecipeContext } from "./recipeContext"
import { recipeContentLayout } from "./recipeStyles"
import RecipeHeader, { RecipeDate, RecipeDescription, RecipeStats, RecipeTitle } from "./recipeHeader/recipeHeader"
import RecipeInformationLayout, {
  RecipeIngredients,
  RecipeInformation,
  RecipePortionSelector,
} from "./recipeInformation/recipeInformation"
import RecipeImagesLayout, { RecipeImages } from "./recipeImages/recipeImages"
import RecipeInstructionsLayout, { RecipeInstructions } from "./recipeInstructions/recipeInstructions"
import RecipeSideNotesLayout, { RecipeSideNotes } from "./recipeSideNotes/recipeSideNotes"



export default function RecipeContent() {

  const {recipe} = useContext(RecipeContext)
  const [selectedPortions, setSelectedPortions] = createSignal<number>()
  const basePortions = () => Math.max(1, recipe.portions)
  const portions = () => selectedPortions() ?? basePortions()


  return (
    <article class={recipeContentLayout}>
      <RecipeHeader
        title={<RecipeTitle title={recipe.title} />}
        stats={<RecipeStats likes={recipe.likes} timesMade={recipe.timesMade} />}
        description={<RecipeDescription description={recipe.description} />}
        datum={<RecipeDate date={recipe.createdDate} />}
      />
      <Show when={recipe.heroImagesOrder.length > 0}>
        <section>
          <h2 class="sr-only">Recipe photos</h2>
          <RecipeImagesLayout
            variant="banner"
            label="Recipe photos"
            images={
              <RecipeImages images={recipe.images} imageIds={recipe.heroImagesOrder} />
            }
          />
        </section>
      </Show>
      <RecipeInformationLayout
        ingredientsHeading={
          <RecipePortionSelector portions={portions()} setPortions={setSelectedPortions} />
        }
        ingredients={
          <RecipeIngredients
            ingredients={recipe.ingredients}
            ingredientsOrder={recipe.ingredientsOrder}
            portionScale={portions() / basePortions()}
          />
        }
        information={
          <RecipeInformation
            cookTime={recipe.cookTime}
            portions={portions()}
            difficulty={recipe.difficulty}
          />
        }
      />
      <RecipeInstructionsLayout
        instructions={
          <RecipeInstructions
            instructions={recipe.instructions}
            instructionsOrder={recipe.instructionsOrder}
            images={recipe.images}
          />
        }
      />
      <RecipeSideNotesLayout notes={<RecipeSideNotes text={recipe.sideNote} />} />
    </article>
  )

}
