import { createSignal, Errored, Loading, refresh, Show, useContext } from "solid-js"
import { CreateRecipeContext, newRecipePath } from "../../../recipe-page/createRecipeContext"
import Button from "../../button"
import { NotificationContext } from "../../notification-context/notificationContext"
import NotifyError from "../../notification-context/notifyError"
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
  const user = useContext(UserContext)
  return (
    <DockModule
      id="account"
      label="Account"
      icon={() => <DockIcon class="text-red" path="M16 8a4 4 0 1 1-8 0 4 4 0 0 1 8 0Zm4 13v-2a5 5 0 0 0-5-5H9a5 5 0 0 0-5 5v2" />}
      render={() => (
        <Loading fallback={<p role="status">Loading account…</p>}>
          <Errored fallback={(_, reset) => (
            <NotifyError
              message="Couldn’t load your account. Try again."
              retry={() => {
                void refresh(user).catch(() => undefined)
                reset()
              }}
              retryLabel="Retry loading account"
            />
          )}>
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
  const { start } = useContext(CreateRecipeContext)
  const [pending, setPending] = createSignal<"logout" | "change">()
  const { notify, dismiss } = useContext(NotificationContext)
  let inFlight = false

  const accountLinksLayout = "flex flex-wrap gap-x-4"
  const accountButton = `${dockButtonDecoration} justify-center border-background/45 disabled:cursor-not-allowed disabled:opacity-65`

  async function endSession(action: "logout" | "change") {
    if (inFlight) return
    inFlight = true
    setPending(action)
    dismiss()

    try {
      if (await logout()) {
        window.location.assign(action === "change" ? "/auth" : "/")
        return
      }
    } catch {
      // The server function may be unreachable.
    }

    notify({ message: "Couldn’t log out. Try again.", severity: "error" })
    setPending(undefined)
    inFlight = false
  }

  const privacyLink = () => <a href="/privacy-policy" class={dockLinkLayout} onClick={close}>Privacy Policy</a>

  return (
    <Show when={user()} keyed fallback={
      <div class="space-y-3">
        <nav aria-label="Account" class={accountLinksLayout}>
          <a href="/auth" class={dockLinkLayout} onClick={close}>Sign in</a>
          {privacyLink()}
        </nav>
        <div class="space-y-1">
          <Button decoration={accountButton} disabled>New recipe</Button>
          <p class="text-sm">Sign in to create a recipe.</p>
        </div>
      </div>
    }>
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
          <nav aria-label="Account" class={accountLinksLayout}>
            <a href={newRecipePath} class={dockLinkLayout} onClick={(event) => {
              if (event.button !== 0 || event.metaKey || event.ctrlKey || event.shiftKey || event.altKey) return
              event.preventDefault()
              close()
              start()
            }}>New recipe</a>
            <a href="/dashboard" class={dockLinkLayout} onClick={close}>Dashboard</a>
            <a href="/account" class={dockLinkLayout} onClick={close}>My Account</a>
            {privacyLink()}
          </nav>
          <div class="flex flex-wrap gap-2 border-t border-background/25 pt-3">
            <Button decoration={accountButton} disabled={Boolean(pending())} onClick={() => void endSession("logout")}>
              {pending() === "logout" ? "Logging out…" : "Log out"}
            </Button>
            <Button decoration={accountButton} disabled={Boolean(pending())} onClick={() => void endSession("change")}>
              {pending() === "change" ? "Switching account…" : "Change user"}
            </Button>
          </div>
        </div>
      )}
    </Show>
  )
}
