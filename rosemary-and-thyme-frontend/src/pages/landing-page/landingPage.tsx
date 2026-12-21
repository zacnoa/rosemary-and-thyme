import { createSignal, Errored, For, Loading, useContext } from "solid-js"
import { UserContext } from "../shared/user-context/userContext"
import styles from "./landingPage.module.css"

const sampleIngredients = [
  { quantity: 2, name: "Chicken thighs" },
  { quantity: 1, name: "Lemon" },
  { quantity: 2, name: "Rosemary sprigs" },
  { quantity: 1, name: "tbsp olive oil" },
]

export default function LandingPage() {
  const pageLayout = "mx-auto w-full max-w-[90rem] px-4 pb-28 sm:px-8 lg:px-12"
  const headerLayout = "flex min-h-20 items-center justify-between gap-4 border-b border-foreground/30"
  const wordmarkLayout = "block h-auto w-36 [color-scheme:dark] sm:w-44 [[data-theme=light]_&]:[color-scheme:light]"
  const heroLayout = "grid items-center gap-8 pt-8 pb-12 lg:grid-cols-[minmax(0,0.9fr)_minmax(0,1.1fr)] lg:gap-12 lg:py-16 xl:gap-16"
  const headingText = "text-balance text-5xl leading-[1.04] font-bold tracking-tight text-foreground2 sm:text-6xl xl:text-7xl"
  const actionLayout = "flex flex-wrap items-center gap-x-5 gap-y-2 pt-2"
  const linkStyle = "inline-flex min-h-11 items-center rounded-sm underline underline-offset-4 hover:text-foreground2 focus-visible:outline-2 focus-visible:outline-offset-4"
  const primaryStyle = "inline-flex min-h-11 items-center rounded-md bg-green px-4 py-2 font-semibold text-[#161f17] hover:bg-green/85 focus-visible:outline-2 focus-visible:outline-offset-4 focus-visible:outline-foreground"

  return (
    <div class={pageLayout}>
      <header class={headerLayout}>
        <a href="/" aria-label="Rosemary & Thyme home" class={linkStyle}>
          <img src="/rosemary-and-thyme.svg" alt="" class={wordmarkLayout} width="176" height="59" />
        </a>
        <LandingAccountLink guestHref="/auth" guestLabel="Sign in" class={linkStyle} />
      </header>

      <main>
        <section class={heroLayout} aria-labelledby="landing-heading">
          <div class="space-y-5">
            <h1 id="landing-heading" class={[headingText, styles.heading]}>Your recipes, ready when you cook.</h1>
            <p class="max-w-[35ch] text-lg leading-relaxed text-foreground sm:text-xl">
              A digital notebook to write, organize, and find the recipes you make.
            </p>
            <div class={actionLayout}>
              <LandingAccountLink guestHref="/auth?mode=register" guestLabel="Start your cookbook" class={primaryStyle} />
              <a href="/recipes" class={linkStyle}>Browse recipes</a>
            </div>
          </div>
          <LandingRecipe />
        </section>

        <section class="space-y-3 border-t border-foreground/30 pt-6 sm:pt-8">
          <h2 class="text-2xl font-semibold text-foreground2 sm:text-3xl">A place for the recipes you keep.</h2>
          <p class="max-w-[58ch] leading-relaxed">
            Keep family favorites private, share a recipe publicly, or find something new to make.
          </p>
        </section>
      </main>
    </div>
  )
}

function LandingAccountLink(props: { guestHref: string; guestLabel: string; class: string }) {
  const guestLink = () => <a href={props.guestHref} class={props.class}>{props.guestLabel}</a>

  return (
    <Errored fallback={guestLink}>
      <Loading fallback={guestLink()}>
        <SessionAccountLink guestHref={props.guestHref} guestLabel={props.guestLabel} class={props.class} />
      </Loading>
    </Errored>
  )
}

function SessionAccountLink(props: { guestHref: string; guestLabel: string; class: string }) {
  const user = useContext(UserContext)

  return (
    <a href={user() ? "/dashboard" : props.guestHref} class={props.class}>
      {user() ? "My dashboard" : props.guestLabel}
    </a>
  )
}

function LandingRecipe() {
  const [servings, setServings] = createSignal(2)
  const recipeLayout = "min-w-0 space-y-5 rounded-xl border border-foreground/30 bg-foreground2 p-5 text-background sm:p-8"
  const recipeHeaderLayout = "flex flex-wrap items-end justify-between gap-x-4 gap-y-3 border-b border-background/35 pb-4"
  const servingsControl = "min-h-11 rounded-md border border-background/55 bg-foreground2 px-2 focus-visible:outline-2 focus-visible:outline-offset-2"
  const recipeBodyLayout = "grid gap-5 sm:grid-cols-[minmax(0,0.85fr)_minmax(0,1.15fr)] sm:gap-6"

  return (
    <article aria-labelledby="landing-recipe-title" class={recipeLayout}>
      <header class={recipeHeaderLayout}>
        <h2 id="landing-recipe-title" class="text-2xl font-semibold tracking-tight sm:text-3xl">Lemon &amp; rosemary chicken</h2>
        <label class="flex items-center gap-2 text-sm">
          Servings
          <select class={servingsControl} value={servings()} onChange={event => setServings(Number(event.currentTarget.value))}>
            <option value="2">2</option>
            <option value="4">4</option>
            <option value="6">6</option>
          </select>
        </label>
      </header>
      <div class={recipeBodyLayout}>
        <section aria-labelledby="landing-ingredients">
          <h3 id="landing-ingredients" class="mb-2 font-semibold">Ingredients</h3>
          <ul class="divide-y divide-background/20 text-sm sm:text-base">
            <For each={sampleIngredients}>
              {ingredient => (
                <li class="flex gap-2 py-2">
                  <span class="min-w-5 font-semibold tabular-nums">{ingredient.quantity * servings() / 2}</span>
                  <span>{ingredient.name}</span>
                </li>
              )}
            </For>
          </ul>
        </section>
        <section aria-labelledby="landing-instructions">
          <h3 id="landing-instructions" class="mb-2 font-semibold">Instructions</h3>
          <ol class="list-decimal space-y-2 ps-5 text-sm leading-relaxed sm:text-base">
            <li>Toss the chicken with olive oil, lemon wedges and rosemary.</li>
            <li>Roast until the chicken is cooked through.</li>
            <li>Spoon the pan juices over the chicken to serve.</li>
          </ol>
        </section>
      </div>
    </article>
  )
}
