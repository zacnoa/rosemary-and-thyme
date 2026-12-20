import RecipeSearchForm from "../../pages/shared/searchEngine/recipeSearchForm"
import { recipeSearchPath, useRecipeSearch } from "../../pages/shared/searchEngine/useRecipeSearch"
import SearchEngine from "../../pages/shared/searchEngine/searchEngine"
import DockProvider from "../../pages/shared/dock-context/dockContext"
import DockNavigation from "../../pages/shared/dock-context/dockNavigation"
import UserProvider from "../../pages/shared/user-context/userContext"

const searchPageLayout = "mx-auto w-full max-w-5xl space-y-6 px-4 py-6 sm:py-10"
const wordmarkLayout = "block h-auto w-[clamp(11.52rem,55.96vw,24.6875rem)] max-w-full [color-scheme:dark] [[data-theme=light]_&]:[color-scheme:light]"

/** Renders the recipe search controls and results for the current URL query. */
export default function RecipesPage() {
  const { query, filters, submitSearch } = useRecipeSearch()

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

          <RecipeSearchForm
            title="Search recipes"
            path={recipeSearchPath}
            query={query()}
            filters={filters()}
            onSubmit={submitSearch}
          />

          <SearchEngine query={query()} filters={filters()} />
        </main>
      </DockProvider>
    </UserProvider>
  )
}
