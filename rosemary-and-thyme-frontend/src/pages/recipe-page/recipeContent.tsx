import { createSignal, Show, useContext } from "solid-js"
import { UserContext } from "../shared/user-context/userContext"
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
import { updateRecipeReaction } from "./updateRecipeReaction"



export default function RecipeContent() {

  const { recipe, setLikes, setTimesMade } = useContext(RecipeContext)
  const user = useContext(UserContext)
  const [selectedPortions, setSelectedPortions] = createSignal<number>()
  const basePortions = () => Math.max(1, recipe.portions)
  const portions = () => selectedPortions() ?? basePortions()

  const [liked, setLiked] = createSignal(() => recipe.likedByViewer)
  const [reactionPending, setReactionPending] = createSignal(false)
  const [reactionMessage, setReactionMessage] = createSignal("")
  const canMarkMade = () => Boolean(user()) && !recipe.isDraft
  const canLike = () => canMarkMade() && !recipe.isPrivate && user()?.id !== recipe.userId
  let reactionInFlight = false

  const updateReaction = async (target: "like" | "made") => {
    if (reactionInFlight || !(target === "like" ? canLike() : canMarkMade())) return

    reactionInFlight = true
    setReactionPending(true)
    setReactionMessage("")
    const reaction = target === "like" && liked() ? "unlike" : target
    try {
      const status = await updateRecipeReaction(recipe.id, reaction)
      if (status === 401) {
        setReactionMessage("Sign in again to update this recipe.")
      } else if (status !== 200) {
        setReactionMessage("Could not update this recipe. Refresh the page before trying again.")
      } else if (reaction === "made") {
        setTimesMade(recipe.timesMade + 1)
        setReactionMessage("Marked as made.")
      } else {
        setLiked(reaction === "like")
        setLikes(recipe.likes + (reaction === "like" ? 1 : -1))
      }
    } catch {
      setReactionMessage("Could not confirm the update. Refresh the page before trying again.")
    } finally {
      reactionInFlight = false
      setReactionPending(false)
    }
  }

  return (
    <article class={recipeContentLayout}>
      <RecipeHeader
        title={<RecipeTitle title={recipe.title} />}
        stats={
          <RecipeStats
            likes={recipe.likes}
            timesMade={recipe.timesMade}
            liked={liked()}
            pending={reactionPending()}
            toggleLike={canLike() ? () => updateReaction("like") : undefined}
            markMade={canMarkMade() ? () => updateReaction("made") : undefined}
          />
        }
        description={<RecipeDescription description={recipe.description} />}
        datum={<RecipeDate date={recipe.createdDate} />}
      />
      <div role="status" class="empty:sr-only">{reactionMessage()}</div>
      <Show when={recipe.heroImagesOrder.length > 0}>
        <section>
          <h2 class="sr-only">Recipe photos</h2>
          <RecipeImagesLayout
            variant="banner"
            label="Recipe photos"
            images={
              <RecipeImages banner images={recipe.images} imageIds={recipe.heroImagesOrder} />
            }
          />
        </section>
      </Show>
      <RecipeInformationLayout
        ingredientsHeading={
          <div class="flex flex-wrap items-center gap-x-3 sm:gap-y-2">
            <h3 class="sm:flex sm:w-full sm:items-center sm:gap-3 sm:after:-mr-2 sm:after:h-0.5 sm:after:flex-1 sm:after:bg-orange">
              Ingredients
            </h3>
            <div class="ml-auto">
              <RecipePortionSelector portions={portions()} setPortions={setSelectedPortions} />
            </div>
          </div>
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
