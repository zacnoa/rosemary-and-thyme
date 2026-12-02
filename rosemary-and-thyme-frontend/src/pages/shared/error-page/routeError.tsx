import { createMemo, Match, Switch } from "solid-js"
import ErrorPage from "./errorPage"
import { paths } from "../../../router"

export class HttpError extends Error {
  /**
   * Creates an error that carries an HTTP status.
   *
   * @param status - HTTP response status.
   */
  constructor(public readonly status: number) {
    super(`Request failed with HTTP ${status}`)
    this.name = "HttpError"
  }
}



/**
 * Selects an error view based on the HTTP status.
 *
 * @param props - Caught error and error boundary reset callback.
 * @returns The matching error view, if any.
 */
export default function RouteError(props: { error: unknown, reset: () => void }) {

  const status = createMemo(() => {
    const error = props.error
    return error instanceof HttpError ? error.status : undefined
  })


  return (
    <>
      <Switch>
        <Match when={status() === 404}>
          <ErrorPage status={status()} title={"Recipe is not found"}>
            <p>This is not the recipe you are looking for</p>
            <p>Check if the address is correct</p>
            <a href={paths}>Back to main page</a>
          </ErrorPage>
        </Match>
      </Switch>
    </>
  )
}
