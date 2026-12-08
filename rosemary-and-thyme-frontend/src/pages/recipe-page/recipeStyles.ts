export const recipeContentLayout = "md:mt-5 mt-3 mx-auto w-full md:max-w-3xl px-4 flex flex-col gap-y-15"
export const recipeTitleText = "text-2xl sm:text-3xl md:text-4xl"
export const sectionTitleText = "text-lg sm:text-2xl md:text-3xl"
export const recipeBodyText = "text-sm sm:text-base md:text-xl"
const editControlLayout = "block w-full border-b border-foreground/30 bg-transparent px-2 py-1 focus:border-foreground focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-foreground"
export const editFieldLayout = `${editControlLayout} field-sizing-content resize-none`
export const editInputLayout = `${editControlLayout} min-w-0`
export const recipeSquareButtonLayout =
  "grid size-11 shrink-0 cursor-pointer place-items-center rounded-md border border-foreground/50 bg-background text-2xl leading-none text-shadow-none " +
  "focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-foreground"
export const removeButtonLayout =
  `${recipeSquareButtonLayout} hover:border-red hover:bg-[color-mix(in_oklab,var(--color-red)_12%,var(--color-background))]`
export const recipeAddButtonLayout = "inline-flex min-h-11 cursor-pointer items-center gap-2 rounded-md border px-3 py-1 text-shadow-none focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-foreground"
export const recipeAddItemButtonLayout = `${recipeAddButtonLayout} border-orange bg-orange/15 hover:bg-orange/25`
