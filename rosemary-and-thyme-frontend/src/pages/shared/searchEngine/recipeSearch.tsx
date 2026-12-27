import { Show, useContext } from "solid-js"
import { UserContext } from "../user-context/userContext"
import RecipeSearchForm from "./recipeSearchForm"
import SearchEngine from "./searchEngine"
import { useRecipeSearch } from "./useRecipeSearch"

export default function RecipeSearch(props: { title: string; path: string; ownOnly?: boolean }) {
  const user = useContext(UserContext)
  const { query, filters, submitSearch } = useRecipeSearch({ path: () => props.path })

  const activeFilters = () => ({ ...filters(), likedOnly: !props.ownOnly && filters().likedOnly })
  const signedIn = () => Boolean(user?.())

  return (
    <>
      <RecipeSearchForm
        preferredLanguage={user?.()?.preferredLanguage ?? user?.()?.browserLanguage}
        title={props.title}
        path={props.path}
        query={query()}
        filters={activeFilters()}
        allowLikedFilter={!props.ownOnly}
        signedIn={signedIn()}
        onSubmit={submitSearch}
      />
      <Show when={!activeFilters().likedOnly || signedIn()} fallback={<p>Sign in to see recipes you’ve liked.</p>}>
        <SearchEngine query={query()} filters={activeFilters()} ownOnly={props.ownOnly} />
      </Show>
    </>
  )
}
