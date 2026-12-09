import { createSignal, onSettled, useContext, type ParentProps } from "solid-js"
import Dock from "./dock"
import { DockContext, type DockEntry, type DockState } from "./dockState"

export { DockContext } from "./dockState"

/**
 * Renders a route's dock and owns the registered entries and panel selection.
 *
 * @param props - Page content and the modules that should appear in its dock.
 * @returns The dock context provider and its children.
 */
export default function DockProvider(props: ParentProps) {
  const [dock, setDock] = createSignal<DockState>({ panels: [], selection: null })

  /**
   * Registers or replaces a panel by ID.
   *
   * @param panel - Panel or navigation entry.
   * @returns A cleanup function that unregisters this entry.
   */
  function registerPanel(panel: DockEntry) {
    setDock(current => {
      const index = current.panels.findIndex(registered => registered.id === panel.id)
      const panels = [...current.panels]
      if (index === -1) panels.push(panel)
      else panels[index] = panel
      return { ...current, panels }
    })
    return () => {
      setDock(current => {
        const panels = current.panels.filter(registered => registered !== panel)
        if (panels.length === current.panels.length) return current
        const selection = current.selection?.id === panel.id ? null : current.selection
        return { panels, selection }
      })
    }
  }

  /**
   * Toggles the active panel.
   *
   * @param id - Panel identifier.
   */
  function togglePanel(id: string) {
    setDock(current => {
      if (!current.panels.some(panel => panel.id === id && "render" in panel)) return current
      const closing = current.selection?.id === id && !current.selection.closing
      return { ...current, selection: { id, closing } }
    })
  }

  /** Keeps the selected module available while the dock animates it out. */
  function close() {
    setDock(current => {
      const { selection } = current
      if (!selection || selection.closing) return current
      return { ...current, selection: { ...selection, closing: true } }
    })
  }

  function finishClose() {
    setDock(current => current.selection?.closing ? { ...current, selection: null } : current)
  }

  return (
    <DockContext value={{ dock, registerPanel, togglePanel, close, finishClose }}>
      <div class="pb-[calc(5rem+env(safe-area-inset-bottom))]">
        {props.children}
      </div>
      <Dock />
    </DockContext>
  )
}

/**
 * Registers the module with the nearest DockProvider until the module unmounts.
 *
 * @param props - Panel with icon and render callbacks, or a link with an href.
 */
export function DockModule(props: DockEntry) {
  const { registerPanel } = useContext(DockContext)
  onSettled(() => registerPanel(props))
  return null
}
