import RecipeSearch from "../shared/searchEngine/recipeSearch"
import { recipeSearchPath } from "../shared/searchEngine/useRecipeSearch"

export default function RecipesPage() {
  const pageLayout = "mx-auto w-full max-w-5xl space-y-6 px-4 py-6 sm:py-10"
  const wordmarkLayout = "block h-auto w-[clamp(11.52rem,55.96vw,24.6875rem)] max-w-full [color-scheme:dark] [[data-theme=light]_&]:[color-scheme:light]"

  return (
    <main class={pageLayout}>
      <h1>
        <img
          class={wordmarkLayout}
          src="/rosemary-and-thyme.svg"
          width={395}
          height={142}
          alt="Rosemary & Thyme"
        />
      </h1>
      <RecipeSearch title="Search recipes" path={recipeSearchPath} />
    </main>
  )
}
