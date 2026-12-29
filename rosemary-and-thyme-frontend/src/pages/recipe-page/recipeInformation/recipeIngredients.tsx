import IngredientAutocomplete from "../../shared/ingredientAutocomplete"
import Button from "../../shared/button"
import PlusIcon from "../../../icons/PlusIcon"
import { For, Show } from "solid-js"
import { maxIngredientUnitLength } from "../recipeSaveContent"
import type { IngredientDTO } from "../recipeTypes"
import { addItemButtonDecoration, editInputLayout, recipeBodyText, deleteButtonDecoration, recipeListLayout, recipeListText } from "../styles/recipeStyles"

const scaledAmountFormat = new Intl.NumberFormat("en", {
  maximumSignificantDigits: 12,
  useGrouping: false,
})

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
    <ul role="list" aria-label="Ingredients" class={[recipeListLayout, recipeListText, recipeBodyText]}>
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
      <ul role="list" aria-label="Ingredients" class={[recipeListLayout, recipeBodyText]}>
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
