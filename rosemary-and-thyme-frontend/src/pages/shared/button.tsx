import type { JSX } from "@solidjs/web"
import { omit } from "solid-js"

const addButtonLayout = "inline-flex min-h-11 items-center gap-2 px-3 py-1"
const squareButtonLayout = "grid size-11 shrink-0 place-items-center text-2xl leading-none"
const baseButtonLayout = "cursor-pointer rounded-md border text-shadow-none focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-foreground"

/**
 * Renders a native button with shared layout and caller-supplied decoration.
 * @param {string} [props.decoration] - Tailwind classes for the button's appearance.
 * @param {boolean} [props.square] - Uses a square layout for compact controls.
 * @param {JSX.Element} props.children - Button contents.
 */
export default function Button(
  props: Omit<JSX.ButtonHTMLAttributes<HTMLButtonElement>, "class" | "children"> & {
    decoration?: string
    square?: boolean
    class?: string
    children: JSX.Element
  },
) {
  const buttonProps = omit(props, "decoration", "square", "class", "children", "type")

  return (
    <button
      {...buttonProps}
      type={props.type ?? "button"}
      class={[baseButtonLayout, props.square ? squareButtonLayout : addButtonLayout, props.decoration, props.class]}
    >
      {props.children}
    </button>
  )
}
