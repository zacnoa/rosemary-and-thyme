import type { JSX } from "@solidjs/web/jsx-runtime";
import { createContext, createMemo, createSignal, type Accessor, type ParentProps } from "solid-js";

interface DockPanel {
  id: string,
  render: () => JSX.Element
}

export const DockContext = createContext<{
  activePanel: Accessor<DockPanel | null>,
  registerPanel: (panel: DockPanel) => void,
  togglePanel: (id: string) => void,
  close: () => void
}>()
/**
 * Provides panel registration and controls the active panel.
 *
 * @param props - Child content.
 * @returns The dock context provider and its children.
 */
export default function DockProvider(props: ParentProps) {
  const [panels, setPanels] = createSignal<ReadonlyMap<string, DockPanel>>(new Map())
  const [activePanelId, setActivePanelId] = createSignal<string | null>(null)

  const activePanel = createMemo(() => {
    const id = activePanelId()
    return id === null ? null : panels().get(id) ?? null
  })

  /**
   * Registers or replaces a panel by ID.
   *
   * @param panel - Panel ID and JSX render function.
   */
  function registerPanel(panel: DockPanel) {
    setPanels(current => new Map(current).set(panel.id, panel))
  }

  /**
   * Toggles the active panel.
   *
   * @param id - Panel identifier.
   */
  function togglePanel(id: string) {
    setActivePanelId(current => (current === id ? null : id))
  }

  /** Clears the active panel. */
  function close() {
    setActivePanelId(null)
  }

  return (
    <DockContext value={{ activePanel, registerPanel, togglePanel, close }}>
      {props.children}
    </DockContext>
  )
}
