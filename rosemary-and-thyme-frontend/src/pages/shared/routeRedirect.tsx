import { useNavigate } from "@solidjs/router"
import { isServer } from "@solidjs/web"
import { createRenderEffect, onSettled } from "solid-js"

/** Replaces the current route and provides a link while navigation settles. */
export default function RouteRedirect(props: { href: string; label: string }) {
  const navigate = useNavigate()
  const linkLayout = "inline-flex min-h-11 items-center px-4 underline underline-offset-4"

  if (isServer) {
    createRenderEffect(() => props.href, href => navigate(href, { replace: true }))
  } else {
    onSettled(() => { navigate(props.href, { replace: true }) })
  }

  return <a href={props.href} class={linkLayout}>{props.label}</a>
}
