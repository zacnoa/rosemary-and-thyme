import { createUniqueId, Show, useContext } from "solid-js"
import HeartIcon from "../../../icons/HeartIcon"
import { UserContext } from "../user-context/userContext"
import styles from "./recipeCard.module.css"
import type { RecipeFeedItem } from "./searchRecipes"

const cardLayout = "h-full rounded-xl has-[:focus-visible]:outline-2 has-[:focus-visible]:outline-offset-3 has-[:focus-visible]:outline-foreground2"
const cardSurface = "bg-[color-mix(in_oklab,var(--color-background)_94%,var(--color-foreground))] [[data-theme=light]_&]:bg-[color-mix(in_oklab,var(--color-background)_80%,white)]"
const cardLinkLayout = [
  "group relative flex h-full min-w-0 flex-col overflow-hidden rounded-xl border border-foreground/45",
  "transition-colors hover:border-foreground/75 focus-visible:border-foreground/75 focus-visible:outline-none",
]
const cardTitleText = "text-xl leading-tight font-semibold tracking-tight text-balance text-foreground2 [overflow-wrap:anywhere] group-hover:underline group-focus-visible:underline underline-offset-4"

/** Displays a recipe summary with a link to the full recipe. */
export default function RecipeCard(props: { recipe: RecipeFeedItem }) {
  const titleId = createUniqueId()
  const user = useContext(UserContext)
  const isOwner = () => user()?.id === props.recipe.userId

  return (
    <article class={cardLayout}>
      <a
        href={`/recipes/${encodeURIComponent(props.recipe.recipeId)}`}
        aria-labelledby={titleId}
        class={[cardLinkLayout, cardSurface, styles.cutCorner]}
      >
        <span aria-hidden="true" class={[styles.foldedCorner, isOwner() && styles.ownedCorner]} />
        <Show when={props.recipe.imageUrl}>
          {imageUrl => (
            <img
              src={imageUrl()}
              alt=""
              loading="lazy"
              class="aspect-video w-full rounded-t-[calc(var(--radius-xl)-1px)] bg-foreground/5 object-cover"
            />
          )}
        </Show>
        <div class="flex flex-1 flex-col gap-3 px-4 pt-4 sm:px-5 sm:pt-5">
          <div class="space-y-1">
            <h2 id={titleId} class={cardTitleText}>{props.recipe.title}</h2>
            <p class="text-sm text-foreground3 [overflow-wrap:anywhere]">By {props.recipe.username}</p>
          </div>
          <Show when={props.recipe.description.trim()}>
            <p class="line-clamp-3 leading-relaxed [overflow-wrap:anywhere]">{props.recipe.description}</p>
          </Show>
          <div class="mt-auto flex flex-wrap items-baseline justify-between gap-x-4 gap-y-1 border-t border-foreground/20 py-3 text-sm text-foreground3">
            <Show when={props.recipe.cookTime.trim()}>
              <p class="min-w-0 [overflow-wrap:anywhere]">
                <span class="sr-only">Cook time: </span>
                {props.recipe.cookTime}
              </p>
            </Show>
            <p class="ml-auto inline-flex items-center gap-1.5 tabular-nums">
              <HeartIcon filled={props.recipe.likedByViewer} />
              <span class="sr-only">Likes: </span>
              {props.recipe.likes}
              <Show when={props.recipe.likedByViewer}>
                <span class="sr-only">. Liked by you.</span>
              </Show>
            </p>
          </div>
        </div>
      </a>
    </article>
  )
}
