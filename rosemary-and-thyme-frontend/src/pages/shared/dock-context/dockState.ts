import type { JSX } from "@solidjs/web"
import { createContext, type Accessor } from "solid-js"

export interface DockPanel {
  id: string
  label: string
  icon: () => JSX.Element
  render: () => JSX.Element
}

export const DockContext = createContext<{
  panels: Accessor<DockPanel[]>
  activePanel: Accessor<DockPanel | null>
  visiblePanel: Accessor<DockPanel | null>
  registerPanel: (panel: DockPanel) => () => void
  togglePanel: (id: string) => void
  close: () => void
  finishClose: () => void
}>()
