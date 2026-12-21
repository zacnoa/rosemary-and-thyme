import { Title } from "@solidjs/meta"
import { useSearchParams } from "@solidjs/router"
import AuthPage from "../../pages/auth-page/authPage"

export default function AuthRoute() {
  const [params] = useSearchParams()

  return (
    <>
      <Title>Account | Rosemary & Thyme</Title>
      <AuthPage initialMode={params.mode === "register" ? "register" : undefined} />
    </>
  )
}
