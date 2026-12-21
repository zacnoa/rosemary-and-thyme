import { Show } from "solid-js"
import Button from "../button"
import ErrorPage from "./errorPage"

export type ErrorWithStatus = { status: number }

/** Displays a route failure in place and lets the error boundary retry loading. */
export default function RouteError(props: {
  error: unknown
  reset: () => void
  title?: string
  notFoundTitle?: string
}) {
  const status = () => {
    const value = (props.error as Partial<ErrorWithStatus> | null | undefined)?.status
    return typeof value === "number" ? value : undefined
  }
  const linkLayout = "inline-flex min-h-11 items-center underline underline-offset-4"
  const retryDecoration = "border-orange bg-background hover:bg-orange/10"

  return (
    <Show when={status() === 404} fallback={
      <ErrorPage status={status()} title={props.title ?? "Something went wrong"}>
        <Button decoration={retryDecoration} onClick={() => props.reset()}>Try again</Button>
      </ErrorPage>
    }>
      <ErrorPage status={404} title={props.notFoundTitle ?? "Page not found"}>
        <p>Check that the address is correct.</p>
        <a href="/" class={linkLayout}>Back to main page</a>
      </ErrorPage>
    </Show>
  )
}
