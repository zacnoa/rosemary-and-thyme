import { Title } from "@solidjs/meta"
import { Errored, Loading } from "solid-js"
import DashboardAccount from "../../pages/dashboard-page/dashboardAccount"
import DockProvider from "../../pages/shared/dock-context/dockContext"
import DockNavigation from "../../pages/shared/dock-context/dockNavigation"
import RouteError from "../../pages/shared/error-page/routeError"
import RequireUser from "../../pages/shared/user-context/requireUser"
import UserProvider from "../../pages/shared/user-context/userContext"

export default function DashboardRoute() {
  return (
    <>
      <Title>Dashboard | Rosemary &amp; Thyme</Title>
      <Errored fallback={(error, reset) => <RouteError error={error()} reset={reset} title="Couldn’t load your dashboard" />}>
        <Loading fallback={<p role="status" class="p-4">Loading dashboard…</p>}>
          <UserProvider>
            <RequireUser>
              {account => (
                <DockProvider>
                  <DockNavigation />
                  <DashboardAccount account={account} />
                </DockProvider>
              )}
            </RequireUser>
          </UserProvider>
        </Loading>
      </Errored>
    </>
  )
}
