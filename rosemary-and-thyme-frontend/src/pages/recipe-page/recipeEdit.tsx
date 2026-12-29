import { Show, useContext } from "solid-js"
import { RecipeTagPickerFields } from "../shared/recipeTagPicker"
import { RecipeContext } from "./recipeContext"
import { RecipeStats } from "./recipeHeader/recipeStats"
import { RecipeIngredientsEdit } from "./recipeInformation/recipeIngredients"
import RecipeHeaderLayout, {
  RecipeDate,
  RecipeDescriptionEdit,
  RecipeTitleEdit,
} from "./recipeHeader/recipeHeader"
import RecipeInformationLayout, { RecipeInformationEdit } from "./recipeInformation/recipeInformation"
import RecipeImagesLayout, { RecipeImageAddButton, RecipeImagesEdit } from "./recipeImages/recipeImages"
import RecipeInstructionsLayout, { RecipeInstructionsEdit } from "./recipeInstructions/recipeInstructions"
import RecipeSideNotesLayout, { RecipeSideNotesEdit } from "./recipeSideNotes/recipeSideNotes"
import { recipeContentLayout } from "./styles/recipeStyles"
import RecipeTagsLayout from "./recipeTags"

/** Composes the recipe editor from shared layouts and binds its fields to recipe store actions. */
export default function RecipeEdit() {
  const {
    recipe,
    setLanguage,
    setTitle,
    setTagIds,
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
    addHeroImage,
    addInstructionImage,
    removeHeroImage,
    removeInstructionImage,
  } = useContext(RecipeContext)

  return (
    <article class={recipeContentLayout}>
      <div class="space-y-3">
        <RecipeHeaderLayout
          title={<RecipeTitleEdit title={recipe.title} setTitle={setTitle} />}
          stats={<RecipeStats likes={recipe.likes} timesMade={recipe.timesMade} />}
          authorName={recipe.userName}
          description={<RecipeDescriptionEdit description={recipe.description} setDescription={setDescription} />}
          datum={<RecipeDate date={recipe.createdDate} />}
        />
      </div>
      <section>
        <h2 class="sr-only">Recipe photos</h2>
        <Show when={recipe.heroImagesOrder.length > 0}>
          <RecipeImagesLayout
            variant="banner"
            label="Recipe photos"
            images={
              <RecipeImagesEdit
                images={recipe.images}
                imageIds={recipe.heroImagesOrder}
                removeImage={removeHeroImage}
              />
            }
          />
        </Show>
        <RecipeImageAddButton label="Add image to recipe banner" addImage={addHeroImage} />
      </section>
      <RecipeInformationLayout
        ingredients={
          <RecipeIngredientsEdit
            language={recipe.language}
            ingredients={recipe.ingredients}
            ingredientsOrder={recipe.ingredientsOrder}
            editIngredient={editIngredient}
            addIngredient={addIngredient}
            removeIngredient={removeIngredient}
          />
        }
        information={
          <RecipeInformationEdit
            language={recipe.language}
            setLanguage={setLanguage}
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
            images={recipe.images}
            editInstruction={editInstruction}
            addInstruction={addInstruction}
            addInstructionImage={addInstructionImage}
            removeInstructionImage={removeInstructionImage}
            removeInstruction={removeInstruction}
          />
        }
      />
      <RecipeSideNotesLayout
        notes={<RecipeSideNotesEdit text={recipe.sideNote} setSideNote={setSideNote} />}
      />
      <RecipeTagsLayout
        tags={<RecipeTagPickerFields
          selected={recipe.tagIds ?? recipe.tags?.map(tag => tag.id) ?? []}
          onChange={setTagIds}
        />}
      />
    </article>
  )
}
