import type { JSX } from "@solidjs/web"
import { For, Show } from "solid-js"
import type { IngredientDTO } from "../recipeStore"
import { recipeBodyText, sectionTitleText } from "../recipeStyles"

const listLayout = "space-y-4 px-2 py-3"
const listText = "wrap-break-word"

export default function RecipeInformationLayout(props: {
  ingredients: JSX.Element
  information: JSX.Element
}) {
  const articleLayout = "flex flex-col"
  const rowLayout = "flex flex-row"
  const columnLayout = "min-w-0 basis-1/2"
  const borderColor = "border-orange"
  const topRowBorder = "border-b-3 md:border-b-4"
  const leftColumnBorder = "border-r md:border-r-2"
  const rightColumnBorder = "border-l md:border-l-2"
  const titles = "px-2 wrap-break-word mb-2"

  return (
    <section class={articleLayout}>
      <div class={rowLayout}>
        <div class={[columnLayout, borderColor, topRowBorder, leftColumnBorder]}><h2 class={[titles, sectionTitleText]}>What you need</h2></div>
        <div class={[columnLayout, borderColor, topRowBorder, rightColumnBorder]}><h2 class={[titles, sectionTitleText, "text-left"]}>What awaits you</h2></div>
      </div>

      <div class={rowLayout}>
        <div class={[columnLayout, borderColor, leftColumnBorder]}>
          {props.ingredients}
        </div>
        <div class={[columnLayout, borderColor, rightColumnBorder]}>
          {props.information}
        </div>
      </div>
    </section>
  )
}

export function RecipeIngredients(
  props: { ingredients: Record<string, IngredientDTO>, ingredientsOrder: string[] }
) {
  return (
    <ul role="list" aria-label="Ingredients" class={[listLayout, listText, recipeBodyText]}>
      <For each={props.ingredientsOrder}>
        {id => (
          <Show when={props.ingredients[id]}>
            {ingredient => (
              <li>{ingredient().amount} {ingredient().name}</li>
            )}
          </Show>
        )}
      </For>
    </ul>
  )
}

export function RecipeInformation(
  props: { portions: number, difficulty: number, cookTime: string }
) {
  const rowLayout = "flex flex-wrap gap-x-2"

  return (
    <dl class={[listLayout, listText, recipeBodyText]}>
      <div class={rowLayout}>
        <dt>Preparation</dt>
        <dd>{props.cookTime}</dd>
      </div>
      <div class={rowLayout}>
        <dt>Portions</dt>
        <dd>{props.portions}</dd>
      </div>
      <div class={rowLayout}>
        <dt>Difficulty</dt>
        <dd>{props.difficulty}/5</dd>
      </div>
    </dl>
  )
}
