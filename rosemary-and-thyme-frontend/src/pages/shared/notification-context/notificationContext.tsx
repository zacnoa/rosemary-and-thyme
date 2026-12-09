import { createContext, createSignal, onCleanup, Show, type Accessor, type ParentProps } from "solid-js"
import NotificationBubble from "./notificationBubble"


export interface Notification {
  message: string,
  severity: 'error' | 'info' | 'warning',
  /** Time before automatic dismissal. Omit to keep the message visible until dismissed or replaced. */
  miliseconds?: number
}


export const NotificationContext = createContext<{
  notification: Accessor<Notification | null>,
  /** Replaces the current notification and clears its previous timer. */
  notify: (notification: Notification) => void,
  /** Clears the timer and starts the exit animation. */
  dismiss: () => void
}>()


/**
 * Provides and renders a single notification with optional automatic dismissal.
 *
 * @param props - Child content.
 * @returns The notification context provider and its children.
 */
export default function NotificationProvider(props: ParentProps) {
  const [entry, setEntry] = createSignal<{ notification: Notification; exiting: boolean } | null>(null)
  const notification = () => {
    const current = entry()
    return current && !current.exiting ? current.notification : null
  }
  let timeout: ReturnType<typeof setTimeout> | undefined;

  onCleanup(() => clearTimeout(timeout))

  /** Stops the timer and starts the exit animation. */
  const dismiss = () => {
    clearTimeout(timeout)
    timeout = undefined
    setEntry(current => current && !current.exiting ? { ...current, exiting: true } : current)
  }

  /**
   * Replaces the current notification and starts a timer if a duration was supplied.
   *
   * @param notification - Message, severity, and duration in milliseconds.
   */
  const notify = (notification: Notification) => {
    clearTimeout(timeout)
    setEntry({ notification: { ...notification }, exiting: false })
    timeout = notification.miliseconds === undefined
      ? undefined
      : setTimeout(dismiss, notification.miliseconds)
  }

  function finishExit(notification: Notification) {
    setEntry(current => current?.notification === notification && current.exiting ? null : current)
  }

  return (
    <NotificationContext value={{ notification, notify, dismiss }}>
      {props.children}
      <div role="status" aria-atomic="true" class="sr-only">{notification()?.message}</div>
      <Show when={entry()?.notification} keyed>
        {item => (
          <NotificationBubble
            notification={item}
            exiting={entry()?.exiting ?? false}
            dismiss={dismiss}
            onExited={() => finishExit(item)}
          />
        )}
      </Show>
    </NotificationContext>
  )
}
