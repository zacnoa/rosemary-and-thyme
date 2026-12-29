# Frontend Style

## Tailwind classes

Keep short, local additions next to the existing classes in JSX, as in
`class={[buttonLayout, "mt-2"]}`. Extract a named `const` when the class list grows
enough to make the markup harder to read or when several components need the
same styling. Name the constant for its role, such as `buttonLayout` or
`buttonDecoration`.

- **One component.** Declare the constant inside the component.
- **Several components in one file.** Declare the constant at module scope in
  that file.
- **Several files.** Export the constant from a file in a `styles/` directory
  under the nearest common parent of the files that use it. Give the filename
  the `Styles` suffix before the extension, as in `styles/recipeStyles.ts`.

## Components and props

Declare prop types inline in the component signature. Read props through the
`props` object to preserve Solid reactivity.

```tsx
function SearchButton(props: { label: string; onClick: () => void }) {
  const buttonLayout = "inline-flex items-center gap-2";

  return (
    <button class={buttonLayout} type="button" onClick={props.onClick}>
      {props.label}
    </button>
  );
}
```

Keep components simple. Use the smallest amount of state needed for the
behavior, derive values directly where practical, and extract helpers or
components when they make the code easier to read or reuse.

## Routes and feature components

- Define file-based route entry points in `src/routes/`. Use them to read route
  params, set up providers and loading/error boundaries, and render feature
  components from `src/pages/`. Keep reusable components, providers, and their
  helpers under `src/pages/shared/`. See
  [the recipe editor route](src/routes/recipes/[id]/edit.tsx).
- Use named `PascalCase` functions for components, including default exports.
  Keep related variants together. The recipe viewer and editor share `…Layout`
  components that take named JSX props for sections. Each view supplies the
  read-only or `…Edit` component for those sections. Pass values and explicit
  `set…`, `add…`, `edit…`, or `remove…` callbacks into the child components. See
  [recipeContent.tsx](src/pages/recipe-page/recipeContent.tsx) and
  [recipeEdit.tsx](src/pages/recipe-page/recipeEdit.tsx).
- Use two spaces for indentation and match the surrounding file's formatting.
  Use type-only imports for types and JSDoc where a shared component or helper
  has behavior callers need to understand. See
  [button.tsx](src/pages/shared/button.tsx) and
  [getRecipe.ts](src/pages/recipe-page/getRecipe.ts).

## Reactive state and recipe data

- Use Solid 2 primitives and follow the reactivity rules in [AGENTS.md](AGENTS.md).
  Keep UI state local with `createSignal` and derive values with accessors or
  `createMemo`. Use context providers for state shared by multiple descendants,
  such as the current user or editable recipe. The viewer's portion selection is
  local and derives the scale used to display ingredient amounts. See
  [recipeContext.tsx](src/pages/recipe-page/recipeContext.tsx) and
  [recipeContent.tsx](src/pages/recipe-page/recipeContent.tsx).
- Make recipe edits through the methods exposed by `createRecipeStore`. Use a
  draft setter to update related entries together. Store ingredients, instructions,
  and images by stable ID, and render their order lists with `<For>` and keyed
  lookups. Give gallery photos and instruction photos distinct IDs. Keep image
  references and local preview URLs in sync when removing items. See
  [recipeStore.ts](src/pages/recipe-page/recipeStore.ts),
  [recipeImageStore.ts](src/pages/recipe-page/recipeImageStore.ts) and
  [recipeInstructions.tsx](src/pages/recipe-page/recipeInstructions/recipeInstructions.tsx).

- Keep the saved snapshot in [recipeSave.ts](src/pages/recipe-page/recipeSave.ts).
  A successful save records the submitted content and the returned version.
  Edits made while the request is pending must remain unsaved.

## Calls to the Kotlin API

- Keep Kotlin requests in feature-specific `.ts` helpers. Use a `"use server"`
  function to read the server's `API_URL`, build the URL, and forward the current
  request's cookie via `getRequestEvent()`. Normalize the response shape before
  passing it into UI state. For example, `getRecipe` converts the timestamp to a
  `Date` and maps image URLs to image records. See
  [getRecipe.ts](src/pages/recipe-page/getRecipe.ts) and
  [getAboutMe.ts](src/pages/shared/user-context/getAboutMe.ts).
- Load reactive data through a memo under `<Loading>` and `<Errored>`. For
  status-specific route errors, use `createHttpError` and match its numeric status
  in the fallback. `getAboutMe` maps `401` to a guest (`null`). For an action
  inside an already loaded view, keep progress and feedback local to the action.
  See [routeError.tsx](src/pages/shared/error-page/routeError.tsx) and
  [searchEngine.tsx](src/pages/shared/searchEngine/searchEngine.tsx).
- Keep the current search term in URL query parameters. Reset pagination when the
  criteria change, and pass the previous response's `X-Next-Cursor` back to Kotlin
  when loading more. See [the shared recipe search](src/pages/shared/searchEngine/recipeSearch.tsx) and
  [searchRecipes.ts](src/pages/shared/searchEngine/searchRecipes.ts).

## Theme and controls

- Use the Tailwind theme tokens defined in `src/app.css`, such as `bg-background`
  and `text-foreground`. Keep the base layout usable on a phone and add wider
  layouts with breakpoint variants. See [app.css](src/app.css) and
  [recipeInformation.tsx](src/pages/recipe-page/recipeInformation/recipeInformation.tsx).
- Reuse the shared `Button` for actions that use its common layout and focus styles.
  Pass appearance through `decoration` and keep visible focus states. Use native
  controls, labels for fields, accessible names for icon-only buttons, and
  `aria-hidden="true"` for decorative icons. Read input data through
  `event.currentTarget` and parse numeric fields before updating the recipe store.
  See [button.tsx](src/pages/shared/button.tsx) and
  [recipeInformation.tsx](src/pages/recipe-page/recipeInformation/recipeInformation.tsx).
