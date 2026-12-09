import { createSignal, flush, onSettled, Show } from "solid-js"
import Button from "../shared/button"
import styles from "./authPage.module.css"
import { submitAuth } from "./submitAuth"

const verificationStorageKey = "rosemary-and-thyme:email-verification"
type AuthOperation = "submit" | "resend" | "google"

export default function AuthPage() {
  const [mode, setMode] = createSignal<"login" | "register" | "verify">("login")
  const [showPassword, setShowPassword] = createSignal(false)
  const [verification, setVerification] = createSignal<{ id: string; email: string }>()
  const [pending, setPending] = createSignal<AuthOperation>()
  const [error, setError] = createSignal("")
  const [status, setStatus] = createSignal("")
  let heading!: HTMLHeadingElement
  let password!: HTMLInputElement
  let committing = false

  const linkStyle = "inline-flex min-h-11 items-center rounded-sm text-lg font-semibold text-light-orange underline decoration-light-orange/60 underline-offset-4 hover:decoration-current focus-visible:outline-2 focus-visible:outline-offset-4 md:text-xl"
  const inputStyle = "block min-h-12 w-full rounded-md border border-foreground/45 bg-background px-3 text-base focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-foreground"
  const primaryStyle = "w-full justify-center border-transparent bg-green font-semibold text-[#161f17] hover:bg-green/85 active:bg-green/75 disabled:cursor-wait disabled:opacity-65"
  const secondaryStyle = "justify-center border-transparent px-2 underline decoration-foreground/50 underline-offset-4 hover:text-foreground2 disabled:opacity-65"

  onSettled(() => {
    try {
      const saved = JSON.parse(sessionStorage.getItem(verificationStorageKey) ?? "null")
      if (typeof saved?.id === "string" && typeof saved.email === "string") {
        setVerification({ id: saved.id, email: saved.email })
        setMode("verify")
      }
    } catch {
      // The verification challenge can still be used in the active page.
    }
  })

  function changeMode(next: "login" | "register" | "verify") {
    if (mode() !== "verify") password.value = ""
    setMode(next)
    setShowPassword(false)
    setError("")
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

  async function send(request: Parameters<typeof submitAuth>[0], operation: AuthOperation) {
    if (committing) return
    committing = true
    setPending(operation)
    setError("")
    setStatus("")

    try {
      const result = await submitAuth(request)
      switch (result.kind) {
        case "error":
          setError(result.message)
          break
        case "signed-in":
          rememberVerification()
          window.location.assign("/recipes")
          break
        case "google-redirect":
          window.location.assign(result.url)
          break
        case "verification":
          if (request.kind !== "register") break
          rememberVerification({ id: result.verificationId, email: request.email })
          changeMode("verify")
          if (!result.emailSent) setError("We couldn’t send your code. Request a new one below.")
          break
        case "resent":
          setStatus("A new code is on its way. Use the latest email.")
          break
      }
    } catch {
      setError("We couldn’t complete that request. Try again in a moment.")
    } finally {
      committing = false
      setPending(undefined)
    }
  }

  function submitCredentials(event: SubmitEvent & { currentTarget: HTMLFormElement }) {
    event.preventDefault()
    const fields = new FormData(event.currentTarget)
    const email = String(fields.get("email") ?? "").trim()
    const passwordValue = String(fields.get("password") ?? "")

    if (mode() === "register") {
      const username = String(fields.get("username") ?? "").trim()
      if (!username) {
        setError("Enter a username.")
        return
      }
      void send({ kind: "register", email, password: passwordValue, username }, "submit")
    } else {
      void send({ kind: "login", email, password: passwordValue }, "submit")
    }
  }

  function submitCode(event: SubmitEvent & { currentTarget: HTMLFormElement }) {
    event.preventDefault()
    const challenge = verification()
    if (!challenge) return
    const code = String(new FormData(event.currentTarget).get("code") ?? "")
    void send({ kind: "verify-email", verificationId: challenge.id, code }, "submit")
  }

  function resendCode() {
    const challenge = verification()
    if (challenge) void send({ kind: "verify-email/resend", verificationId: challenge.id }, "resend")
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
            {mode() === "verify" ? "Verify your email" : mode() === "login" ? "Sign in" : "Create an account"}
          </h1>
          <p class="mt-2 mb-7 text-foreground3 wrap-anywhere">
            {mode() === "verify"
              ? <>Use the six-digit code for <strong class="text-foreground2">{verification()?.email}</strong>.</>
              : mode() === "login"
                ? "Open your personal recipe collection."
                : "Start your own recipe collection."}
          </p>

          <Show when={mode() === "verify"} fallback={
            <form method="post" class="space-y-5" onSubmit={submitCredentials}>
              <fieldset disabled={Boolean(pending())} class="min-w-0 space-y-4">
                <label for="auth-email" class="block space-y-1.5">
                  <span>Email address</span>
                  <input id="auth-email" name="email" type="email" defaultValue={verification()?.email ?? ""} autocomplete="email" required class={inputStyle} />
                </label>

                <Show when={mode() === "register"}>
                  <label for="auth-username" class="block space-y-1.5">
                    <span>Username</span>
                    <input id="auth-username" name="username" autocomplete="username" required class={inputStyle} />
                  </label>
                </Show>

                <div class="space-y-1.5">
                  <label for="auth-password" class="block">Password</label>
                  <div class="relative">
                    <input
                      id="auth-password"
                      ref={password}
                      name="password"
                      type={showPassword() ? "text" : "password"}
                      autocomplete={mode() === "login" ? "current-password" : "new-password"}
                      required
                      class={[inputStyle, "pr-20"]}
                    />
                    <Button
                      decoration={secondaryStyle}
                      class="absolute inset-y-0.5 right-1 min-w-16"
                      aria-label={showPassword() ? "Hide password" : "Show password"}
                      aria-controls="auth-password"
                      onClick={() => setShowPassword(!showPassword())}
                    >
                      {showPassword() ? "Hide" : "Show"}
                    </Button>
                  </div>
                </div>
              </fieldset>

              <Button type="submit" decoration={primaryStyle} disabled={Boolean(pending())}>
                {mode() === "login"
                  ? pending() === "submit" ? "Signing in…" : "Sign in"
                  : pending() ? "Creating account…" : "Create account"}
              </Button>
            </form>
          }>
            <form method="post" class="space-y-5" onSubmit={submitCode}>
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
                  disabled={Boolean(pending())}
                  class={[inputStyle, "tabular-nums tracking-widest"]}
                />
              </label>
              <Button type="submit" decoration={primaryStyle} disabled={Boolean(pending())}>
                {pending() === "submit" ? "Verifying…" : "Verify email"}
              </Button>
            </form>
          </Show>

          <Show when={error()}>
            <p role="alert" class="mt-4 rounded-md border border-red bg-red/10 px-3 py-2">{error()}</p>
          </Show>
          <Show when={status()}>
            <p role="status" class="mt-4 rounded-md border border-green bg-green/10 px-3 py-2">{status()}</p>
          </Show>

          <Show when={mode() === "login"}>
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
            <Show when={mode() === "verify"} fallback={
              <>
                <span>{mode() === "login" ? "New here?" : "Already have an account?"}</span>
                <Button decoration={secondaryStyle} onClick={() => changeMode(mode() === "login" ? "register" : "login")} disabled={Boolean(pending())}>
                  {mode() === "login" ? "Create an account" : "Sign in"}
                </Button>
              </>
            }>
              <span>Need another code?</span>
              <Button decoration={secondaryStyle} onClick={resendCode} disabled={Boolean(pending())}>
                {pending() === "resend" ? "Sending…" : "Resend code"}
              </Button>
            </Show>
          </div>
          <Show when={verification()}>
            <Button
              decoration={secondaryStyle}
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
