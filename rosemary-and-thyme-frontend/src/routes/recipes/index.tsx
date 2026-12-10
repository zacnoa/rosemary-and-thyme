import { buttonDecoration } from "../../pages/recipe-page/recipeStyles"
import Button from "../../pages/shared/button"
import { recipeSearchPath, useRecipeSearch } from "../../pages/shared/searchEngine/useRecipeSearch"
import SearchEngine from "../../pages/shared/searchEngine/searchEngine"
import DockProvider from "../../pages/shared/dock-context/dockContext"
import DockNavigation from "../../pages/shared/dock-context/dockNavigation"
import UserProvider from "../../pages/shared/user-context/userContext"

const searchPageLayout = "mx-auto w-full max-w-5xl space-y-6 px-4 py-6 sm:py-10"
const searchTitleText = "text-3xl font-semibold"
const searchLabelLayout = "mb-2 block"
const searchControlsLayout = "flex flex-wrap gap-2"
const searchInputLayout = "min-h-11 min-w-0 flex-1 rounded-md border border-foreground/50 bg-background px-3 focus-visible:outline-2 focus-visible:outline-offset-2"
const wordmarkLayout = "block h-auto w-[clamp(11.52rem,55.96vw,24.6875rem)] max-w-full [color-scheme:dark] [[data-theme=light]_&]:[color-scheme:light]"

/** Renders the recipe search controls and results for the current URL query. */
export default function RecipesPage() {
  const { query, submitSearch } = useRecipeSearch()

  return (
    <UserProvider>
      <DockProvider>
        <DockNavigation />
        <main class={searchPageLayout}>
          <h1>
            <img
              class={wordmarkLayout}
              src="/rosemary-and-thyme.svg"
              width={395}
              height={142}
              alt="Rosemary & Thyme"
            />
          </h1>

          <form action={recipeSearchPath} role="search" aria-labelledby="recipe-search-title" onSubmit={submitSearch}>
            <h2 id="recipe-search-title" class={[searchTitleText, "mb-3"]}>Search recipes</h2>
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
