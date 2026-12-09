import { createMemo, createSignal, onSettled, useContext, type ParentProps } from "solid-js"
import Dock from "./dock"
import { DockContext, type DockPanel } from "./dockState"

export { DockContext } from "./dockState"

/**
 * Provides panel registration and controls the active panel.
 *
 * @param props - Child content.
 * @returns The dock context provider and its children.
 */
export default function DockProvider(props: ParentProps) {
  const [dock, setDock] = createSignal<{
    panels: ReadonlyMap<string, DockPanel>
    selection: { id: string; closing: boolean } | null
  }>({ panels: new Map(), selection: null })

  const visiblePanel = createMemo(() => {
    const { selection, panels } = dock()
    return selection ? panels.get(selection.id) ?? null : null
  })
  const activePanel = createMemo(() => dock().selection?.closing ? null : visiblePanel())
  const panelMap = createMemo(() => dock().panels)
  const dockPanels = createMemo(() => Array.from(panelMap().values()))

  /**
   * Registers or replaces a panel by ID.
   *
   * @param panel - Panel ID and JSX render function.
   */
  function registerPanel(panel: DockPanel) {
    setDock(current => ({ ...current, panels: new Map(current.panels).set(panel.id, panel) }))
    return () => {
      setDock(current => {
        if (current.panels.get(panel.id) !== panel) return current
        const panels = new Map(current.panels)
        panels.delete(panel.id)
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
      if (!current.panels.has(id)) return current
      const closing = current.selection?.id === id && !current.selection.closing
      return { ...current, selection: { id, closing } }
    })
  }

  /** Begins closing while keeping the panel available to render. */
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
    <DockContext value={{ panels: dockPanels, activePanel, visiblePanel, registerPanel, togglePanel, close, finishClose }}>
      <div class="pb-[calc(5rem+env(safe-area-inset-bottom))]">
        {props.children}
      </div>
      <Dock />
    </DockContext>
  )
}

/** Registers the declared module for as long as it is mounted inside its provider. */
export function DockModule(props: DockPanel) {
  const { registerPanel } = useContext(DockContext)
  onSettled(() => registerPanel(props))
  return null
}
