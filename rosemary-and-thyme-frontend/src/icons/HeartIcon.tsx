/**
 * Renders a decorative heart outline or a filled red heart when selected.
 *
 * @param {object} props - Component props.
 * @param {boolean} [props.filled] - Uses a red fill and stroke when true.
 */
export default function HeartIcon(props: { filled?: boolean }) {
  return (
    <svg
      aria-hidden="true"
      class={["size-[calc(1em+3px)] shrink-0", props.filled && "text-red"]}
      viewBox="0 0 24 24"
      fill={props.filled ? "currentColor" : "none"}
      stroke="currentColor"
      stroke-width="2"
      stroke-linecap="round"
      stroke-linejoin="round"
    >
      <path d="M12 20 4.7 13a4.8 4.8 0 0 1 6.8-6.8l.5.5.5-.5a4.8 4.8 0 0 1 6.8 6.8Z" />
    </svg>
  )
}
