import { createSignal, flush, useContext } from "solid-js"
import { NotificationContext } from "../shared/notification-context/notificationContext"
import { submitAuth, type AuthRequest } from "./submitAuth"

type AuthOperation = "submit" | "resend" | "google"
type AuthMode = "login" | "register" | "verify" | "forgot"

export interface AuthOptions {
  resetToken?: string
  initialMode?: "register"
}

export function createAuthFlow(props: AuthOptions, focusHeading: () => void) {
  const { notify, dismiss } = useContext(NotificationContext)
  const [mode, setMode] = createSignal<AuthMode>(() => props.initialMode ?? "login")
  const screen = () => props.resetToken === undefined ? mode() : "reset"
  const [email, setEmail] = createSignal("")
  const [pending, setPending] = createSignal<AuthOperation>()
  const [error, setError] = createSignal("")
  const [status, setStatus] = createSignal("")
  let committing = false

  function clearFeedback() {
    setError("")
    dismiss()
    setStatus("")
  }

  function changeMode(next: AuthMode) {
    setMode(next)
    clearFeedback()
    flush()
    focusHeading()
  }

  async function send(request: AuthRequest, operation: AuthOperation = "submit") {
    if (committing) return
    committing = true
    setPending(operation)
    clearFeedback()

    try {
      const result = await submitAuth(request)
      switch (result.kind) {
        case "error":
          notify({ message: result.message, severity: "error" })
          break
        case "signed-in":
          window.location.assign("/recipes")
          break
        case "password-reset":
          window.location.replace("/auth")
          break
        case "google-redirect":
          window.location.assign(result.url)
          break
        case "verification":
          if (request.kind !== "register" && request.kind !== "login") break
          setEmail(request.email)
          changeMode("verify")
          if (result.emailSent === false) notify({ message: "We couldn’t send your code. Request a new one below.", severity: "error" })
          break
        case "resent":
          setStatus("Check your inbox and use the latest code.")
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
    void send({ kind: "verify-email", email: email(), code })
  }

  function resendCode() {
    void send({ kind: "verify-email/resend", email: email() }, "resend")
  }

  function submitNewPassword(newPassword: string) {
    const token = props.resetToken
    if (token) void send({ kind: "password-reset/confirm", token, newPassword })
  }

  return {
    mode, screen, email, setEmail, pending, error, setError, status,
    changeMode, send, submitCode, resendCode, submitNewPassword,
  }
}
