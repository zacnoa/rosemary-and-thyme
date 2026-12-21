import { createEffect, createSignal, createUniqueId, For, Show } from "solid-js"
import { buttonDecoration } from "../../recipe-page/recipeStyles"
import Button from "../button"
import RecipeTagPicker from "../recipeTagPicker"
import IngredientFilters from "./ingredientFilters"
import { recipeSearchSorts, type RecipeSearchFilters } from "./useRecipeSearch"
import styles from "./recipeSearchForm.module.css"

export default function RecipeSearchForm(props: {
  title: string
  path: string
  query: string
  filters: RecipeSearchFilters
  onSubmit: (event: SubmitEvent & { currentTarget: HTMLFormElement }) => boolean
}) {
  const searchTitleText = "text-3xl font-semibold"
  const searchLabelLayout = "mb-2 block"
  const searchControlsLayout = "flex flex-wrap gap-2"
  const searchInputLayout = "min-h-11 min-w-0 basis-full rounded-md border border-foreground/50 bg-background px-3 focus-visible:outline-2 focus-visible:outline-offset-2 sm:flex-1"
  const filterSelectLayout = "min-h-11 w-full rounded-md border border-background/55 bg-foreground2 px-3 text-background focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-background"

  const [title, setTitle] = createSignal(() => props.query)
  const [filtersExpanded, setFiltersExpanded] = createSignal<boolean>()
  const [draftDifficulty, setDraftDifficulty] = createSignal<string>()
  const [draftSort, setDraftSort] = createSignal<string>()
  const [ingredientReset, setIngredientReset] = createSignal(0)
  const [draftTagIds, setDraftTagIds] = createSignal<string[]>()
  const tagIds = () => draftTagIds() ?? props.filters.tagIds
  const panelId = createUniqueId()
  const filtersOpen = () => filtersExpanded() ?? (props.filters.ingredients.length > 0 || props.filters.tagIds.length > 0)
  const difficulty = () => draftDifficulty() ?? (props.filters.difficulty || "0")
  const difficultyLabel = () => difficulty() === "0" ? "Any difficulty" : `${difficulty()} / 5`

  createEffect(() => props.filters.difficulty, () => {
    setDraftDifficulty(undefined)
  })

  createEffect(() => props.filters.tagIds, () => {
    setDraftTagIds(undefined)
  })

  createEffect(() => props.filters.sort, () => {
    setDraftSort(undefined)
  })

  function clearFilters() {
    setDraftDifficulty("0")
    setDraftSort("most-liked")
    setDraftTagIds([])
    setIngredientReset(version => version + 1)
  }

  const filtersButtonDecoration = "border-foreground/50 aria-expanded:border-foreground2 aria-expanded:bg-foreground2 aria-expanded:text-background"
  const panelLayout = "mt-3 rounded-xl border border-background/35 bg-foreground2 p-4 text-background"
  const difficultyInputLayout = "min-h-11 w-full min-w-0 accent-background focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-background"
  const filterFieldsLayout = "mt-4 grid gap-4 border-t border-background/35 pt-4 md:grid-cols-2 md:items-start md:gap-6"
  const tagFiltersLayout = "min-w-0 border-t border-background/35 pt-4 md:border-t-0 md:pt-0"
  const clearFiltersDecoration = "border-transparent text-background underline underline-offset-2 hover:bg-background/10 focus-visible:outline-background!"
  const applyFiltersDecoration = "border-background/55 text-background hover:bg-background/10 focus-visible:outline-background!"

  return (
    <form
      action={props.path}
      role="search"
      aria-labelledby="recipe-search-title"
      onSubmit={(event) => {
        const applied = props.onSubmit(event)
        if (applied && event.submitter?.getAttribute("name") === "applyFilters") {
          setFiltersExpanded(false)
        }
      }}
    >
      <h2 id="recipe-search-title" class={[searchTitleText, "mb-3"]}>{props.title}</h2>
      <label for="recipe-search" class={searchLabelLayout}>Recipe name</label>
      <div class={searchControlsLayout}>
        <input
          id="recipe-search"
          name="q"
          type="search"
          value={title()}
          onInput={(event) => setTitle(event.currentTarget.value)}
          maxlength={100}
          class={searchInputLayout}
        />
        <Button
          decoration={filtersButtonDecoration}
          aria-expanded={filtersOpen() ? "true" : "false"}
          aria-controls={panelId}
          onClick={() => setFiltersExpanded(!filtersOpen())}
        >
          Filters
        </Button>
        <Button type="submit" decoration={buttonDecoration}>Search</Button>
      </div>
      <div
        id={panelId}
        hidden={!filtersOpen()}
        class={[styles.panel, panelLayout]}
      >
        <div class="grid gap-3 sm:grid-cols-2">
          <label class="grid gap-1">
            <span class="flex flex-wrap justify-between gap-x-3">
              Difficulty
              <span aria-hidden="true">{difficultyLabel()}</span>
            </span>
            <input
              type="range"
              name="difficulty"
              min="0"
              max="5"
              step="1"
              value={difficulty()}
              aria-valuetext={difficultyLabel()}
              onInput={(event) => setDraftDifficulty(event.currentTarget.value)}
              class={difficultyInputLayout}
            />
          </label>
          <label class="grid gap-1">
            Sort by
            <select name="sort" class={filterSelectLayout} onChange={(event) => setDraftSort(event.currentTarget.value)}>
              <For each={recipeSearchSorts}>
                {(sort) => <option value={sort.value} selected={(draftSort() ?? props.filters.sort) === sort.value}>{sort.label}</option>}
              </For>
            </select>
          </label>
        </div>
        <div class={filterFieldsLayout}>
          <IngredientFilters ingredients={props.filters.ingredients} resetVersion={ingredientReset()} />
          <div class={tagFiltersLayout}>
            <Show when={filtersOpen()}>
              <RecipeTagPicker selected={tagIds()} onChange={setDraftTagIds} />
            </Show>
            <For each={tagIds()}>{(id) => <input type="hidden" name="tag" value={id} />}</For>
          </div>
        </div>
        <div class="mt-3 flex flex-wrap items-center justify-end gap-2">
          <Button
            decoration={clearFiltersDecoration}
            onClick={clearFilters}
          >
            Clear filters
          </Button>
          <Button
            type="submit"
            name="applyFilters"
            aria-label="Apply filters"
            decoration={applyFiltersDecoration}
          >
            <span class="sm:hidden">Apply</span>
            <span class="hidden sm:inline">Apply filters</span>
          </Button>
        </div>
      </div>
    </form>
  )
}
