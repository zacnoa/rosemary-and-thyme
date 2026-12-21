import RecipeSearchForm from "../shared/searchEngine/recipeSearchForm"
import SearchEngine from "../shared/searchEngine/searchEngine"
import { useRecipeSearch } from "../shared/searchEngine/useRecipeSearch"
import type { User } from "../shared/user-context/getAboutMe"

const dashboardPath = "/dashboard"

export default function DashboardAccount(props: { account: User }) {
  const { query, filters, submitSearch } = useRecipeSearch(undefined, dashboardPath)
  const dashboardLayout = "mx-auto w-full max-w-5xl space-y-3 px-4 py-6 sm:py-10"
  const accountDetailsLayout = "space-y-1 border-b border-foreground/30 pb-6 wrap-anywhere"

  return (
    <main class={dashboardLayout}>
      <h1 class="text-3xl font-semibold text-foreground2">Dashboard</h1>
      <div class="space-y-6">
        <div class={accountDetailsLayout}>
          <p class="text-xl font-semibold text-foreground2 sm:text-2xl">{props.account.username}</p>
          <p class="text-base text-foreground">{props.account.email}</p>
        </div>

        <RecipeSearchForm
          title="Search my recipes"
          path={dashboardPath}
          query={query()}
          filters={filters()}
          onSubmit={submitSearch}
        />

        <SearchEngine query={query()} filters={filters()} ownOnly />
      </div>
    </main>
  )
}
