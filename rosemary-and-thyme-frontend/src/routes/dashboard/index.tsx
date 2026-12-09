import { Errored, Loading, Show, useContext } from "solid-js"
import DockProvider from "../../pages/shared/dock-context/dockContext"
import DockHome from "../../pages/shared/dock-context/modules/dockHome"
import DockSearch from "../../pages/shared/dock-context/modules/dockSearch"
import DockUser from "../../pages/shared/dock-context/modules/dockUser"
import UserProvider, { UserContext } from "../../pages/shared/user-context/userContext"

export default function DashboardRoute() {
  return (
    <UserProvider>
      <DockProvider>
        <DockHome />
        <DockSearch />
        <DockUser />
        <main class="mx-auto max-w-3xl space-y-4 px-4 py-8">
          <h1 class="text-3xl text-foreground2">Dashboard</h1>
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
  const linkLayout = "inline-flex min-h-11 items-center rounded-sm underline underline-offset-4 focus-visible:outline-2 focus-visible:outline-offset-2"

  return (
    <Show when={user()} keyed fallback={<a href="/auth" class={linkLayout}>Sign in to your dashboard</a>}>
      {account => (
        <div class="space-y-2 wrap-anywhere">
          <p>{account.username}</p>
          <p class="text-foreground3">{account.email}</p>
          <a href="/recipes" class={linkLayout}>Browse recipes</a>
        </div>
      )}
    </Show>
  )
}
