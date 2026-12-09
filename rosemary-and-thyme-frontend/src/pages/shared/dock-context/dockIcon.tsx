/** Draws a decorative dock icon on the shared 24px grid. */
export default function DockIcon(props: { path: string; class?: string }) {
  return (
    <svg aria-hidden="true" class={["size-5 shrink-0", props.class]} viewBox="0 0 24 24" fill="none" stroke="color-mix(in oklab, currentColor 72%, var(--color-background))" stroke-width="1.75" stroke-linecap="round" stroke-linejoin="round">
      <path d={props.path} />
    </svg>
  )
}
