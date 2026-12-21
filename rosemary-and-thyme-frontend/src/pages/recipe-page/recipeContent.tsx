import { createSignal, Show, useContext } from "solid-js"
import { UserContext } from "../shared/user-context/userContext"
import { NotificationContext } from "../shared/notification-context/notificationContext"
import DockProvider, { DockModule } from "../shared/dock-context/dockContext"
import DockNavigation from "../shared/dock-context/dockNavigation"
import { RecipeContext } from "./recipeContext"
import { recipeContentLayout } from "./recipeStyles"
import RecipeTagsLayout, { RecipeTags } from "./recipeTags"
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
import RecipeIngredientsDock from "./recipeIngredientsDock"



/** Renders the recipe viewer with portion scaling and authenticated reaction controls. */
export default function RecipeContent() {

  const { recipe, setLikes, setTimesMade } = useContext(RecipeContext)
  const user = useContext(UserContext)
  const { notify, dismiss } = useContext(NotificationContext)
  const [selectedPortions, setSelectedPortions] = createSignal<number>()
  /** Returns the original portion count, clamped to at least one for scaling. */
  const basePortions = () => Math.max(1, recipe.portions)
  /** Returns the viewer’s selection or the original portion count. */
  const portions = () => selectedPortions() ?? basePortions()

  const [liked, setLiked] = createSignal(() => recipe.likedByViewer)
  const [reactionPending, setReactionPending] = createSignal(false)
  /** Checks whether the signed-in viewer can record a preparation. */
  const canMarkMade = () => Boolean(user()) && !recipe.isDraft
  /** Checks whether the viewer can toggle a like on another user's public recipe. */
  const canLike = () => canMarkMade() && !recipe.isPrivate && user()?.id !== recipe.userId
  let reactionInFlight = false

  /**
   * Sends one reaction at a time and updates its counter after API confirmation.
   *
   * @param {"like" | "made"} target - Counter to update. The like counter toggles the viewer's like.
   * @returns {Promise<void>} Resolves after processing the request or skipping an unavailable action.
   */
  const updateReaction = async (target: "like" | "made"): Promise<void> => {
    if (user() === null) {
      const message = target === "like"
        ? "Sign in to like this recipe."
        : "Sign in to mark this recipe as made."
      notify({ message, severity: "info", miliseconds: 5000 })
      return
    }

    if (reactionInFlight || !(target === "like" ? canLike() : canMarkMade())) return

    reactionInFlight = true
    setReactionPending(true)
    dismiss()
    const reaction = target === "like" && liked() ? "unlike" : target
    try {
      const status = await updateRecipeReaction(recipe.id, reaction)
      if (status === 401) {
        notify({ message: "Sign in again to update this recipe.", severity: "error", miliseconds: 8000 })
      } else if (status !== 200) {
        notify({ message: "Could not update this recipe. Refresh the page before trying again.", severity: "error", miliseconds: 8000 })
      } else if (reaction === "made") {
        setTimesMade(recipe.timesMade + 1)
        notify({ message: "Marked as made.", severity: "info", miliseconds: 3000 })
      } else {
        const isLiked = reaction === "like"
        setLiked(isLiked)
        setLikes(recipe.likes + (isLiked ? 1 : -1))
        notify({
          message: isLiked ? "You liked this recipe." : "You unliked this recipe.",
          severity: "info",
          miliseconds: 3000,
        })
      }
    } catch {
      notify({ message: "Could not confirm the update. Refresh the page before trying again.", severity: "error", miliseconds: 8000 })
    } finally {
      reactionInFlight = false
      setReactionPending(false)
    }
  }

  return (
    <DockProvider>
      <DockNavigation
        afterHome={
          <RecipeIngredientsDock
            ingredients={recipe.ingredients}
            ingredientsOrder={recipe.ingredientsOrder}
            portions={portions()}
            portionScale={portions() / basePortions()}
          />
        }
      />
      <Show when={Boolean(user()) && user()?.id === recipe.userId}>
        <DockModule id="edit-recipe" label="Edit" href={`/recipes/${encodeURIComponent(recipe.id)}/edit`} />
      </Show>
      <article class={recipeContentLayout}>
        <RecipeHeader
          title={<RecipeTitle title={recipe.title} showPrivate={recipe.isPrivate && user()?.id === recipe.userId} />}
          stats={
            <RecipeStats
              likes={recipe.likes}
              timesMade={recipe.timesMade}
              liked={liked()}
              pending={reactionPending()}
              toggleLike={user() === null || canLike() ? () => updateReaction("like") : undefined}
              markMade={(user() === null && !recipe.isDraft) || canMarkMade() ? () => updateReaction("made") : undefined}
            />
          }
          authorName={recipe.userName}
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
        <Show when={recipe.tags?.length && recipe.tags}>
          {(tags) => <RecipeTagsLayout tags={<RecipeTags tags={tags()} />} />}
        </Show>
      </article>
    </DockProvider>
  )

}
