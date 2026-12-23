import RecipeSearchForm from "./recipeSearchForm"
import SearchEngine from "./searchEngine"
import { useRecipeSearch } from "./useRecipeSearch"

export default function RecipeSearch(props: { title: string; path: string; ownOnly?: boolean }) {
  const { query, filters, submitSearch } = useRecipeSearch({ path: () => props.path })

  return (
    <>
      <RecipeSearchForm
        title={props.title}
        path={props.path}
        query={query()}
        filters={filters()}
        onSubmit={submitSearch}
      />
      <SearchEngine query={query()} filters={filters()} ownOnly={props.ownOnly} />
    </>
  )
}
