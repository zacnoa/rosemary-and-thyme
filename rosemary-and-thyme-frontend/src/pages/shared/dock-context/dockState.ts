import type { JSX } from "@solidjs/web"
import { createContext, type Accessor } from "solid-js"

export interface DockPanel {
  id: string
  label: string
  /** Renders the icon in the dock bar. */
  icon: () => JSX.Element
  /** Renders the panel body while this entry is selected. */
  render: () => JSX.Element
}

export type DockEntry = DockPanel | { id: string; label: string; href: string }

export interface DockState {
  readonly panels: readonly DockEntry[]
  /** Keeps the selected module available until its exit animation finishes. */
  readonly selection: { readonly id: string; readonly closing: boolean } | null
}

export const DockContext = createContext<{
  dock: Accessor<DockState>
  registerPanel: (panel: DockEntry) => () => void
  togglePanel: (id: string) => void
  close: () => void
  finishClose: () => void
}>()
