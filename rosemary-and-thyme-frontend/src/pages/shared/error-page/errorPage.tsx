import { Show, type ParentProps } from "solid-js"

/** Renders the shared error layout with an optional HTTP status. */
export default function ErrorPage(props: ParentProps<{ status?: number; title: string }>) {
  const errorLayout = "mx-auto w-full max-w-2xl space-y-3 px-4 py-8 sm:px-6 sm:py-12"

  return (
    <section class={errorLayout} aria-label={props.title}>
      <Show when={props.status !== undefined}>
        <p class="text-sm">{props.status}</p>
      </Show>
      <h1 class="text-3xl font-semibold">{props.title}</h1>
      {props.children}
    </section>
  )
}
