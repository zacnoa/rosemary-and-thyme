import styles from "./appLoading.module.css"

export default function AppLoading() {
  const logoLayout = "block h-auto w-full max-w-[22rem] overflow-visible"

  return (
    <main class="grid min-h-dvh place-items-center px-8 py-12">
      <div role="status" class="grid w-full justify-items-center">
        <svg viewBox="0 0 395 142" width="395" height="142" class={logoLayout} aria-hidden="true">
          <use href="/rosemary-and-thyme.svg#lettering" class={[styles.shadow, styles.blue]} />
          <use href="/rosemary-and-thyme.svg#lettering" class={[styles.shadow, styles.green]} />
          <use href="/rosemary-and-thyme.svg#lettering" class={[styles.shadow, styles.orange]} />
          <use href="/rosemary-and-thyme.svg#lettering" class="fill-foreground2" />
        </svg>
        <span class="sr-only">Loading…</span>
      </div>
    </main>
  )
}
