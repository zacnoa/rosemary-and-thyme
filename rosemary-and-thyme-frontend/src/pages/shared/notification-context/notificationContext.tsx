import { Portal } from "@solidjs/web"
import { createContext, createSignal, onCleanup, Show, type Accessor, type ParentProps } from "solid-js"
import NotificationBubble from "./notificationBubble"

export interface Notification {
  message: string
  severity: "error" | "info" | "warning"
  pending?: boolean
  /** Time before automatic dismissal. Omit to keep the message visible until dismissed or replaced. */
  miliseconds?: number
}

export const NotificationContext = createContext<{
  notification: Accessor<Notification | null>
  /** Shows a notification and returns a callback to dismiss that entry alone. */
  notify: (notification: Notification, mount?: HTMLElement) => () => void
  /** Dismisses the active notification, optionally only if it belongs to this container. */
  dismiss: (mount?: HTMLElement) => void
}>()

/** Provides one notification across the app, including inside native modal dialogs. */
export default function NotificationProvider(props: ParentProps) {
  const [entry, setEntry] = createSignal<{ notification: Notification; exiting: boolean; mount?: HTMLElement } | null>(null)
  const notification = () => {
    const current = entry()
    return current && !current.exiting ? current.notification : null
  }
  let timeout: ReturnType<typeof setTimeout> | undefined
  let activeNotification: Notification | undefined
  let activeMount: HTMLElement | undefined

  onCleanup(() => clearTimeout(timeout))

  function dismiss(mount?: HTMLElement) {
    if (mount && activeMount !== mount) return

    clearTimeout(timeout)
    timeout = undefined
    activeNotification = undefined
    activeMount = undefined
    setEntry(current => current && !current.exiting ? { ...current, exiting: true } : current)
  }

  function notify(message: Notification, mount?: HTMLElement) {
    clearTimeout(timeout)
    const item = { ...message }
    activeNotification = item
    activeMount = mount
    setEntry({ notification: item, exiting: false, mount })

    function dismissItem() {
      if (activeNotification === item) dismiss()
    }

    timeout = item.miliseconds === undefined ? undefined : setTimeout(dismissItem, item.miliseconds)
    return dismissItem
  }

  function renderBubble(item: Notification, inline: boolean) {
    return (
      <NotificationBubble
        notification={item}
        exiting={entry()?.exiting ?? false}
        inline={inline}
        dismiss={() => dismiss()}
        onExited={() => setEntry(current => current?.notification === item && current.exiting ? null : current)}
      />
    )
  }

  return (
    <NotificationContext value={{ notification, notify, dismiss }}>
      {props.children}
      <div role="status" aria-atomic="true" class="sr-only">
        {entry()?.mount ? undefined : notification()?.message}
      </div>
      <Show when={entry()?.notification} keyed>
        {item => (
          <Show when={entry()?.mount} keyed fallback={renderBubble(item, false)}>
            {mount => (
              <Portal mount={mount}>
                <span role="alert" class="sr-only">{notification()?.message}</span>
                {renderBubble(item, true)}
              </Portal>
            )}
          </Show>
        )}
      </Show>
    </NotificationContext>
  )
}
