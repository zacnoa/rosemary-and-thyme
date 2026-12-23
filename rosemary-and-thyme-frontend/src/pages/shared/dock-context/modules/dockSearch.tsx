import { useContext } from "solid-js"
import Button from "../../button"
import { recipeSearchPath, useRecipeSearch } from "../../searchEngine/useRecipeSearch"
import { DockContext, DockModule } from "../dockContext"
import DockIcon from "../dockIcon"
import { dockButtonDecoration } from "../styles/dockStyles"

/** Registers a search panel that opens the recipe list with the submitted q parameter. */
export default function DockSearch() {
  return (
    <DockModule
      id="search"
      label="Search recipes"
      icon={() => <DockIcon class="text-blue" path="M10.5 3.5a7 7 0 1 0 0 14 7 7 0 0 0 0-14Zm5 12L21 21" />}
      render={() => <DockSearchForm />}
    />
  )
}

function DockSearchForm() {
  const { close } = useContext(DockContext)
  const { query, submitSearch } = useRecipeSearch({ onSubmit: close })

  return (
    <form action={recipeSearchPath} role="search" aria-label="Dock recipe search" class="space-y-2" onSubmit={submitSearch}>
      <label for="dock-recipe-search" class="block text-sm">Recipe name</label>
      <div class="flex flex-wrap gap-2">
        <input
          id="dock-recipe-search"
          data-dock-autofocus=""
          name="q"
          type="search"
          maxlength={100}
          defaultValue={query()}
          class="min-h-11 min-w-0 flex-1 rounded-md border border-background/55 bg-transparent px-3 focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-background"
        />
        <Button type="submit" decoration={`${dockButtonDecoration} border-background/45`}>Search</Button>
      </div>
    </form>
  )
}
