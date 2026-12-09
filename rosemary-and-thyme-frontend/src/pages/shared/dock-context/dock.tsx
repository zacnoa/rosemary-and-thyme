import { createEffect, createMemo, createUniqueId, For, onSettled, Show, useContext } from "solid-js"
import Button from "../button"
import styles from "./dock.module.css"
import DockIcon from "./dockIcon"
import { DockContext, type DockPanel } from "./dockState"
import { dockButtonDecoration } from "./styles/dockStyles"

/** Renders registered entries and resolves the selected panel from DockContext. */
export default function Dock() {
  const { dock, togglePanel, close, finishClose } = useContext(DockContext)
  const panelId = createUniqueId()
  let dockElement: HTMLDivElement | undefined
  let trigger: HTMLButtonElement | undefined

  const activePanel = createMemo(() => {
    const { panels, selection } = dock()
    return selection ? panels.find((panel): panel is DockPanel => panel.id === selection.id && "render" in panel) : undefined
  })

  function isExpanded(id: string) {
    const { selection } = dock()
    return selection?.id === id && !selection.closing
  }

  function closePanel() {
    close()
    trigger?.focus()
  }

  onSettled(() => {
    function handleEscape(event: KeyboardEvent) {
      const { selection } = dock()
      if (event.key !== "Escape" || !selection || selection.closing) return

      if (dockElement?.contains(document.activeElement)) closePanel()
      else close()
    }

    document.addEventListener("keydown", handleEscape, true)
    return () => document.removeEventListener("keydown", handleEscape, true)
  })

  return (
    <Show when={dock().panels.length > 0}>
      <div
        ref={dockElement}
        class="pointer-events-none fixed inset-x-3 bottom-[max(0.75rem,env(safe-area-inset-bottom))] z-40 mx-auto flex max-w-sm flex-col-reverse items-center gap-2"
      >
        <nav aria-label="Dock" class="pointer-events-auto relative z-10 flex gap-1 rounded-xl border border-background/35 bg-foreground2 p-1.5 text-background">
          <For each={dock().panels}>
            {panel => "href" in panel ? (
              <a
                href={panel.href}
                class={`${dockButtonDecoration} inline-flex min-h-11 items-center rounded-md px-2.5 text-sm focus-visible:outline-2 focus-visible:outline-offset-2`}
                onClick={close}
              >
                {panel.label}
              </a>
            ) : (
              <Button
                square
                decoration={`${dockButtonDecoration} border-transparent aria-expanded:border-background/35 aria-expanded:bg-background/15`}
                aria-label={panel.label}
                title={panel.label}
                aria-expanded={isExpanded(panel.id) ? "true" : "false"}
                aria-controls={isExpanded(panel.id) ? panelId : undefined}
                onClick={(event) => {
                  trigger = event.currentTarget
                  togglePanel(panel.id)
                }}
              >
                {panel.icon()}
              </Button>
            )}
          </For>
        </nav>

        <Show when={activePanel()}>
          {panel => (
            <DockPanelContent
              id={panelId}
              panel={panel()}
              closing={dock().selection?.closing ?? false}
              close={closePanel}
              onClosed={finishClose}
            />
          )}
        </Show>
      </div>
    </Show>
  )
}

/**
 * Reuses the panel shell when switching modules. On close, reverses the opening
 * animation and calls onClosed when the closing run settles.
 */
function DockPanelContent(props: {
  id: string
  panel: DockPanel
  closing: boolean
  close: () => void
  onClosed: () => void
}) {
  let section!: HTMLElement
  let heading!: HTMLHeadingElement
  createEffect(() => props.closing ? null : props.panel.id, (id) => {
    if (!id) return
    const focusTarget = section.querySelector<HTMLElement>("[data-dock-autofocus]") ?? heading
    focusTarget.focus({ preventScroll: true })
  })

  createEffect(() => props.closing, (closing, wasClosing) => {
    if (closing === Boolean(wasClosing)) return

    const [panelAnimation] = section.getAnimations?.() ?? []
    if (!panelAnimation) {
      if (closing) props.onClosed()
      return
    }

    panelAnimation.reverse()
    for (const part of section.children) {
      for (const animation of part.getAnimations()) animation.reverse()
    }
    if (!closing) return

    let stillClosing = true
    const finish = () => {
      if (stillClosing) props.onClosed()
    }
    void panelAnimation.finished.then(finish, finish)
    return () => { stillClosing = false }
  })

  return (
    <section
      ref={section}
      id={props.id}
      aria-labelledby={`${props.id}-heading`}
      inert={props.closing}
      class={[
        styles.panel,
        "pointer-events-auto flex max-h-[min(72dvh,32rem)] min-h-[min(11rem,72dvh)] w-full min-w-0 flex-col overflow-hidden rounded-xl border border-background/35 bg-foreground2 text-background sm:w-88",
      ]}
    >
      <header class="flex shrink-0 items-center justify-between gap-3 border-b border-background/25 py-1 pr-1 pl-4">
        <h2 id={`${props.id}-heading`} ref={heading} tabindex={-1} class="min-w-0 text-lg outline-none">
          {props.panel.label}
        </h2>
        <Button square decoration={`${dockButtonDecoration} border-transparent`} aria-label="Close dock panel" onClick={props.close}>
          <DockIcon path="M6 6l12 12M18 6 6 18" />
        </Button>
      </header>
      <div class="min-h-0 overflow-y-auto overscroll-contain px-4 py-4">
        <Show when={props.panel} keyed>
          {panel => panel.render()}
        </Show>
      </div>
    </section>
  )
}
