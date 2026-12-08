import type { JSX } from "@solidjs/web";
import { Show } from "solid-js";
import CookingPotIcon from "../../../icons/CookingPotIcon";
import HeartIcon from "../../../icons/HeartIcon";
import { editFieldLayout, recipeBodyText, recipeTitleText } from "../recipeStyles";

const headerEditFieldWrapper = "block p-2"

export function RecipeTitle(props: { title: string }) {
  return (
    <h1 class={[recipeTitleText, "wrap-break-word"]}>{props.title}</h1>
  )
}

function RecipeStat(props: {
  label: string
  actionLabel: string
  icon: JSX.Element
  count: number
  pending?: boolean
  pressed?: boolean
  onClick?: () => void
}) {
  const statLayout = "flex items-center gap-1"
  const buttonLayout = "min-h-8 max-w-full cursor-pointer rounded-md text-shadow-none hover:bg-foreground/10 aria-pressed:bg-orange/15 focus-visible:outline-2 focus-visible:outline-foreground disabled:cursor-wait disabled:opacity-60"

  return (
    <>
      <dt class="sr-only">{props.label}</dt>
      <dd>
        <Show when={props.onClick} fallback={
          <span class={statLayout}>
            {props.icon}
            <span class="min-w-0 break-all">{props.count}</span>
          </span>
        }>
          <button
            type="button"
            class={[statLayout, buttonLayout]}
            aria-label={`${props.actionLabel} (${props.count})`}
            aria-pressed={props.pressed === undefined ? undefined : props.pressed ? "true" : "false"}
            disabled={props.pending}
            onClick={() => props.onClick?.()}
          >
            {props.icon}
            <span class="min-w-0 break-all">{props.count}</span>
          </button>
        </Show>
      </dd>
    </>
  )
}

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

export function RecipeDescription(props: { description: string }) {
  return <p class={[recipeBodyText, "wrap-break-word"]}>{props.description}</p>
}

export function RecipeTitleEdit(props: { title: string; setTitle: (title: string) => void }) {
  return (
    <label class={headerEditFieldWrapper}>
      <span class="sr-only">Recipe title</span>
      <textarea
        class={[editFieldLayout, recipeTitleText]}
        rows={1}
        value={props.title}
        onChange={(event) => props.setTitle(event.currentTarget.value)}
      />
    </label>
  )
}

export function RecipeDescriptionEdit(props: {
  description: string;
  setDescription: (description: string) => void;
}) {
  return (
    <label class={headerEditFieldWrapper}>
      <span class="sr-only">Recipe description</span>
      <textarea
        class={[editFieldLayout, recipeBodyText]}
        rows={3}
        value={props.description}
        onChange={(event) => props.setDescription(event.currentTarget.value)}
      />
    </label>
  )
}

export function RecipeDate(props: { date: Date }) {
  return (
    <div class={[recipeBodyText, "text-center"]}>
      <p>{props.date.getUTCDate()}.</p>
      <p>{props.date.getUTCMonth() + 1}.</p>
      <p>{props.date.getUTCFullYear()}.</p>
    </div>
  )
}

export default function RecipeHeaderLayout(props: {
  title: JSX.Element;
  stats: JSX.Element;
  description: JSX.Element;
  datum: JSX.Element;
}) {
  const rowLayout = "flex flex-row";
  const columnLayout = "min-w-0";
  const leftColumn = "basis-[80%] md:basis-[90%] border-r-3 md:border-r-4 border-orange";
  const rightColumn = "basis-[20%] md:basis-[10%]";
  const bottomBorder = "border-b-3 md:border-b-4 border-orange";

  return (
    <header>
      <div class={rowLayout}>
        <div class={[columnLayout, leftColumn, bottomBorder]}>{props.title}</div>
        <div class={[columnLayout, rightColumn, bottomBorder, "grid place-items-center px-1"]}>{props.stats}</div>
      </div>
      <div class={rowLayout}>
        <div class={[columnLayout, leftColumn]}>{props.description}</div>
        <div class={[columnLayout, rightColumn]}>{props.datum}</div>
      </div>
    </header>
  );
}
