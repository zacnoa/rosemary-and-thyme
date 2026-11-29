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


export default function NotificationProvider(props: ParentProps) {
  const [notification, setNotification] = createSignal<Notification | null>(null)
  let timeout: ReturnType<typeof setTimeout> | undefined;

  onCleanup(() => clearTimeout(timeout))

  const dismiss = () => {
    clearTimeout(timeout)
    setNotification(null)
  }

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
