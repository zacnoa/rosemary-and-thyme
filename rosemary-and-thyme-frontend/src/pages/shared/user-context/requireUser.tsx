import type { JSX } from "@solidjs/web"
import { Show, useContext } from "solid-js"
import RouteRedirect from "../routeRedirect"
import type { User } from "./getAboutMe"
import { UserContext } from "./userContext"

/** Waits for the session and redirects guests before rendering protected content. */
export default function RequireUser(props: { children: (user: User) => JSX.Element }) {
  const user = useContext(UserContext)

  return (
    <Show when={user()} keyed fallback={<RouteRedirect href="/auth" label="Sign in" />}>
      {account => props.children(account)}
    </Show>
  )
}
