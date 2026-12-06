import { useContext } from "solid-js"
import { RecipeContext } from "./recipeContext"
import RecipeHeaderLayout, {
  RecipeDate,
  RecipeDescriptionEdit,
  RecipeStats,
  RecipeTitleEdit,
} from "./recipeHeader/recipeHeader"
import RecipeInformationLayout, {
  RecipeInformationEdit,
  RecipeIngredientsEdit,
} from "./recipeInformation/recipeInformation"
import RecipeInstructionsLayout, { RecipeInstructionsEdit } from "./recipeInstructions/recipeInstructions"
import RecipeSideNotesLayout, { RecipeSideNotesEdit } from "./recipeSideNotes/recipeSideNotes"
import { recipeContentLayout } from "./recipeStyles"

export default function RecipeEdit() {
  const {
    recipe,
    setTitle,
    setDescription,
    editIngredient,
    addIngredient,
    removeIngredient,
    setCookTime,
    setPortions,
    setDifficulty,
    editInstruction,
    addInstruction,
    removeInstruction,
    setSideNote,
  } = useContext(RecipeContext)

  return (
    <article class={recipeContentLayout}>
      <h1 class="sr-only">Edit recipe</h1>
      <RecipeHeaderLayout
        title={<RecipeTitleEdit title={recipe.title} setTitle={setTitle} />}
        stats={<RecipeStats likes={recipe.likes} timesMade={recipe.timesMade} />}
        description={<RecipeDescriptionEdit description={recipe.description} setDescription={setDescription} />}
        datum={<RecipeDate date={recipe.createdDate} />}
      />
      <RecipeInformationLayout
        ingredients={
          <RecipeIngredientsEdit
            ingredients={recipe.ingredients}
            ingredientsOrder={recipe.ingredientsOrder}
            editIngredient={editIngredient}
            addIngredient={addIngredient}
            removeIngredient={removeIngredient}
          />
        }
        information={
          <RecipeInformationEdit
            cookTime={recipe.cookTime}
            portions={recipe.portions}
            difficulty={recipe.difficulty}
            setCookTime={setCookTime}
            setPortions={setPortions}
            setDifficulty={setDifficulty}
          />
        }
      />
      <RecipeInstructionsLayout
        instructions={
          <RecipeInstructionsEdit
            instructions={recipe.instructions}
            instructionsOrder={recipe.instructionsOrder}
            editInstruction={editInstruction}
            addInstruction={addInstruction}
            removeInstruction={removeInstruction}
          />
        }
      />
      <RecipeSideNotesLayout
        notes={<RecipeSideNotesEdit text={recipe.sideNote} setSideNote={setSideNote} />}
      />
    </article>
  )
}
