import { Title } from "@solidjs/meta"
import { Errored, Loading, Show, useContext } from "solid-js"
import DockProvider from "../../pages/shared/dock-context/dockContext"
import DockNavigation from "../../pages/shared/dock-context/dockNavigation"
import UserProvider, { UserContext } from "../../pages/shared/user-context/userContext"

import RecipeSearchForm from "../../pages/shared/searchEngine/recipeSearchForm"
import SearchEngine from "../../pages/shared/searchEngine/searchEngine"
import { useRecipeSearch } from "../../pages/shared/searchEngine/useRecipeSearch"

const dashboardPath = "/dashboard"

export default function DashboardRoute() {
  return (
    <UserProvider>
      <Title>Dashboard | Rosemary & Thyme</Title>
      <DockProvider>
        <DockNavigation />
        <main class="mx-auto w-full max-w-5xl space-y-3 px-4 py-6 sm:py-10">
          <h1 class="text-3xl font-semibold text-foreground2">Dashboard</h1>
          <Loading fallback={<p role="status">Loading dashboard…</p>}>
            <Errored fallback={() => <p role="alert">Couldn’t load your dashboard. Refresh the page to try again.</p>}>
              <DashboardAccount />
            </Errored>
          </Loading>
        </main>
      </DockProvider>
    </UserProvider>
  )
}

function DashboardAccount() {
  const user = useContext(UserContext)
  const { query, filters, submitSearch } = useRecipeSearch(undefined, dashboardPath)
  const linkLayout = "inline-flex min-h-11 items-center rounded-sm underline underline-offset-4 focus-visible:outline-2 focus-visible:outline-offset-2"

  return (
    <Show when={user()} keyed fallback={<a href="/auth" class={linkLayout}>Sign in to your dashboard</a>}>
      {account => (
        <div class="space-y-6">
          <div class="space-y-1 border-b border-foreground/30 pb-6 wrap-anywhere">
            <p class="text-xl font-semibold text-foreground2 sm:text-2xl">{account.username}</p>
            <p class="text-base text-foreground">{account.email}</p>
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
      )}
    </Show>
  )
}
