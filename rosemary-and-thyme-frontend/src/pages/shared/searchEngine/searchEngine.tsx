import { createMemo, createSignal, Errored, For, Loading, Show } from "solid-js"
import { buttonDecoration } from "../../recipe-page/recipeStyles"
import Button from "../button"
import RecipeCard from "./recipeCard"
import { searchRecipes, type RecipeFeedItem } from "./searchRecipes"

const searchResultsLayout = "space-y-5"
const searchResultsGridLayout = "grid grid-cols-1 items-start gap-5 sm:grid-cols-2 lg:grid-cols-3"
const loadMoreButtonState = "disabled:cursor-wait disabled:opacity-60"

/**
 * Displays recipe search results for criteria supplied by the parent.
 * @param {string} props.query - Recipe title to search for.
 * @param {number} [props.limit] - Maximum number of results per request.
 */
export default function SearchEngine(props: { query: string; limit?: number }) {
  const query = createMemo(() => props.query.trim())
  const criteria = createMemo(() => {
    const term = query()
    if (!term || term.length > 100) return undefined

    return { query: term, limit: props.limit ?? 20 }
  })

  return (
    <>
      <Show when={query().length > 100}>
        <p role="alert">Enter no more than 100 characters.</p>
      </Show>

      <Show when={criteria()} keyed>
        {(search) => (
          <Errored fallback={() => <p role="alert">Could not search recipes.</p>}>
            <Loading fallback={<p role="status">Searching recipes…</p>}>
              <SearchResults query={search.query} limit={search.limit} />
            </Loading>
          </Errored>
        )}
      </Show>
    </>
  )
}

/**
 * Displays the first page and appends additional recipes for a single search.
 * @param {string} props.query - Validated search term.
 * @param {number} props.limit - Maximum number of results per request.
 */
function SearchResults(props: { query: string; limit: number }) {
  const firstPage = createMemo(() => searchRecipes(props.query, props.limit))
  const [loaded, setLoaded] = createSignal<{
    items: RecipeFeedItem[]
    nextCursor: string | null
  }>()
  const [loadingMore, setLoadingMore] = createSignal(false)
  const [loadMoreError, setLoadMoreError] = createSignal(false)

  const cards = createMemo(() => [...firstPage().items, ...(loaded()?.items ?? [])])

  function nextCursor() {
    const additional = loaded()
    return additional ? additional.nextCursor : firstPage().nextCursor
  }

  async function loadMore() {
    const cursor = nextCursor()
    if (!cursor || loadingMore()) return

    setLoadingMore(true)
    setLoadMoreError(false)

    try {
      const page = await searchRecipes(props.query, props.limit, cursor)
      setLoaded((previous) => ({
        items: [...(previous?.items ?? []), ...page.items],
        nextCursor: page.nextCursor,
      }))
    } catch {
      setLoadMoreError(true)
    } finally {
      setLoadingMore(false)
    }
  }

  return (
    <section aria-label="Search results" class={searchResultsLayout}>
      <Show when={cards().length > 0} fallback={<p>No recipes found.</p>}>
        <ul class={searchResultsGridLayout}>
          <For each={cards()}>
            {(recipe) => <li><RecipeCard recipe={recipe} /></li>}
          </For>
        </ul>
      </Show>

      <Show when={loadMoreError()}>
        <p role="alert">Could not load more recipes. Please try again.</p>
      </Show>

      <Show when={nextCursor()}>
        <Button
          decoration={buttonDecoration}
          class={loadMoreButtonState}
          disabled={loadingMore()}
          onClick={loadMore}
        >
          {loadingMore() ? "Loading…" : "Load more"}
        </Button>
      </Show>
    </section>
  )
}
