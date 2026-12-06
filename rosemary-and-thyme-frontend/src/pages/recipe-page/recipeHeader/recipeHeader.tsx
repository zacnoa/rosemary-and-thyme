import type { JSX } from "@solidjs/web";
import { editFieldLayout, recipeBodyText, recipeTitleText } from "../recipeStyles";

export function RecipeTitle(props: { title: string }) {
  return (
    <h1 class={[recipeTitleText, "wrap-break-word"]}>{props.title}</h1>
  )
}

export function RecipeStats(props: { likes: number; timesMade: number }) {
  return (
    <dl class={[recipeBodyText, "flex flex-col gap-1 pl-2 md:pl-4"]}>
      <dt class="sr-only">Likes</dt>
      <dd>{props.likes}</dd>
      <dt class="sr-only">Times made</dt>
      <dd>{props.timesMade}</dd>
    </dl>
  )
}

export function RecipeDescription(props: { description: string }) {
  return <p class={[recipeBodyText, "wrap-break-word"]}>{props.description}</p>
}

export function RecipeTitleEdit(props: { title: string; setTitle: (title: string) => void }) {
  return (
    <label class="block">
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
    <label class="block">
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
        <div class={[columnLayout, rightColumn, bottomBorder]}>{props.stats}</div>
      </div>
      <div class={rowLayout}>
        <div class={[columnLayout, leftColumn]}>{props.description}</div>
        <div class={[columnLayout, rightColumn]}>{props.datum}</div>
      </div>
    </header>
  );
}
