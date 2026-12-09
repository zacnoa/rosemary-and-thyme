import { useNavigate, useSearchParams } from "@solidjs/router"
import { buttonDecoration } from "../../pages/recipe-page/recipeStyles"
import Button from "../../pages/shared/button"
import SearchEngine from "../../pages/shared/searchEngine/searchEngine"
import DockProvider from "../../pages/shared/dock-context/dockContext"
import DockHome from "../../pages/shared/dock-context/modules/dockHome"
import DockSearch from "../../pages/shared/dock-context/modules/dockSearch"
import DockUser from "../../pages/shared/dock-context/modules/dockUser"
import UserProvider from "../../pages/shared/user-context/userContext"

const searchPageLayout = "mx-auto w-full max-w-5xl space-y-6 px-4 py-6 sm:py-10"
const searchTitleText = "text-3xl font-semibold"
const searchLabelLayout = "mb-2 block"
const searchControlsLayout = "flex flex-wrap gap-2"
const searchInputLayout = "min-h-11 min-w-0 flex-1 rounded-md border border-foreground/50 bg-background px-3 focus-visible:outline-2 focus-visible:outline-offset-2"

/** Renders the recipe search controls and results for the current URL query. */
export default function RecipesPage() {
  const [params] = useSearchParams()
  const navigate = useNavigate()

  function query() {
    const value = params.q
    return Array.isArray(value) ? (value[0] ?? "") : (value ?? "")
  }

  function submitSearch(event: SubmitEvent & { currentTarget: HTMLFormElement }) {
    event.preventDefault()
    const term = String(new FormData(event.currentTarget).get("q") ?? "").trim()
    const search = new URLSearchParams({ q: term })
    navigate(term ? `/recipes?${search}` : "/recipes")
  }

  return (
    <UserProvider>
      <DockProvider>
        <DockHome />
        <DockSearch />
        <DockUser />
        <main class={searchPageLayout}>
          <h1 class={searchTitleText}>Search recipes</h1>

          <form action="/recipes" role="search" onSubmit={submitSearch}>
            <label for="recipe-search" class={searchLabelLayout}>Recipe name</label>
            <div class={searchControlsLayout}>
              <input
                id="recipe-search"
                name="q"
                type="search"
                value={query()}
                maxlength={100}
                class={searchInputLayout}
              />
              <Button type="submit" decoration={buttonDecoration}>Search</Button>
            </div>
          </form>

          <SearchEngine query={query()} />
        </main>
      </DockProvider>
    </UserProvider>
  )
}
