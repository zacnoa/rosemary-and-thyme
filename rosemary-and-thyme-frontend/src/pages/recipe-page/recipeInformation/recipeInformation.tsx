import IngredientAutocomplete from "../../shared/ingredientAutocomplete"
import LanguagePicker from "../../shared/languagePicker"
import { accentButtonDecoration } from "../../shared/styles/buttonStyles"
import Button from "../../shared/button"
import PlusIcon from "../../../icons/PlusIcon"
import type { JSX } from "@solidjs/web"
import { For, Show } from "solid-js"
import { maxIngredientUnitLength } from "../recipeSaveContent"
import type { IngredientDTO } from "../recipeStore"
import { addItemButtonDecoration, editInputLayout, recipeBodyText, deleteButtonDecoration, sectionTitleText } from "../styles/recipeStyles"

const listLayout = "space-y-4 px-2 py-3"
const listText = "wrap-break-word"
const editRowLayout = "flex items-start gap-x-2"
const scaledAmountFormat = new Intl.NumberFormat("en", {
  maximumSignificantDigits: 12,
  useGrouping: false,
})

/**
 * Arranges the ingredients and recipe details with an optional custom ingredients heading.
 *
 * @param {object} props - Component props.
 * @param {JSX.Element} [props.ingredientsHeading] - Replaces the default ingredients heading.
 * @param {JSX.Element} props.ingredients - Ingredient list or editor.
 * @param {JSX.Element} props.information - Preparation details or their editor.
 */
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

/**
 * Lets the viewer adjust the serving count, with a minimum of one portion.
 *
 * @param {object} props - Component props.
 * @param {number} props.portions - Currently selected number of portions.
 * @param {(portions: number) => void} props.setPortions - Receives the next portion count.
 */
export function RecipePortionSelector(props: {
  portions: number
  setPortions: (portions: number) => void
}) {
  const portionButtonStateLayout = "disabled:cursor-default disabled:opacity-50"

  return (
    <div role="group" aria-label="Portions" class={["flex items-center gap-x-2", recipeBodyText]}>
      <Button
        square
        decoration={accentButtonDecoration}
        class={portionButtonStateLayout}
        aria-label="Decrease portions"
        disabled={props.portions <= 1}
        onClick={() => props.setPortions(props.portions - 1)}
      >
        −
      </Button>
      <output aria-label="Selected portions">{props.portions}</output>
      <span aria-hidden="true">portions</span>
      <Button
        square
        decoration={accentButtonDecoration}
        class={portionButtonStateLayout}
        aria-label="Increase portions"
        onClick={() => props.setPortions(props.portions + 1)}
      >
        +
      </Button>
    </div>
  )
}

/**
 * Renders ingredients in recipe order and scales quantities for the selected portion count.
 *
 * @param {object} props - Component props.
 * @param {Record<string, IngredientDTO>} props.ingredients - Ingredient records keyed by ID.
 * @param {string[]} props.ingredientsOrder - Ingredient IDs in display order.
 * @param {number} props.portionScale - Selected portions divided by the original portions.
 */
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
                {ingredient().unit ? `${ingredient().unit} ` : ""}{ingredient().name}
              </li>
            )}
          </Show>
        )}
      </For>
    </ul>
  )
}

/**
 * Displays the recipe’s preparation time and difficulty.
 *
 * @param {object} props - Component props.
 * @param {number} props.difficulty - Difficulty rating out of five.
 * @param {string} props.cookTime - Display text for the preparation time.
 */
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

/**
 * Edits the ordered ingredient list, including names, quantities, units, and add or remove actions.
 *
 * @param {object} props - Component props.
 * @param {Record<string, IngredientDTO>} props.ingredients - Ingredient records keyed by ID.
 * @param {string[]} props.ingredientsOrder - Ingredient IDs in edit order.
 * @param {(id: string, changes: Partial<Pick<IngredientDTO, "name" | "amount" | "unit">>) => void} props.editIngredient - Updates the supplied fields for the ingredient ID.
 * @param {() => void} props.addIngredient - Appends an ingredient.
 * @param {(ingredientId: string) => void} props.removeIngredient - Removes an ingredient by ID.
 */
export function RecipeIngredientsEdit(props: {
  language: string
  ingredients: Record<string, IngredientDTO>
  ingredientsOrder: string[]
  editIngredient: (id: string, changes: Partial<Pick<IngredientDTO, "name" | "amount" | "unit">>) => void
  addIngredient: () => void
  removeIngredient: (ingredientId: string) => void
}) {
  const ingredientRowLayout = "grid grid-cols-[minmax(0,1fr)_auto] items-start gap-x-2"
  const ingredientFieldsLayout = "grid min-w-0 grid-cols-2 gap-2"
  const measurementLabelLayout = "min-w-0 text-sm"

  return (
    <>
      <ul role="list" aria-label="Ingredients" class={[listLayout, recipeBodyText]}>
        <For each={props.ingredientsOrder}>
          {(id, index) => (
            <Show when={props.ingredients[id]}>
              {ingredient => (
                <li class={ingredientRowLayout}>
                  <div class={ingredientFieldsLayout}>
                    <div class="col-span-2 min-w-0">
                      <IngredientAutocomplete
                        label={`Ingredient ${index() + 1} name`}
                        language={props.language}
                        class={editInputLayout}
                        value={ingredient().name}
                        onInput={name => props.editIngredient(id, { name })}
                      />
                    </div>
                    <label class={measurementLabelLayout}>
                      <span class="sr-only">Ingredient {index() + 1} </span>Amount
                      <input
                        class={editInputLayout}
                        type="text"
                        inputmode="decimal"
                        defaultValue={String(ingredient().amount)}
                        onInput={event => {
                          const value = event.currentTarget.value.trim().replace(",", ".")
                          const amount = Number(value)
                          if (value !== "" && Number.isFinite(amount)) {
                            props.editIngredient(id, { amount })
                          }
                        }}
                        onBlur={event => { event.currentTarget.value = String(ingredient().amount) }}
                      />
                    </label>
                    <label class={measurementLabelLayout}>
                      <span class="sr-only">Ingredient {index() + 1} </span>Unit
                      <input
                        class={editInputLayout}
                        type="text"
                        maxlength={maxIngredientUnitLength}
                        value={ingredient().unit ?? ""}
                        onInput={event => props.editIngredient(id, { unit: event.currentTarget.value })}
                        onBlur={event => props.editIngredient(id, { unit: event.currentTarget.value.trim() })}
                      />
                    </label>
                  </div>
                  <Button
                    square
                    decoration={deleteButtonDecoration}
                    aria-label={`Remove ingredient ${index() + 1}`}
                    onClick={() => props.removeIngredient(id)}
                  >
                    ×
                  </Button>
                </li>
              )}
            </Show>
          )}
        </For>
      </ul>
      <div class={["px-2 pb-3", recipeBodyText]}>
        <Button decoration={addItemButtonDecoration} onClick={() => props.addIngredient()}>
          <PlusIcon />
          Add ingredient
        </Button>
      </div>
    </>
  )
}

/**
 * Edits preparation time, portion count, and difficulty through the supplied callbacks.
 *
 * @param {object} props - Component props.
 * @param {string} props.cookTime - Current preparation time.
 * @param {number} props.portions - Current recipe portion count.
 * @param {number} props.difficulty - Current difficulty rating.
 * @param {(cookTime: string) => void} props.setCookTime - Updates the preparation time.
 * @param {(portions: number) => void} props.setPortions - Updates the recipe portion count.
 * @param {(difficulty: number) => void} props.setDifficulty - Updates the difficulty rating.
 */
export function RecipeInformationEdit(props: {
  language: string
  setLanguage: (language: string) => void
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
        <span class="min-w-0 basis-1/2 py-1">Language</span>
        <LanguagePicker
          value={props.language}
          onChange={props.setLanguage}
          class={`${editInputLayout} min-w-0 flex-1 [&>option]:bg-background`}
        />
      </label>
      <label class={editRowLayout}>
        <span class="min-w-0 basis-1/2 py-1">Preparation</span>
        <input
          class={[editInputLayout, "flex-1"]}
          type="text"
          value={props.cookTime}
          onInput={event => props.setCookTime(event.currentTarget.value)}
        />
      </label>
      <label class={editRowLayout}>
        <span class="min-w-0 basis-1/2 py-1">Portions</span>
        <input
          class={[editInputLayout, "flex-1"]}
          type="text"
          inputmode="numeric"
          defaultValue={String(props.portions)}
          onInput={event => {
            const value = event.currentTarget.value.trim()
            const portions = Number(value)
            if (/^[+-]?\d+$/.test(value) && Number.isInteger(portions)) {
              props.setPortions(portions)
            }
          }}
          onBlur={event => { event.currentTarget.value = String(props.portions) }}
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
