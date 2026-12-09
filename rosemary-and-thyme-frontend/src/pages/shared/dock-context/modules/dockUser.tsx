import { createSignal, Errored, Loading, Show, useContext } from "solid-js"
import Button from "../../button"
import { logout } from "../../user-context/logout"
import { UserContext } from "../../user-context/userContext"
import { DockContext, DockModule } from "../dockContext"
import DockIcon from "../dockIcon"
import { dockButtonDecoration, dockLinkLayout } from "../styles/dockStyles"

/**
 * Registers the account panel using UserContext.
 * Offers sign-in for guests and account details, dashboard, and session actions for signed-in users.
 */
export default function DockUser() {
  return (
    <DockModule
      id="account"
      label="Account"
      icon={() => <DockIcon class="text-red" path="M16 8a4 4 0 1 1-8 0 4 4 0 0 1 8 0Zm4 13v-2a5 5 0 0 0-5-5H9a5 5 0 0 0-5 5v2" />}
      render={() => (
        <Loading fallback={<p role="status">Loading account…</p>}>
          <Errored fallback={() => <p role="alert">Couldn’t load your account. Refresh the page to try again.</p>}>
            <DockAccount />
          </Errored>
        </Loading>
      )}
    />
  )
}

function DockAccount() {
  const user = useContext(UserContext)
  const { close } = useContext(DockContext)
  const [pending, setPending] = createSignal<"logout" | "change">()
  const [error, setError] = createSignal(false)
  let inFlight = false

  const accountButton = `${dockButtonDecoration} justify-center border-background/45 disabled:cursor-wait disabled:opacity-65`

  async function endSession(action: "logout" | "change") {
    if (inFlight) return
    inFlight = true
    setPending(action)
    setError(false)

    try {
      if (await logout()) {
        window.location.assign(action === "change" ? "/auth" : "/")
        return
      }
    } catch {
      // The server function may be unreachable.
    }

    setError(true)
    setPending(undefined)
    inFlight = false
  }

  return (
    <Show when={user()} keyed fallback={<a href="/auth" class={dockLinkLayout} onClick={close}>Sign in</a>}>
      {account => (
        <div class="space-y-3">
          <dl class="space-y-2 wrap-anywhere">
            <div>
              <dt class="text-sm">Username</dt>
              <dd>{account.username}</dd>
            </div>
            <div>
              <dt class="text-sm">Email</dt>
              <dd>{account.email}</dd>
            </div>
          </dl>
          <a href="/dashboard" class={dockLinkLayout} onClick={close}>Dashboard</a>
          <div class="flex flex-wrap gap-2 border-t border-background/25 pt-3">
            <Button decoration={accountButton} disabled={Boolean(pending())} onClick={() => void endSession("logout")}>
              {pending() === "logout" ? "Logging out…" : "Log out"}
            </Button>
            <Button decoration={accountButton} disabled={Boolean(pending())} onClick={() => void endSession("change")}>
              {pending() === "change" ? "Switching account…" : "Change user"}
            </Button>
          </div>
          <Show when={error()}>
            <p role="alert">Couldn’t log out. Try again.</p>
          </Show>
        </div>
      )}
    </Show>
  )
}
