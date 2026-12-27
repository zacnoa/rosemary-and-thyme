import { env } from "node:process"

export type Language = { code: string; name: string; nativeName: string }

let catalog: Promise<Language[]> | undefined

export async function getLanguages(): Promise<Language[]> {
  "use server"
  catalog ??= fetch(new URL("/languages", env.API_URL), { signal: AbortSignal.timeout(10000) })
    .then(async response => {
      if (!response.ok) throw new Error("Could not load languages.")
      return await response.json() as Language[]
    })
    .catch(error => {
      catalog = undefined
      throw error
    })
  return catalog
}

export function browserLanguage(header: string, languages: Language[]) {
  const preferences = header.toLowerCase().split(",").map(entry => {
    const [tag, weight] = entry.trim().split(/\s*;\s*q=/)
    return { code: tag.split("-")[0], quality: Number(weight ?? 1) }
  }).sort((a, b) => b.quality - a.quality)

  return preferences.find(({ code, quality }) =>
    quality > 0 && quality <= 1 && languages.some(language => language.code === code)
  )?.code ?? "en"
}
