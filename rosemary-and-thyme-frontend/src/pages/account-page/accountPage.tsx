import { createSignal, onCleanup, Show, useContext } from "solid-js"
import Button from "../shared/button"
import { NotificationContext } from "../shared/notification-context/notificationContext"
import type { User } from "../shared/user-context/getAboutMe"
import LanguagePicker from "../shared/languagePicker"
import { updateLanguage, updateAccount, type AccountAction } from "./updateAccount"

const actionMessages = {
  password: { success: "Check your email for a link to set a new password.", error: "Couldn’t send the email. Try again." },
  schedule: { success: "Account deletion scheduled.", error: "Couldn’t schedule deletion. Try again." },
  cancel: { success: "Account deletion canceled.", error: "Couldn’t cancel deletion. Try again." },
}

const deletionDateFormat = new Intl.DateTimeFormat("en", { dateStyle: "long", timeZone: "UTC" })

export default function AccountPage(props: { account: User }) {
  const accountLayout = "mx-auto w-full max-w-2xl space-y-6 px-4 pt-6 pb-28 sm:px-6 sm:pt-10"

  return (
    <main class={accountLayout}>
      <h1 class="text-3xl font-semibold">My Account</h1>
      <AccountSettings account={props.account} />
    </main>
  )
}

function AccountSettings(props: { account: User }) {
  const { notify, dismiss } = useContext(NotificationContext)
  const [deletionDate, setDeletionDate] = createSignal(() => props.account.deletionScheduledFor ?? null)
  const [pending, setPending] = createSignal<AccountAction>()
  const [notice, setNotice] = createSignal<{ action: AccountAction; message: string }>()
  let inFlight = false
  let confirmation!: HTMLDialogElement
  let dialogNotifications!: HTMLDivElement
  let deletionHeading!: HTMLHeadingElement

  const profileLayout = "grid gap-x-6 gap-y-3 rounded-xl border border-foreground/30 bg-background p-4 wrap-anywhere sm:grid-cols-2"
  const sectionLayout = "space-y-3 border-t border-foreground/30 pt-5"
  const buttonDecoration = "border-foreground/50 bg-background hover:bg-foreground/10 disabled:cursor-wait disabled:opacity-65"
  const deleteDecoration = "border-red bg-background hover:bg-red/10 disabled:cursor-wait disabled:opacity-65"
  const dialogLayout = "fixed inset-0 m-auto w-[calc(100%-2rem)] max-w-md space-y-4 rounded-xl border border-foreground/40 bg-background p-5 text-foreground backdrop:bg-black/60"
  const passwordNotice = () => notice()?.action === "password" ? notice() : undefined
  const deletionNotice = () => notice()?.action !== "password" ? notice() : undefined

  onCleanup(() => {
    if (dialogNotifications) dismiss(dialogNotifications)
  })

  function showError(action: AccountAction, message: string) {
    notify({ message, severity: "error" }, action === "schedule" ? dialogNotifications : undefined)
  }

  async function submit(action: AccountAction) {
    if (inFlight) return
    inFlight = true
    setPending(action)
    setNotice(undefined)
    dismiss()
    try {
      const result = await updateAccount(action)
      if (!result.ok) {
        const message = result.status === 401
          ? "Your session expired. Sign in again and retry."
          : actionMessages[action].error
        showError(action, message)
        return
      }

      if (action === "schedule") {
        confirmation.close()
        setDeletionDate(result.deletionScheduledFor ?? null)
        deletionHeading.focus()
      } else if (action === "cancel") {
        setDeletionDate(null)
        deletionHeading.focus()
      }
      setNotice({ action, message: actionMessages[action].success })
    } catch {
      showError(action, actionMessages[action].error)
    } finally {
      setPending(undefined)
      inFlight = false
    }
  }

  return (
    <>
      <dl class={profileLayout}>
        <div>
          <dt class="text-sm text-foreground/80">Username</dt>
          <dd>{props.account.username}</dd>
        </div>
        <div>
          <dt class="text-sm text-foreground/80">Email</dt>
          <dd>{props.account.email}</dd>
        </div>
      </dl>
      <LanguageSetting account={props.account} />

      <section aria-labelledby="account-password" class={sectionLayout}>
        <h2 id="account-password" class="text-xl font-semibold">Change password</h2>
        <p>We’ll email you a link to set a new password.</p>
        <Button decoration={buttonDecoration} disabled={Boolean(pending())} onClick={() => void submit("password")}>
          {pending() === "password" ? "Sending…" : "Send password change link"}
        </Button>
        <Show when={passwordNotice()}>
          {feedback => <p role="status">{feedback().message}</p>}
        </Show>
      </section>

      <section aria-labelledby="account-deletion" class={sectionLayout}>
        <h2 id="account-deletion" ref={deletionHeading} tabindex="-1" class="text-xl font-semibold">Delete account</h2>
        <Show when={deletionDate()} keyed fallback={
          <>
            <p>Deletion is permanent. You can cancel the request during the 30-day waiting period.</p>
            <Button decoration={deleteDecoration} disabled={Boolean(pending())} onClick={() => confirmation.showModal()}>
              Delete account
            </Button>
          </>
        }>
          {date => (
            <>
              <p>Your account is scheduled for deletion on or after <time datetime={date}>{deletionDateFormat.format(new Date(date))}</time> (UTC).</p>
              <Button decoration={buttonDecoration} disabled={Boolean(pending())} onClick={() => void submit("cancel")}>
                {pending() === "cancel" ? "Canceling…" : "Cancel deletion"}
              </Button>
            </>
          )}
        </Show>
        <Show when={deletionNotice()}>
          {feedback => <p role="status">{feedback().message}</p>}
        </Show>
      </section>

      <dialog ref={confirmation} class={dialogLayout} aria-labelledby="confirm-account-deletion" aria-describedby="account-deletion-details"
        onClose={() => dismiss(dialogNotifications)}
        onCancel={event => { if (inFlight) event.preventDefault() }}>
        <h2 id="confirm-account-deletion" class="text-xl font-semibold">Schedule account deletion?</h2>
        <p id="account-deletion-details">Your account and recipes will be permanently deleted after 30 days. You can cancel from My Account before then.</p>
        <div ref={dialogNotifications} class="empty:hidden" />
        <div class="flex flex-wrap justify-end gap-2">
          <Button autofocus decoration={buttonDecoration} disabled={Boolean(pending())} onClick={() => confirmation.close()}>
            Keep account
          </Button>
          <Button decoration={deleteDecoration} disabled={Boolean(pending())} onClick={() => void submit("schedule")}>
            {pending() === "schedule" ? "Scheduling…" : "Schedule deletion"}
          </Button>
        </div>
      </dialog>
    </>
  )
}

function LanguageSetting(props: { account: User }) {
  const [language, setLanguage] = createSignal(() => props.account.preferredLanguage ?? "")
  const [saving, setSaving] = createSignal(false)
  const { notify } = useContext(NotificationContext)

  async function save(next: string) {
    const previous = language()
    setLanguage(next)
    setSaving(true)
    try {
      if (!await updateLanguage(next || null)) throw new Error()
      notify({ message: "Language saved.", severity: "info", miliseconds: 3000 })
    } catch {
      setLanguage(previous)
      notify({ message: "Could not save your language.", severity: "error" })
    } finally {
      setSaving(false)
    }
  }

  return (
    <label class="grid gap-2">
      Preferred content language
      <LanguagePicker
        class="min-h-11 w-full rounded-md border border-foreground/50 bg-background px-3"
        value={language()}
        emptyLabel={`Automatic (${props.account.browserLanguage})`}
        disabled={saving()}
        onChange={save}
      />
    </label>
  )
}
