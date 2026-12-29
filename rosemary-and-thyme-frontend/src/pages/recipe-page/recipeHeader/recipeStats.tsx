import Button from "../../shared/button"
import type { JSX } from "@solidjs/web"
import { Show } from "solid-js"
import CookingPotIcon from "../../../icons/CookingPotIcon"
import HeartIcon from "../../../icons/HeartIcon"
import { recipeBodyText } from "../styles/recipeStyles"

/**
 * Renders one counter as a button when an action is available, or as a read-only value.
 *
 * @param {object} props - Component props.
 * @param {string} props.label - Accessible label for the statistic.
 * @param {string} props.actionLabel - Accessible label for the button action.
 * @param {JSX.Element} props.icon - Icon shown beside the count.
 * @param {number} props.count - Current total.
 * @param {boolean} [props.pending] - Disables the button while a request is pending.
 * @param {boolean} [props.pressed] - Pressed state for a toggle action.
 * @param {() => void} [props.onClick] - Runs the action when available.
 */
function RecipeStat(props: {
  label: string
  actionLabel: string
  icon: JSX.Element
  count: number
  pending?: boolean
  pressed?: boolean
  onClick?: () => void
}) {
  const statLayout = "min-h-8! w-full gap-1! border-transparent px-1! py-0!"
  const statButtonDecoration = "bg-transparent enabled:hover:text-foreground2 enabled:active:opacity-70 motion-safe:transition-[scale,opacity] motion-safe:enabled:active:scale-95"

  return (
    <>
      <dt class="sr-only">{props.label}</dt>
      <dd>
        <Show when={props.onClick} fallback={
          <span class={[statLayout, "flex items-center border"]}>
            {props.icon}
            <span class="min-w-0 break-all">{props.count}</span>
          </span>
        }>
          <Button
            decoration={statButtonDecoration}
            class={`${statLayout} disabled:cursor-wait disabled:opacity-60`}
            aria-label={`${props.actionLabel} (${props.count})`}
            aria-pressed={props.pressed === undefined ? undefined : props.pressed ? "true" : "false"}
            disabled={props.pending}
            onClick={() => props.onClick?.()}
          >
            {props.icon}
            <span class="min-w-0 break-all">{props.count}</span>
          </Button>
        </Show>
      </dd>
    </>
  )
}

/**
 * Displays likes and times made. Optional callbacks enable the corresponding viewer actions.
 *
 * @param {object} props - Component props.
 * @param {number} props.likes - Total likes.
 * @param {number} props.timesMade - Total recorded preparations.
 * @param {boolean} [props.liked] - Whether the current viewer liked the recipe.
 * @param {boolean} [props.pending] - Disables reaction buttons during a request.
 * @param {() => void} [props.toggleLike] - Adds or removes the viewer’s like.
 * @param {() => void} [props.markMade] - Records a preparation.
 */
export function RecipeStats(props: {
  likes: number
  timesMade: number
  liked?: boolean
  pending?: boolean
  toggleLike?: () => void
  markMade?: () => void
}) {
  return (
    <dl class={[recipeBodyText, "flex min-w-0 flex-col gap-1"]}>
      <RecipeStat
        label="Likes"
        actionLabel="Like recipe"
        icon={<HeartIcon filled={props.liked} />}
        count={props.likes}
        pending={props.pending}
        pressed={props.liked}
        onClick={props.toggleLike}
      />
      <RecipeStat
        label="Times made"
        actionLabel="Mark as made"
        icon={<CookingPotIcon />}
        count={props.timesMade}
        pending={props.pending}
        onClick={props.markMade}
      />
    </dl>
  )
}
