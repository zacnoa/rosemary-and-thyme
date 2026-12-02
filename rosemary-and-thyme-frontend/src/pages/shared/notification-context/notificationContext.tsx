import { createContext, createSignal, onCleanup, type Accessor, type ParentProps } from "solid-js"


interface Notification {
  message: string,
  severity: 'error' | 'info' | 'warning',
  miliseconds: number
}


export const NotificationContext = createContext<{
  notification: Accessor<Notification | null>,
  notify: (notification: Notification) => void,
  dismiss: () => void
}>()


/**
 * Provides a single notification with automatic dismissal.
 *
 * @param props - Child content.
 * @returns The notification context provider and its children.
 */
export default function NotificationProvider(props: ParentProps) {
  const [notification, setNotification] = createSignal<Notification | null>(null)
  let timeout: ReturnType<typeof setTimeout> | undefined;

  onCleanup(() => clearTimeout(timeout))

  /** Clears the current notification and its timer. */
  const dismiss = () => {
    clearTimeout(timeout)
    setNotification(null)
  }

  /**
   * Replaces the current notification and starts its dismissal timer.
   *
   * @param notification - Message, severity, and duration in milliseconds.
   */
  const notify = (notification: Notification) => {
    clearTimeout(timeout)
    setNotification(notification)
    timeout = setTimeout(dismiss, notification.miliseconds)
  }

  return (
    <>
      <NotificationContext value={{ notification, notify, dismiss }}>
        {props.children}
      </NotificationContext>
    </>
  )
}
