import type { JSX } from "@solidjs/web"
import { Show } from "solid-js"
import { editFieldLayout, recipeBodyText, recipeTitleText } from "../styles/recipeStyles"

const headerEditFieldWrapper = "block p-2"

/**
 * Renders the recipe title as the viewer’s primary heading.
 *
 * @param {object} props - Component props.
 * @param {string} props.title - Title shown in the viewer.
 * @param {boolean} [props.showPrivate] - Shows the private label to the owner.
 */
export function RecipeTitle(props: { title: string; showPrivate?: boolean }) {
  const privateLabelLayout = "w-fit rounded-md border border-foreground/50 px-2 py-1 text-sm"

  return (
    <div class="mt-auto space-y-2 pb-1">
      <h1 class={[recipeTitleText, "wrap-break-word"]}>{props.title}</h1>
      <Show when={props.showPrivate}>
        <p class={privateLabelLayout}>Private</p>
      </Show>
    </div>
  )
}

/**
 * Renders the recipe description in the viewer.
 *
 * @param {object} props - Component props.
 * @param {string} props.description - Recipe description to display.
 */
export function RecipeDescription(props: { description: string }) {
  return <p class={[recipeBodyText, "wrap-break-word"]}>{props.description}</p>
}

/**
 * Edits the recipe title in an auto-sizing textarea and commits changes through the supplied callback.
 *
 * @param {object} props - Component props.
 * @param {string} props.title - Current title.
 * @param {(title: string) => void} props.setTitle - Receives the edited title when the field changes.
 */
export function RecipeTitleEdit(props: { title: string; setTitle: (title: string) => void }) {
  return (
    <label class={headerEditFieldWrapper}>
      <span class="sr-only">Recipe title</span>
      <textarea
        class={[editFieldLayout, recipeTitleText]}
        rows={1}
        value={props.title}
        onInput={(event) => props.setTitle(event.currentTarget.value)}
      />
    </label>
  )
}

/**
 * Edits the recipe description in an auto-sizing textarea and commits changes through the supplied callback.
 *
 * @param {object} props - Component props.
 * @param {string} props.description - Current recipe description.
 * @param {(description: string) => void} props.setDescription - Receives the edited description when the field changes.
 */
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
        onInput={(event) => props.setDescription(event.currentTarget.value)}
      />
    </label>
  )
}

/**
 * Renders the recipe creation date using UTC calendar values.
 *
 * @param {object} props - Component props.
 * @param {Date} props.date - Recipe creation timestamp.
 */
export function RecipeDate(props: { date: Date }) {
  return (
    <div class={[recipeBodyText, "text-center"]}>
      <p>{props.date.getUTCDate()}.</p>
      <p>{props.date.getUTCMonth() + 1}.</p>
      <p>{props.date.getUTCFullYear()}.</p>
    </div>
  )
}

/**
 * Arranges title and statistics above the description and creation date in shared header slots.
 *
 * @param {object} props - Component props.
 * @param {JSX.Element} props.title - Title or title field in the upper-left slot.
 * @param {JSX.Element} props.stats - Recipe statistics in the upper-right slot.
 * @param {string} props.authorName - Recipe owner's username shown above the description.
 * @param {JSX.Element} props.description - Description or description field in the lower-left slot.
 * @param {JSX.Element} props.datum - Creation date in the lower-right slot.
 */
export default function RecipeHeaderLayout(props: {
  title: JSX.Element;
  stats: JSX.Element;
  authorName: string;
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
        <div class={[columnLayout, leftColumn, bottomBorder, "flex flex-col"]}>{props.title}</div>
        <div class={[columnLayout, rightColumn, bottomBorder, "grid place-items-center px-1"]}>{props.stats}</div>
      </div>
      <div class={rowLayout}>
        <div class={[columnLayout, leftColumn]}>
          <p class="pt-1.5 pb-1 text-sm text-foreground3 wrap-anywhere sm:text-base">by {props.authorName}</p>
          {props.description}
        </div>
        <div class={[columnLayout, rightColumn]}>{props.datum}</div>
      </div>
    </header>
  );
}
