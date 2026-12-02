import { onCleanup, onSettled, ParentProps, Show } from "solid-js";



/**
 * Renders the shared error layout.
 *
 * @param props - Title, optional HTTP status, and child content.
 * @returns The error page JSX.
 */
export default function ErrorPage(props: { status?: number, title: string } & ParentProps) {
  onSettled(() => console.debug("ErrorPage mounted"))
  onCleanup(() => console.debug("ErrorPage disposed"))

  return (
    <section>
      <Show when={props.status !== undefined}>
        <p>{props.status}</p>
      </Show>
      <h1>{props.title}</h1>
      {props.children}
    </section>
  )
}
