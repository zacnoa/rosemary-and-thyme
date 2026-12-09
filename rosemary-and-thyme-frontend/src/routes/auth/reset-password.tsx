import { Meta, Title } from "@solidjs/meta"
import { useSearchParams } from "@solidjs/router"
import AuthPage from "../../pages/auth-page/authPage"

export default function ResetPasswordRoute() {
  const [params] = useSearchParams()

  return (
    <>
      <Title>Reset password | Rosemary & Thyme</Title>
      <Meta name="referrer" content="no-referrer" />
      <AuthPage resetToken={typeof params.token === "string" ? params.token : ""} />
    </>
  )
}
