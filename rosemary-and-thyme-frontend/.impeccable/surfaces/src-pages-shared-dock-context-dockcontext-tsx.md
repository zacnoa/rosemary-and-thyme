---
version: 1
slug: "src-pages-shared-dock-context-dockcontext-tsx"
primary_target: "src/pages/shared/dock-context/dockContext.tsx"
related_targets: ["src/pages/shared/dock-context/dock.tsx"]
---

# Route dock

Mode: Operate

## Direction contract

**Thesis** — Keep recipe content readable while giving each route direct access to a short set of actions.

**Visual system** — Use the foreground2 surface with background-colored text, Electrolize, and compact icons colored green, purple, blue, and red from the theme. A neutral tint and outline mark the selected module.

**Story** — Open a module, read or act in its panel, and return focus to the icon that opened it. Ingredients reflect the current recipe's servings.

**First viewport** — Dock icons sit at the bottom center on phones and larger screens. A single scrollable panel opens above the icon row without moving recipe content.

**Form** — The user specified an icon strip and a panel driven by the modules declared inside the provider. The panel starts closed and can be dismissed with Escape or its close button.
