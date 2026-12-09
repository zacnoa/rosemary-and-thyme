import type { StartRequestEvent } from "@solidjs/vite-plugin"
import { getRequestEvent } from "@solidjs/web"
import { env } from "node:process"

export type AuthRequest =
  | { kind: "login"; email: string; password: string }
  | { kind: "google" }
  | { kind: "register"; email: string; password: string; username: string }
  | { kind: "verify-email"; verificationId: string; code: string }
  | { kind: "verify-email/resend"; verificationId: string }
  | { kind: "password-reset/request"; email: string }
  | { kind: "password-reset/confirm"; token: string; newPassword: string }

type AuthResult =
  | { kind: "signed-in" }
  | { kind: "google-redirect"; url: string }
  | { kind: "verification"; verificationId: string; emailSent: boolean }
  | { kind: "resent" }
  | { kind: "reset-requested" }
  | { kind: "error"; message: string }

/**
 * Handles an auth operation through the Kotlin API.
 * For Google sign-in, returns the Kotlin route URL for the browser to open.
 */
export async function submitAuth(request: AuthRequest): Promise<AuthResult> {
  "use server"

  const { kind, ...body } = request
  const genericError = { kind: "error", message: "We couldn’t complete that request. Try again in a moment." } as const

  if (kind === "google") {
    const apiUrl = env.API_URL
    if (!apiUrl || !URL.canParse("/auth/google", apiUrl)) {
      return { kind: "error", message: "Google sign-in is currently unavailable." }
    }
    return { kind: "google-redirect", url: new URL("/auth/google", apiUrl).href }
  }

  if (
    kind !== "login" && kind !== "register" &&
    kind !== "verify-email" && kind !== "verify-email/resend" &&
    kind !== "password-reset/request" && kind !== "password-reset/confirm"
  ) {
    return genericError
  }

  try {
    const event = getRequestEvent() as StartRequestEvent | undefined
    if (!event) return genericError

    const cookie = event.request.headers.get("cookie")
    const response = await fetch(new URL(`/auth/${kind}`, env.API_URL), {
      method: "POST",
      headers: { "content-type": "application/json", ...(cookie ? { cookie } : {}) },
      body: JSON.stringify(body),
      redirect: "error",
      signal: AbortSignal.timeout(15_000),
    })

    if (!response.ok) {
      if (kind === "login" && response.status === 401) {
        return { kind: "error", message: "Check your email address and password, then try again." }
      }
      if (kind === "login" && response.status === 403) {
        return { kind: "error", message: "Verify your email address before signing in." }
      }
      if (kind === "register" && response.status === 409) {
        return { kind: "error", message: "That username or email address is already in use." }
      }
      if (kind === "verify-email" && response.status === 400) {
        return { kind: "error", message: "That code is incorrect or has expired. Check it or request a new one." }
      }
      if (kind === "password-reset/confirm" && response.status === 400) {
        return { kind: "error", message: "This reset link is invalid or has expired. Request a new link from the sign-in page." }
      }
      return genericError
    }

    if (kind === "register") {
      const result = await response.json() as { verificationId?: unknown; emailSent?: unknown }
      if (typeof result.verificationId !== "string" || typeof result.emailSent !== "boolean") {
        return genericError
      }
      return { kind: "verification", verificationId: result.verificationId, emailSent: result.emailSent }
    }
    if (kind === "verify-email/resend") return { kind: "resent" }
    if (kind === "password-reset/request") return { kind: "reset-requested" }

    const cookies = response.headers.getSetCookie()
    if (cookies.length === 0) return genericError
    for (const sessionCookie of cookies) event.response.headers.append("set-cookie", sessionCookie)
    return { kind: "signed-in" }
  } catch {
    return genericError
  }
}
