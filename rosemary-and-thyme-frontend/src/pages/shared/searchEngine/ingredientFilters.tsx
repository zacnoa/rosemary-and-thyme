import { createEffect, createSignal, createUniqueId, For, Show } from "solid-js"
import PlusIcon from "../../../icons/PlusIcon"
import Button from "../button"
import { ingredientKey, ingredientLimit, ingredientParameter, type IngredientFilter } from "./useRecipeSearch"

export default function IngredientFilters(props: { ingredients: IngredientFilter[]; resetVersion: number }) {
  const inputId = createUniqueId()
  const helpId = createUniqueId()
  const [draft, setDraft] = createSignal<IngredientFilter[]>()
  const [name, setName] = createSignal("")
  const [optional, setOptional] = createSignal(false)
  const ingredients = () => draft() ?? props.ingredients
  let input!: HTMLInputElement

  createEffect(() => props.ingredients, () => {
    setDraft(undefined)
    setName("")
  })

  createEffect(() => props.resetVersion, (version) => {
    if (!version) return
    setDraft([])
    setName("")
    setOptional(false)
    input.setCustomValidity("")
  })

  function addIngredient() {
    const value = name().trim()
    if (!value) return

    const key = ingredientKey(value)
    const remaining = ingredients().filter(ingredient => ingredientKey(ingredient.name) !== key)
    if (remaining.length >= ingredientLimit) {
      input.setCustomValidity("You can search for up to 10 ingredients. Remove an ingredient to add another.")
      input.reportValidity()
      return
    }
    setDraft([...remaining, { name: value, requirement: optional() ? "optional" : "required" }])
    setName("")
    input.focus()
  }

  function removeIngredient(ingredient: IngredientFilter, moveFocus: boolean) {
    setDraft(ingredients().filter(item =>
      item.name !== ingredient.name || item.requirement !== ingredient.requirement
    ))
    input.setCustomValidity("")
    if (moveFocus) input.focus()
  }

  const ingredientControlsLayout = "grid max-w-xl grid-cols-[auto_minmax(0,1fr)] gap-2 sm:grid-cols-[minmax(0,1fr)_auto_auto]"
  const ingredientInputLayout = "col-span-2 min-h-11 min-w-0 rounded-md border border-background/55 bg-transparent px-3 placeholder:text-background/75 focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-background sm:col-span-1"
  const requirementSelectLayout = "min-h-11 justify-self-start rounded-md border border-background/55 bg-foreground2 px-3 text-sm text-background focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-background"
  const addIngredientDecoration = "border-background/55 text-background hover:bg-background/10 focus-visible:outline-background! disabled:cursor-default disabled:opacity-55 disabled:hover:bg-transparent"

  return (
    <div class="min-w-0">
      <label for={inputId} class="mb-1 block">Ingredients</label>
      <div class={ingredientControlsLayout}>
        <input
          ref={input}
          id={inputId}
          name="ingredientInput"
          type="text"
          maxlength={100}
          placeholder="e.g. olive oil"
          aria-describedby={helpId}
          value={name()}
          onInput={(event) => {
            event.currentTarget.setCustomValidity("")
            setName(event.currentTarget.value)
          }}
          onKeyDown={(event) => {
            if (event.key === "Enter" && !event.isComposing && name().trim()) {
              event.preventDefault()
              addIngredient()
            }
          }}
          class={ingredientInputLayout}
        />
        <select
          name="ingredientRequirement"
          aria-label="Ingredient requirement"
          value={optional() ? "optional" : "required"}
          onChange={(event) => setOptional(event.currentTarget.value === "optional")}
          class={requirementSelectLayout}
        >
          <option value="required">Required</option>
          <option value="optional">Optional</option>
        </select>
        <Button
          class="justify-self-start"
          decoration={addIngredientDecoration}
          disabled={!name().trim()}
          onClick={addIngredient}
        >
          <PlusIcon />
          Add
        </Button>
      </div>
      <p id={helpId} class="mt-2 text-sm text-background/85">Required ingredients must match. Optional ingredients help rank results.</p>
      <Show when={ingredients().length > 0}>
        <ul aria-label="Selected ingredients" class="mt-3 flex flex-wrap gap-2">
          <For each={ingredients()}>
            {(ingredient) => <IngredientChip ingredient={ingredient} onRemove={moveFocus => removeIngredient(ingredient, moveFocus)} />}
          </For>
        </ul>
      </Show>
    </div>
  )
}

function IngredientChip(props: { ingredient: IngredientFilter; onRemove: (moveFocus: boolean) => void }) {
  const chipLayout = "grid max-w-full grid-cols-[minmax(0,1fr)_auto] items-center gap-x-2 rounded-md border border-background/45 bg-background/10"
  const removeIngredientLayout = "grid size-11 cursor-pointer place-items-center rounded-e-md text-background text-shadow-none hover:bg-background/15 focus-visible:outline-2 focus-visible:-outline-offset-2 focus-visible:outline-background"

  return (
    <li class={chipLayout}>
      <span class="min-w-0 py-1 ps-3">
        <span class="block text-sm font-medium wrap-anywhere">{props.ingredient.name}</span>
        <span class="block text-xs text-background/85">{props.ingredient.requirement === "required" ? "Required" : "Optional"}</span>
      </span>
      <button
        type="button"
        aria-label={`Remove ${props.ingredient.name}`}
        onClick={event => props.onRemove(event.detail === 0)}
        class={removeIngredientLayout}
      >
        <svg aria-hidden="true" width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round">
          <path d="M6 6l12 12M18 6 6 18" />
        </svg>
      </button>
      <input type="hidden" name={ingredientParameter(props.ingredient.requirement)} value={props.ingredient.name} />
    </li>
  )
}
