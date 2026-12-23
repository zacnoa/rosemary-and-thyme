import { Title } from "@solidjs/meta"
import type { StartRequestEvent } from "@solidjs/vite-plugin"
import { getRequestEvent } from "@solidjs/web"
import ErrorPage from "../pages/shared/error-page/errorPage"

export default function NotFound() {
  const event = getRequestEvent() as StartRequestEvent | undefined
  if (event) event.response.status = 404

  return (
    <main>
      <Title>Page not found | Rosemary &amp; Thyme</Title>
      <ErrorPage status={404} title="Page not found">
        <p>Check that the address is correct.</p>
        <a href="/" class="inline-flex min-h-11 items-center underline underline-offset-4">Back to home</a>
      </ErrorPage>
    </main>
  )
}
