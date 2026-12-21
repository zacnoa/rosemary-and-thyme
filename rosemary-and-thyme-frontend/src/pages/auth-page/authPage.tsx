import { createSignal, flush, Match, onSettled, Show, Switch, useContext } from "solid-js"
import Button from "../shared/button"
import { NotificationContext } from "../shared/notification-context/notificationContext"
import { AuthCredentialsForm, AuthNewPasswordForm, AuthResetRequestForm, AuthVerificationForm } from "./authForms"
import styles from "./authPage.module.css"
import { authSecondaryButtonDecoration } from "./styles/authFormStyles"
import { submitAuth, type AuthRequest } from "./submitAuth"

const verificationStorageKey = "rosemary-and-thyme:email-verification"
type AuthOperation = "submit" | "resend" | "google"
type AuthMode = "login" | "register" | "verify" | "forgot"

const authHeadings = {
  login: "Sign in",
  register: "Create an account",
  verify: "Verify your email",
  forgot: "Reset your password",
  reset: "Set a new password",
}

/**
 * Coordinates sign-in, registration, email verification, and password reset forms.
 * Stores the verification challenge in session storage so it can survive a reload.
 *
 * @param props.initialMode - Opens registration for the cookbook sign-up link.
 * @param props.resetToken - Token supplied by the reset route. An empty string shows a missing-token message.
 */
export default function AuthPage(props: { resetToken?: string; initialMode?: "register" }) {
  const { notify, dismiss } = useContext(NotificationContext)
  const [mode, setMode] = createSignal<AuthMode>(() => props.initialMode ?? "login")
  const screen = () => props.resetToken === undefined ? mode() : "reset"
  const [email, setEmail] = createSignal("")
  const [verification, setVerification] = createSignal<{ id: string; email: string }>()
  const [pending, setPending] = createSignal<AuthOperation>()
  const [error, setError] = createSignal("")
  const [status, setStatus] = createSignal("")
  let heading!: HTMLHeadingElement
  let committing = false

  const linkStyle = "inline-flex min-h-11 items-center rounded-sm text-lg font-semibold text-light-orange underline decoration-light-orange/60 underline-offset-4 hover:decoration-current focus-visible:outline-2 focus-visible:outline-offset-4 md:text-xl"

  onSettled(() => {
    if (props.resetToken !== undefined) return
    try {
      const saved = JSON.parse(sessionStorage.getItem(verificationStorageKey) ?? "null")
      if (typeof saved?.id === "string" && typeof saved.email === "string") {
        setVerification({ id: saved.id, email: saved.email })
        setEmail(saved.email)
        setMode("verify")
      }
    } catch {
      // The verification challenge can still be used in the active page.
    }
  })

  function changeMode(next: AuthMode) {
    setMode(next)
    setError("")
    dismiss()
    setStatus("")
    flush()
    heading.focus()
  }

  function rememberVerification(next?: { id: string; email: string }) {
    setVerification(next)
    try {
      if (next) sessionStorage.setItem(verificationStorageKey, JSON.stringify(next))
      else sessionStorage.removeItem(verificationStorageKey)
    } catch {
      // The current page also holds the challenge in memory.
    }
  }

  async function send(request: AuthRequest, operation: AuthOperation = "submit") {
    if (committing) return
    committing = true
    setPending(operation)
    setError("")
    dismiss()
    setStatus("")

    try {
      const result = await submitAuth(request)
      switch (result.kind) {
        case "error":
          notify({ message: result.message, severity: "error" })
          break
        case "signed-in":
          rememberVerification()
          if (request.kind === "password-reset/confirm") window.location.replace("/recipes")
          else window.location.assign("/recipes")
          break
        case "google-redirect":
          window.location.assign(result.url)
          break
        case "verification":
          if (request.kind !== "register") break
          rememberVerification({ id: result.verificationId, email: request.email })
          setEmail(request.email)
          changeMode("verify")
          if (!result.emailSent) notify({ message: "We couldn’t send your code. Request a new one below.", severity: "error" })
          break
        case "resent":
          setStatus("A new code is on its way. Use the latest email.")
          break
        case "reset-requested":
          setStatus("If an account exists for that email address, we’ll send a reset link.")
          break
      }
    } catch {
      notify({ message: "We couldn’t complete that request. Try again in a moment.", severity: "error" })
    } finally {
      committing = false
      setPending(undefined)
    }
  }

  function submitCode(code: string) {
    const challenge = verification()
    if (challenge) void send({ kind: "verify-email", verificationId: challenge.id, code })
  }

  function resendCode() {
    const challenge = verification()
    if (challenge) void send({ kind: "verify-email/resend", verificationId: challenge.id }, "resend")
  }

  function submitNewPassword(newPassword: string) {
    const token = props.resetToken
    if (token) void send({ kind: "password-reset/confirm", token, newPassword })
  }

  return (
    <main class="min-h-dvh bg-background md:grid md:grid-cols-[minmax(0,2fr)_minmax(0,3fr)]">
      <header class="flex flex-col items-start justify-between bg-background bg-x-pattern-sm px-5 pt-4 pb-6 [container-type:inline-size] sm:pb-4 md:min-h-dvh md:gap-10 md:border-r md:border-foreground/20 md:bg-x-pattern md:px-10 md:py-12 lg:px-16">
        <a href="/" class="inline-flex min-h-11 items-center rounded-sm pr-3 text-base focus-visible:outline-2 focus-visible:outline-offset-4 md:min-h-0 md:py-2 md:text-2xl">
          Rosemary &amp; Thyme
        </a>
        <p class="hidden max-w-[10ch] py-3 text-5xl leading-[1.05] tracking-tight text-foreground2 md:block lg:text-6xl">
          Your recipe notebook.
        </p>
        <a href="/recipes" class={[linkStyle, styles.browseLink]}>
          Browse recipes
        </a>
      </header>

      <section class="grid min-w-0 items-center bg-background px-5 py-10 sm:px-10 md:py-12" aria-labelledby="auth-heading">
        <div class="mx-auto w-full max-w-[26rem]">
          <h1 id="auth-heading" ref={heading} tabindex={-1} class="text-4xl leading-tight tracking-tight text-foreground2">
            {authHeadings[screen()]}
          </h1>
          <p class="mt-2 mb-7 text-foreground3 wrap-anywhere">
            <Switch>
              <Match when={screen() === "verify"}>Use the six-digit code for <strong class="text-foreground2">{verification()?.email}</strong>.</Match>
              <Match when={screen() === "login"}>Open your personal recipe collection.</Match>
              <Match when={screen() === "register"}>Start your own recipe collection.</Match>
              <Match when={screen() === "forgot"}>Enter your account email to request a reset link.</Match>
              <Match when={props.resetToken}>Choose a new password for your account.</Match>
              <Match when={screen() === "reset"}>This reset link is missing a token. Request a new link from the sign-in page.</Match>
            </Switch>
          </p>

          <Switch>
            <Match when={screen() === "login"}>
              <AuthCredentialsForm
                mode="login"
                email={email()}
                setEmail={setEmail}
                pending={Boolean(pending())}
                submitting={pending() === "submit"}
                submit={send}
                showError={setError}
                openForgot={() => changeMode("forgot")}
              />
            </Match>
            <Match when={screen() === "register"}>
              <AuthCredentialsForm
                mode="register"
                email={email()}
                setEmail={setEmail}
                pending={Boolean(pending())}
                submitting={pending() === "submit"}
                submit={send}
                showError={setError}
              />
            </Match>
            <Match when={screen() === "forgot"}>
              <AuthResetRequestForm
                email={email()}
                setEmail={setEmail}
                pending={Boolean(pending())}
                submit={(email) => void send({ kind: "password-reset/request", email })}
              />
            </Match>
            <Match when={screen() === "verify"}>
              <AuthVerificationForm pending={Boolean(pending())} verifying={pending() === "submit"} submit={submitCode} />
            </Match>
            <Match when={screen() === "reset" && props.resetToken}>
              <AuthNewPasswordForm pending={Boolean(pending())} submit={submitNewPassword} showError={setError} />
            </Match>
          </Switch>

          <Show when={error()}>
            <p role="alert" class="mt-4 rounded-md border border-red bg-red/10 px-3 py-2">{error()}</p>
          </Show>
          <Show when={status()}>
            <p role="status" class="mt-4 rounded-md border border-green bg-green/10 px-3 py-2">{status()}</p>
          </Show>

          <Show when={screen() === "login"}>
            <Button
              class="mt-3"
              decoration="w-full justify-center gap-2.5 border-[#747775] bg-white font-[Arial,sans-serif] text-sm font-medium text-[#1f1f1f] hover:bg-[#f2f2f2] disabled:cursor-wait disabled:opacity-65"
              disabled={Boolean(pending())}
              onClick={() => void send({ kind: "google" }, "google")}
            >
              <img src="/google-g.png" alt="" width={18} height={18} class="size-[18px] object-contain" />
              {pending() === "google" ? "Opening Google…" : "Sign in with Google"}
            </Button>
          </Show>

          <div class="mt-6 flex flex-wrap items-center gap-x-1 border-t border-foreground/20 pt-3 text-sm text-foreground3">
            <Switch>
              <Match when={screen() === "login" || screen() === "register"}>
                <span>{mode() === "login" ? "New here?" : "Already have an account?"}</span>
                <Button decoration={authSecondaryButtonDecoration} onClick={() => changeMode(mode() === "login" ? "register" : "login")} disabled={Boolean(pending())}>
                  {mode() === "login" ? "Create an account" : "Sign in"}
                </Button>
              </Match>
              <Match when={screen() === "verify"}>
                <span>Need another code?</span>
                <Button decoration={authSecondaryButtonDecoration} onClick={resendCode} disabled={Boolean(pending())}>
                  {pending() === "resend" ? "Sending…" : "Resend code"}
                </Button>
              </Match>
              <Match when={screen() === "forgot"}>
                <Button decoration={authSecondaryButtonDecoration} onClick={() => changeMode("login")} disabled={Boolean(pending())}>
                  Back to sign in
                </Button>
              </Match>
              <Match when={screen() === "reset"}>
                <a href="/auth" class="inline-flex min-h-11 items-center rounded-sm px-2 underline underline-offset-4 focus-visible:outline-2 focus-visible:outline-offset-2">
                  Back to sign in
                </a>
              </Match>
            </Switch>
          </div>
          <Show when={verification() && screen() !== "forgot" && screen() !== "reset"}>
            <Button
              decoration={authSecondaryButtonDecoration}
              class="-ml-2 text-sm"
              onClick={() => changeMode(mode() === "verify" ? "login" : "verify")}
              disabled={Boolean(pending())}
            >
              {mode() === "verify" ? "Back to sign in" : "Resume email verification"}
            </Button>
          </Show>
        </div>
      </section>
    </main>
  )
}
