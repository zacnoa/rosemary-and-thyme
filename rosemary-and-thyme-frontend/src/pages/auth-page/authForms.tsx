import { createSignal, Show } from "solid-js"
import Button from "../shared/button"
import { authSecondaryButtonDecoration } from "./styles/authFormStyles"
import type { AuthRequest } from "./submitAuth"

const inputLayout = "block min-h-12 w-full rounded-md border border-foreground/45 bg-background px-3 text-base focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-foreground"
const submitDecoration = "w-full justify-center border-transparent bg-green font-semibold text-[#161f17] hover:bg-green/85 active:bg-green/75 disabled:cursor-wait disabled:opacity-65"

function AuthEmailField(props: { email: string; setEmail: (email: string) => void }) {
  return (
    <label for="auth-email" class="block space-y-1.5">
      <span>Email address</span>
      <input
        id="auth-email"
        name="email"
        type="email"
        value={props.email}
        onInput={(event) => props.setEmail(event.currentTarget.value)}
        autocomplete="email"
        required
        class={inputLayout}
      />
    </label>
  )
}

/**
 * Collects credentials for sign-in or registration and delegates submission to the parent.
 * Registration requires a username and reports a missing username through showError.
 */
export function AuthCredentialsForm(props: {
  mode: "login" | "register"
  email: string
  setEmail: (email: string) => void
  pending: boolean
  submitting: boolean
  submit: (request: Extract<AuthRequest, { kind: "login" | "register" }>) => void
  showError: (message: string) => void
  openForgot?: () => void
}) {
  const [showPassword, setShowPassword] = createSignal(false)

  function submit(event: SubmitEvent & { currentTarget: HTMLFormElement }) {
    event.preventDefault()
    const fields = new FormData(event.currentTarget)
    const email = String(fields.get("email") ?? "").trim()
    const password = String(fields.get("password") ?? "")
    if (props.mode === "login") {
      props.submit({ kind: "login", email, password })
      return
    }

    const username = String(fields.get("username") ?? "").trim()
    if (!username) {
      props.showError("Enter a username.")
      return
    }
    props.submit({ kind: "register", email, password, username })
  }

  return (
    <form method="post" class="space-y-5" onSubmit={submit}>
      <fieldset disabled={props.pending} class="min-w-0 space-y-4">
        <AuthEmailField email={props.email} setEmail={props.setEmail} />
        <Show when={props.mode === "register"}>
          <label for="auth-username" class="block space-y-1.5">
            <span>Username</span>
            <input id="auth-username" name="username" autocomplete="username" required class={inputLayout} />
          </label>
        </Show>

        <div class="space-y-1.5">
          <label for="auth-password" class="block">Password</label>
          <div class="relative">
            <input
              id="auth-password"
              name="password"
              type={showPassword() ? "text" : "password"}
              autocomplete={props.mode === "login" ? "current-password" : "new-password"}
              required
              class={[inputLayout, "pr-20"]}
            />
            <Button
              decoration={authSecondaryButtonDecoration}
              class="absolute inset-y-0.5 right-1 min-w-16"
              aria-label={showPassword() ? "Hide password" : "Show password"}
              aria-controls="auth-password"
              onClick={() => setShowPassword(!showPassword())}
            >
              {showPassword() ? "Hide" : "Show"}
            </Button>
          </div>
          <Show when={props.openForgot}>
            <div class="flex justify-end">
              <Button decoration={authSecondaryButtonDecoration} onClick={() => props.openForgot?.()}>
                Forgot password?
              </Button>
            </div>
          </Show>
        </div>
      </fieldset>

      <Button type="submit" decoration={submitDecoration} disabled={props.pending}>
        {props.mode === "login"
          ? props.submitting ? "Signing in…" : "Sign in"
          : props.submitting ? "Creating account…" : "Create account"}
      </Button>
      <Show when={props.mode === "register"}>
        <p class="text-sm">Read our <a href="/privacy-policy" class="underline underline-offset-4">Privacy Policy</a> to learn how we handle your data.</p>
      </Show>
    </form>
  )
}

/** Submits the account email for a password reset link. */
export function AuthResetRequestForm(props: {
  email: string
  setEmail: (email: string) => void
  pending: boolean
  submit: (email: string) => void
}) {
  function submit(event: SubmitEvent & { currentTarget: HTMLFormElement }) {
    event.preventDefault()
    const email = String(new FormData(event.currentTarget).get("email") ?? "").trim()
    props.submit(email)
  }

  return (
    <form method="post" class="space-y-5" onSubmit={submit}>
      <fieldset disabled={props.pending} class="min-w-0">
        <AuthEmailField email={props.email} setEmail={props.setEmail} />
      </fieldset>
      <Button type="submit" decoration={submitDecoration} disabled={props.pending}>
        {props.pending ? "Sending…" : "Send reset link"}
      </Button>
    </form>
  )
}

/** Collects the verification code for the challenge held by the parent. */
export function AuthVerificationForm(props: {
  pending: boolean
  verifying: boolean
  submit: (code: string) => void
}) {
  function submit(event: SubmitEvent & { currentTarget: HTMLFormElement }) {
    event.preventDefault()
    props.submit(String(new FormData(event.currentTarget).get("code") ?? ""))
  }

  return (
    <form method="post" class="space-y-5" onSubmit={submit}>
      <label for="auth-code" class="block space-y-1.5">
        <span>Verification code</span>
        <input
          id="auth-code"
          name="code"
          inputmode="numeric"
          autocomplete="one-time-code"
          pattern="[0-9]{6}"
          title="Six digits"
          maxlength={6}
          required
          disabled={props.pending}
          class={[inputLayout, "tabular-nums tracking-widest"]}
        />
      </label>
      <Button type="submit" decoration={submitDecoration} disabled={props.pending}>
        {props.verifying ? "Verifying…" : "Verify email"}
      </Button>
    </form>
  )
}

/** Collects a replacement password for the reset token held by the parent. */
export function AuthNewPasswordForm(props: {
  pending: boolean
  submit: (password: string) => void
  showError: (message: string) => void
}) {
  function submit(event: SubmitEvent & { currentTarget: HTMLFormElement }) {
    event.preventDefault()
    const password = String(new FormData(event.currentTarget).get("newPassword") ?? "")
    if (!password.trim()) {
      props.showError("Enter a new password.")
      return
    }
    props.submit(password)
  }

  return (
    <form method="post" class="space-y-5" onSubmit={submit}>
      <label for="auth-new-password" class="block space-y-1.5">
        <span>New password</span>
        <input
          id="auth-new-password"
          name="newPassword"
          type="password"
          autocomplete="new-password"
          maxlength={1024}
          required
          disabled={props.pending}
          class={inputLayout}
        />
      </label>
      <Button type="submit" decoration={submitDecoration} disabled={props.pending}>
        {props.pending ? "Saving password…" : "Save new password"}
      </Button>
    </form>
  )
}
