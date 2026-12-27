import type { APIEvent } from "filesystem-routing/api"
import { env } from "node:process"
import { browserLanguage, getLanguages } from "../../pages/shared/languages"

export async function GET(event: APIEvent) {
  const request = event.request
  const params = new URL(request.url).searchParams
  const language = params.get("language") || browserLanguage(
    request.headers.get("accept-language") ?? "", await getLanguages()
  )
  const url = new URL("/recipe/ingredients", env.API_URL)
  url.searchParams.set("q", params.get("q") ?? "")
  url.searchParams.set("language", language)
  try {
    const response = await fetch(url, { signal: request.signal })
    return new Response(await response.arrayBuffer(), {
      status: response.status,
      headers: { "Content-Type": "application/json", "Cache-Control": "no-store" },
    })
  } catch (error) {
    if (request.signal.aborted && error instanceof Error && error.name === "AbortError") {
      return new Response(null, { status: 499 })
    }
    throw error
  }
}
