import type { JSX } from "@solidjs/web"
import { For, Show } from "solid-js"
import type { IngredientDTO } from "../recipeStore"
import { editFieldLayout, editInputLayout, recipeAddItemButtonLayout, recipeBodyText, recipeSquareButtonLayout, removeButtonLayout, sectionTitleText } from "../recipeStyles"

const listLayout = "space-y-4 px-2 py-3"
const listText = "wrap-break-word"
const editRowLayout = "flex items-start gap-x-2"
const scaledAmountFormat = new Intl.NumberFormat("en", {
  maximumSignificantDigits: 12,
  useGrouping: false,
})

export default function RecipeInformationLayout(props: {
  ingredientsHeading?: JSX.Element
  ingredients: JSX.Element
  information: JSX.Element
}) {
  const sectionLayout = "flex flex-col gap-y-4 sm:flex-row"
  const columnLayout = "min-w-0 sm:basis-1/2"
  const titleLayout = "px-2 pb-2 wrap-break-word border-b-3 border-orange md:border-b-4"

  return (
    <section class={sectionLayout}>
      <h2 class="sr-only">Recipe Information</h2>
      <div class={[columnLayout, "border-orange sm:border-r-2"]}>
        <div class={[titleLayout, sectionTitleText]}>
          {props.ingredientsHeading ?? <h3>What you need</h3>}
        </div>
        {props.ingredients}
      </div>
      <div class={[columnLayout, "border-orange sm:border-l-2"]}>
        <h3 class={[titleLayout, sectionTitleText]}>What awaits you</h3>
        {props.information}
      </div>
    </section>
  )
}

export function RecipePortionSelector(props: {
  portions: number
  setPortions: (portions: number) => void
}) {
  const buttonLayout = `${recipeSquareButtonLayout} enabled:hover:bg-foreground/10 disabled:cursor-default disabled:opacity-50`

  return (
    <div role="group" aria-label="Portions" class={["flex items-center gap-x-2", recipeBodyText]}>
      <button
        type="button"
        class={buttonLayout}
        aria-label="Decrease portions"
        disabled={props.portions <= 1}
        onClick={() => props.setPortions(props.portions - 1)}
      >
        −
      </button>
      <output aria-label="Selected portions">{props.portions}</output>
      <span aria-hidden="true">portions</span>
      <button
        type="button"
        class={buttonLayout}
        aria-label="Increase portions"
        onClick={() => props.setPortions(props.portions + 1)}
      >
        +
      </button>
    </div>
  )
}

export function RecipeIngredients(
  props: {
    ingredients: Record<string, IngredientDTO>
    ingredientsOrder: string[]
    portionScale: number
  }
) {
  return (
    <ul role="list" aria-label="Ingredients" class={[listLayout, listText, recipeBodyText]}>
      <For each={props.ingredientsOrder}>
        {id => (
          <Show when={props.ingredients[id]}>
            {ingredient => (
              <li>
                {props.portionScale === 1
                  ? ingredient().amount
                  : scaledAmountFormat.format(ingredient().amount * props.portionScale)}{" "}
                {ingredient().name}
              </li>
            )}
          </Show>
        )}
      </For>
    </ul>
  )
}

export function RecipeInformation(
  props: { difficulty: number, cookTime: string }
) {
  const rowLayout = "flex flex-wrap gap-x-2"

  return (
    <dl class={[listLayout, listText, recipeBodyText]}>
      <div class={rowLayout}>
        <dt>Preparation</dt>
        <dd>{props.cookTime}</dd>
      </div>
      <div class={rowLayout}>
        <dt>Difficulty</dt>
        <dd>{props.difficulty}/5</dd>
      </div>
    </dl>
  )
}

export function RecipeIngredientsEdit(props: {
  ingredients: Record<string, IngredientDTO>
  ingredientsOrder: string[]
  editIngredient: (id: string, changes: Partial<Pick<IngredientDTO, "name" | "amount">>) => void
  addIngredient: () => void
  removeIngredient: (ingredientId: string) => void
}) {

  return (
    <>
      <ul role="list" aria-label="Ingredients" class={[listLayout, recipeBodyText]}>
        <For each={props.ingredientsOrder}>
          {(id, index) => (
            <Show when={props.ingredients[id]}>
              {ingredient => (
                <li class={editRowLayout}>
                  <label class="min-w-0 flex-1">
                    <span class="sr-only">Ingredient {index() + 1} name</span>
                    <textarea
                      class={editFieldLayout}
                      rows={1}
                      value={ingredient().name}
                      onChange={event => props.editIngredient(id, {
                        name: event.currentTarget.value,
                      })}
                    />
                  </label>
                  <label class="w-1/3 min-w-0">
                    <span class="sr-only">Ingredient {index() + 1} amount</span>
                    <input
                      class={editInputLayout}
                      type="text"
                      inputmode="decimal"
                      value={ingredient().amount}
                      onChange={event => {
                        const input = event.currentTarget
                        const value = input.value.trim().replace(",", ".")
                        const amount = Number(value)
                        if (value !== "" && Number.isFinite(amount)) {
                          props.editIngredient(id, { amount })
                        } else {
                          input.value = String(ingredient().amount)
                        }
                      }}
                    />
                  </label>
                  <button
                    type="button"
                    class={removeButtonLayout}
                    aria-label={`Remove ingredient ${index() + 1}`}
                    onClick={() => props.removeIngredient(id)}
                  >
                    ×
                  </button>
                </li>
              )}
            </Show>
          )}
        </For>
      </ul>
      <div class={["px-2 pb-3", recipeBodyText]}>
        <button type="button" class={recipeAddItemButtonLayout} onClick={() => props.addIngredient()}>
          <svg aria-hidden="true" class="size-5 shrink-0" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.5" stroke-linecap="round">
            <path d="M12 5v14M5 12h14" />
          </svg>
          Add ingredient
        </button>
      </div>
    </>
  )
}

export function RecipeInformationEdit(props: {
  cookTime: string
  portions: number
  difficulty: number
  setCookTime: (cookTime: string) => void
  setPortions: (portions: number) => void
  setDifficulty: (difficulty: number) => void
}) {
  return (
    <div class={[listLayout, listText, recipeBodyText]}>
      <label class={editRowLayout}>
        <span class="min-w-0 basis-1/2 py-1">Preparation</span>
        <input
          class={[editInputLayout, "flex-1"]}
          type="text"
          value={props.cookTime}
          onChange={event => props.setCookTime(event.currentTarget.value)}
        />
      </label>
      <label class={editRowLayout}>
        <span class="min-w-0 basis-1/2 py-1">Portions</span>
        <input
          class={[editInputLayout, "flex-1"]}
          type="text"
          inputmode="numeric"
          value={props.portions}
          onChange={event => {
            const input = event.currentTarget
            const value = input.value.trim()
            const portions = Number(value)
            if (/^[+-]?\d+$/.test(value) && Number.isInteger(portions)) {
              props.setPortions(portions)
            } else {
              input.value = String(props.portions)
            }
          }}
        />
      </label>
      <label class={editRowLayout}>
        <span class="min-w-0 basis-1/2 py-1">Difficulty</span>
        <select
          class={[editInputLayout, "flex-1 [&>option]:bg-background"]}
          onChange={event => props.setDifficulty(Number(event.currentTarget.value))}
        >
          <For each={[1, 2, 3, 4, 5]}>
            {difficulty => (
              <option value={difficulty} selected={props.difficulty === difficulty}>{difficulty}</option>
            )}
          </For>
        </select>
      </label>
    </div>
  )
}
