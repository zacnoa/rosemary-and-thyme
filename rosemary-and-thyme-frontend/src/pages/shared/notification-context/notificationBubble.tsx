import { createEffect, Show } from "solid-js"
import Button from "../button"
import type { Notification } from "./notificationContext"
import styles from "./notificationBubble.module.css"

/**
 * Renders a floating, severity-colored message with manual dismissal.
 *
 * @param props.onExited - Called when the exit animation settles or immediately when motion is disabled.
 */
export default function NotificationBubble(props: {
  notification: Notification
  exiting: boolean
  inline: boolean
  dismiss: () => void
  onExited: () => void
}) {
  const severityDecoration = {
    info: "bg-light-blue text-[#1f1f1f]",
    warning: "bg-light-orange text-[#1f1f1f]",
    error: "bg-red text-white",
  }
  const bubbleLayout = "flex items-start gap-1 rounded-xl py-1.5 pr-1.5 pl-4 text-sm leading-relaxed sm:text-base"
  const floatingLayout = "fixed inset-x-4 top-[calc(0.75rem+env(safe-area-inset-top))] z-50 mx-auto max-w-88"
  const multiline = () => props.notification.message.includes("\n")
  let bubble!: HTMLDivElement

  createEffect(() => props.exiting, (exiting) => {
    if (!exiting) return

    const [animation] = bubble.getAnimations?.() ?? []
    if (animation) void animation.finished.then(props.onExited, props.onExited)
    else props.onExited()
  })

  return (
    <div
      ref={bubble}
      role="group"
      aria-label="Notification"
      inert={props.exiting}
      class={[
        bubbleLayout,
        !props.inline && floatingLayout,
        severityDecoration[props.notification.severity],
        props.exiting ? styles.exit : styles.enter,
      ]}
    >
      <div
        tabindex={multiline() ? 0 : undefined}
        class="min-w-0 flex-1 self-center py-2 wrap-anywhere whitespace-pre-line max-h-[60dvh] overflow-y-auto overscroll-contain focus-visible:outline-2 focus-visible:outline-offset-2"
      >
        {props.notification.message}
        <Show when={props.notification.pending}>
          <div class={styles.progressTrack} role="progressbar" aria-label={props.notification.message}>
            <span class={styles.progressFill} />
          </div>
        </Show>
      </div>
      <Button
        square
        decoration="border-transparent text-current hover:bg-black/10 focus-visible:outline-current!"
        aria-label="Dismiss notification"
        onClick={props.dismiss}
      >
        <svg aria-hidden="true" class="size-5" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round">
          <path d="M6 6l12 12M18 6 6 18" />
        </svg>
      </Button>
    </div>
  )
}
