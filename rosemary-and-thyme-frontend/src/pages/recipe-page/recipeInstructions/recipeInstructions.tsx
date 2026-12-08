import type { JSX } from "@solidjs/web"
import { For, Show } from "solid-js"
import RecipeImagesLayout, { RecipeImageAddButton, RecipeImages, RecipeImagesEdit } from "../recipeImages/recipeImages"
import type { RecipeDTO } from "../recipeStore"
import { editFieldLayout, recipeBodyText } from "../recipeStyles"

const listLayout = "list-none space-y-4 px-2 py-3"
const stepHeader = "border-b-2 border-orange text-lg sm:text-xl md:text-2xl"

export default function RecipeInstructionsLayout(props: {
  instructions: JSX.Element
}) {
  return (
    <section>
      <h2 class="sr-only">Instructions</h2>
      {props.instructions}
    </section>
  )
}

export function RecipeInstructions(
  props: Pick<RecipeDTO, "instructions" | "instructionsOrder" | "images">
) {
  const listText = "wrap-break-word"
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
                <Show when={instruction().images.length > 0}>
                  <RecipeImagesLayout
                    variant="step"
                    label={`Photos for step ${index() + 1}`}
                    images={
                      <RecipeImages images={props.images} imageIds={instruction().images} />
                    }
                  />
                </Show>
              </li>
            )}
          </Show>
        )}
      </For>
    </ol>
  )
}

export function RecipeInstructionsEdit(props: Pick<RecipeDTO, "instructions" | "instructionsOrder" | "images"> & {
  editInstruction: (id: string, text: string) => void
  addInstruction: () => void
  addInstructionImage: (id: string, file: File) => void
  removeInstruction: (id: string) => void
}) {
  const buttonLayout = "cursor-pointer px-2 py-1"

  return (
    <>
      <ol role="list" class={[listLayout, recipeBodyText]}>
        <For each={props.instructionsOrder}>
          {(id, index) => (
            <Show when={props.instructions[id]}>
              {instruction => (
                <li>
                  <header class={stepHeader}>{index() + 1}.</header>
                  <div class="mt-2 flex items-start gap-x-2">
                    <label class="min-w-0 flex-1">
                      <span class="sr-only">Step {index() + 1} instructions</span>
                      <textarea
                        class={editFieldLayout}
                        rows={1}
                        value={instruction().text}
                        onChange={event => props.editInstruction(id, event.currentTarget.value)}
                      />
                    </label>
                    <button
                      type="button"
                      class={[buttonLayout, "shrink-0"]}
                      aria-label={`Remove step ${index() + 1}`}
                      onClick={() => props.removeInstruction(id)}
                    >
                      ×
                    </button>
                  </div>
                  <Show when={instruction().images.length > 0}>
                    <RecipeImagesLayout
                      variant="step"
                      label={`Photos for step ${index() + 1}`}
                      images={
                        <RecipeImagesEdit images={props.images} imageIds={instruction().images} />
                      }
                    />
                  </Show>
                  <RecipeImageAddButton
                    label={`Add image to step ${index() + 1}`}
                    addImage={file => props.addInstructionImage(id, file)}
                  />
                </li>
              )}
            </Show>
          )}
        </For>
      </ol>
      <div class={["px-2 pb-3", recipeBodyText]}>
        <button type="button" class={buttonLayout} onClick={() => props.addInstruction()}>
          Add instruction
        </button>
      </div>
    </>
  )
}
