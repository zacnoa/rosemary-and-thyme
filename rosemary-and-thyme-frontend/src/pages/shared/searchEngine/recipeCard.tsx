import { Show } from "solid-js"
import type { RecipeFeedItem } from "./searchRecipes"

const cardLayout = "h-full overflow-hidden rounded-xl border border-foreground/25"
const cardLinkLayout = "block focus-visible:outline-2 focus-visible:-outline-offset-2"
const cardImageLayout = "aspect-video w-full object-cover"
const cardTitleText = "px-4 pt-4 text-xl font-semibold break-words underline underline-offset-4"
const cardBodyLayout = "space-y-2 px-4 pt-2 pb-4 break-words"
const cardDescriptionText = "line-clamp-3"

/**
 * Displays a recipe summary with a link to the full recipe.
 * @param {RecipeFeedItem} props.recipe - Recipe summary from the search endpoint.
 */
export default function RecipeCard(props: { recipe: RecipeFeedItem }) {
  return (
    <article class={cardLayout}>
      <a href={`/recipes/${encodeURIComponent(props.recipe.recipeId)}`} class={cardLinkLayout}>
        <Show when={props.recipe.imageUrl}>
          <img src={props.recipe.imageUrl ?? undefined} alt="" loading="lazy" class={cardImageLayout} />
        </Show>
        <h2 class={cardTitleText}>{props.recipe.title}</h2>
      </a>
      <div class={cardBodyLayout}>
        <p>By {props.recipe.username}</p>
        <p class={cardDescriptionText}>{props.recipe.description}</p>
        <p>Cook time: {props.recipe.cookTime} · Likes: {props.recipe.likes}</p>
      </div>
    </article>
  )
}
