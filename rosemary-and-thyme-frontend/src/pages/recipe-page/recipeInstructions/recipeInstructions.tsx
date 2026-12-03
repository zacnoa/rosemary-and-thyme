import type { JSX } from "@solidjs/web"
import { For, Show } from "solid-js"
import type { RecipeDTO } from "../recipeStore"
import { recipeBodyText } from "../recipeStyles"

export default function RecipeInstructionsLayout(props: {
  instructions: JSX.Element
}) {
  return (
    <section>
      {props.instructions}
    </section>
  )
}

export function RecipeInstructions(
  props: Pick<RecipeDTO, "instructions" | "instructionsOrder">
) {
  const listLayout = "list-none space-y-4 pb-3 pl-2 pr-2 pt-3"
  const listText = "wrap-break-word"
  const stepHeader = "border-b-2 border-orange text-lg sm:text-xl md:text-2xl"
  const stepText = "mt-2"

  return (
    <ol role="list" class={[listLayout, listText, recipeBodyText]}>
      <For each={props.instructionsOrder}>
        {(id, index) => (
          <Show when={props.instructions[id]}>
            {instruction => (
              <li>
                <header class={stepHeader}>{index() + 1}.</header>
                <p class={stepText}>{instruction().text}</p>
              </li>
            )}
          </Show>
        )}
      </For>
    </ol>
  )
}
