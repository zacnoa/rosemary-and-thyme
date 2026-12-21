import { Title } from "@solidjs/meta"
import { Errored, Loading } from "solid-js"
import AccountPage from "../../pages/account-page/accountPage"
import DockProvider from "../../pages/shared/dock-context/dockContext"
import DockNavigation from "../../pages/shared/dock-context/dockNavigation"
import RouteError from "../../pages/shared/error-page/routeError"
import RequireUser from "../../pages/shared/user-context/requireUser"
import UserProvider from "../../pages/shared/user-context/userContext"

export default function AccountRoute() {
  return (
    <>
      <Title>My Account | Rosemary &amp; Thyme</Title>
      <Errored fallback={(error, reset) => <RouteError error={error()} reset={reset} title="Couldn’t load your account" />}>
        <Loading fallback={<p role="status" class="p-4">Loading account…</p>}>
          <UserProvider>
            <RequireUser>
              {account => (
                <DockProvider>
                  <DockNavigation />
                  <AccountPage account={account} />
                </DockProvider>
              )}
            </RequireUser>
          </UserProvider>
        </Loading>
      </Errored>
    </>
  )
}
