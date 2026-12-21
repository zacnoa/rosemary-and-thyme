import { onSettled, useContext } from "solid-js"
import Button from "../button"
import { NotificationContext } from "./notificationContext"

/** Announces a recoverable loading failure and offers a retry in its place. */
export default function NotifyError(props: { message: string; retry: () => void; retryLabel: string }) {
  const { notify } = useContext(NotificationContext)
  const retryDecoration = "border-current/55 hover:bg-current/10"

  onSettled(() => notify({ message: props.message, severity: "error" }))

  return (
    <Button decoration={retryDecoration} onClick={() => props.retry()}>{props.retryLabel}</Button>
  )
}
