import { useContext } from "solid-js"
import { DockContext, DockModule } from "../dockContext"
import DockIcon from "../dockIcon"
import { dockLinkLayout } from "../styles/dockStyles"

/** Registers the Home panel with a link to the homepage. */
export default function DockHome() {
  const { close } = useContext(DockContext)

  return (
    <DockModule
      id="home"
      label="Home"
      icon={() => <DockIcon class="text-green" path="M3 10.5 12 3l9 7.5M5 9v12h14V9M9 21v-7h6v7" />}
      render={() => (
        <a href="/" class={dockLinkLayout} onClick={close}>
          Go to homepage
        </a>
      )}
    />
  )
}
