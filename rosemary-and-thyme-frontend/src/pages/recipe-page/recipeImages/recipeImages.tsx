import type { JSX } from "@solidjs/web"
import { For, Show } from "solid-js"
import type { ImageDTO } from "../recipeStore"
import { recipeAddButtonLayout, recipeBodyText, removeButtonLayout } from "../recipeStyles"

export function RecipeImageAddButton(props: {
  label: string
  addImage: (file: File) => void
}) {
  let fileInput: HTMLInputElement | undefined
  const buttonLayout = "mt-3 border-foreground/50 bg-background hover:bg-foreground/10"

  return (
    <>
      <input
        ref={fileInput}
        type="file"
        accept="image/*"
        hidden
        onChange={event => {
          const input = event.currentTarget
          const file = input.files?.[0]
          if (file) props.addImage(file)
          input.value = ""
        }}
      />
      <button
        type="button"
        class={[recipeAddButtonLayout, buttonLayout, recipeBodyText]}
        aria-label={props.label}
        onClick={() => fileInput?.click()}
      >
        <svg aria-hidden="true" class="size-5 shrink-0" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round">
          <path d="M12 5H4a1 1 0 0 0-1 1v13a1 1 0 0 0 1 1h14a1 1 0 0 0 1-1v-8M3 16l5-4 4 4 3-3 4 4M19 2v6m-3-3h6" />
          <circle cx="11" cy="9" r="1" />
        </svg>
        Add image
      </button>
    </>
  )
}

const imageLayout = "block h-auto w-full"

export default function RecipeImagesLayout(props: {
  variant: "banner" | "step"
  label: string
  images: JSX.Element
}) {
  const bannerLayout =
    "flex snap-x snap-mandatory gap-3 overflow-x-auto [&>li]:w-[85%] [&>li]:shrink-0 [&>li]:snap-start [&>li:only-child]:grow sm:[&>li]:w-[60%] md:[&>li]:w-[45%]"
  const stepLayout =
    "mt-2 flex flex-wrap gap-3 [&>li]:w-full sm:[&>li]:w-48 md:[&>li]:w-56"

  return (
    <ul
      role="list"
      aria-label={props.label}
      tabindex={props.variant === "banner" ? 0 : undefined}
      class={["list-none", props.variant === "banner" ? bannerLayout : stepLayout]}
    >
      {props.images}
    </ul>
  )
}

export function RecipeImages(props: {
  images: Record<string, ImageDTO>
  imageIds: readonly string[]
  banner?: boolean
}) {
  return (
    <For each={props.imageIds}>
      {id => (
        <Show when={props.images[id]?.url}>
          {src => (
            <li>
              <img
                class={[imageLayout, props.banner && "max-sm:h-44 max-sm:object-cover"]}
                src={src()}
                alt=""
              />
            </li>
          )}
        </Show>
      )}
    </For>
  )
}

export function RecipeImagesEdit(props: {
  images: Record<string, ImageDTO>
  imageIds: readonly string[]
  removeImage: (id: string) => void
}) {
  return (
    <For each={props.imageIds}>
      {(id, index) => (
        <Show when={props.images[id]?.previewURL ?? props.images[id]?.url}>
          {src => (
            <li class="relative">
              <img class={imageLayout} src={src()} alt="" />
              <button
                type="button"
                class={[removeButtonLayout, "absolute top-2 right-2"]}
                aria-label={`Remove image ${index() + 1}`}
                onClick={() => props.removeImage(id)}
              >
                ×
              </button>
            </li>
          )}
        </Show>
      )}
    </For>
  )
}
