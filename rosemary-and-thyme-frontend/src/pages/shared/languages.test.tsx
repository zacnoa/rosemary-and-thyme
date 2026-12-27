import { expect, test } from "vitest"
import { browserLanguage } from "./languages"

test("chooses a supported base language by browser preference", () => {
  const languages = [
    { code: "hr", name: "Croatian", nativeName: "hrvatski" },
    { code: "en", name: "English", nativeName: "English" },
  ]
  expect(browserLanguage("fr, en-US;q=0.3, hr-HR;q=0.9", languages)).toBe("hr")
  expect(browserLanguage("hr;q=0", languages)).toBe("en")
  expect(browserLanguage("", languages)).toBe("en")
})
