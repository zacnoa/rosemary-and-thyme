import Button from "../button"
import { buttonDecoration } from "../../recipe-page/recipeStyles"
import { createMemo, Match, Switch } from "solid-js"
import ErrorPage from "./errorPage"
import { paths } from "../../../router"

export type ErrorWithStatus = { status: number }

/**
 * Selects an error view based on the HTTP status.
 * SSR hydration can restore the error as a plain Error, so the view uses its numeric status.
 *
 * @param props - Caught error and error boundary reset callback.
 * @returns The matching error view or a generic error page.
 */
export default function RouteError(props: { error: unknown, reset: () => void }) {
  const status = createMemo<number | undefined>(() => {
    const value = (props.error as Partial<ErrorWithStatus> | null | undefined)?.status
    return typeof value === "number" ? value : undefined
  })

  const genericError = () => (
    <ErrorPage title="Something went wrong">
      <Button decoration={buttonDecoration} onClick={() => props.reset()}>Try again</Button>
    </ErrorPage>
  )

  return (
    <Switch fallback={genericError()}>
      <Match when={status() === undefined}>
        {genericError()}
      </Match>
      <Match when={status() === 404}>
        <ErrorPage status={404} title="Recipe is not found">
          <section>
            <p>This is not the recipe you are looking for</p>
            <p>Check if the address is correct</p>
            <a href={paths}>Back to main page</a>
          </section>
        </ErrorPage>
      </Match>
    </Switch>
  )
}
