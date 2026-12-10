import type { JSX } from "@solidjs/web"
import DockHome from "./modules/dockHome"
import DockSearch from "./modules/dockSearch"
import DockUser from "./modules/dockUser"

export default function DockNavigation(props: { afterHome?: JSX.Element }) {
  return (
    <>
      <DockHome />
      {props.afterHome}
      <DockSearch />
      <DockUser />
    </>
  )
}
