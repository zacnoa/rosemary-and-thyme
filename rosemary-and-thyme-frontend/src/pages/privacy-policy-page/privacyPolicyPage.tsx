export default function PrivacyPolicyPage() {
  const pageLayout = "mx-auto w-full max-w-3xl space-y-8 px-4 py-8 sm:px-8 sm:py-12"
  const sectionLayout = "space-y-3 leading-relaxed"
  const headingLayout = "text-xl font-semibold"

  return (
    <main class={pageLayout}>
      <h1 class="text-3xl font-semibold">Privacy Policy</h1>

      <section class={sectionLayout}>
        <h2 class={headingLayout}>Account and recipe data</h2>
        <p>Rosemary &amp; Thyme uses your username, email address, email verification status, and a password hash to provide your account. We also process the recipes and photos you save, their visibility settings, and your recipe likes. Public recipes can be viewed by other visitors and display your username.</p>
        <p>We process the data needed to provide your account and its features to perform our agreement with you. We use verification and password reset information to help secure account access. Our legitimate interest is protecting accounts from unauthorized access.</p>
      </section>

      <section class={sectionLayout}>
        <h2 class={headingLayout}>Sign-in cookie</h2>
        <p>The <code>user_session</code> cookie identifies your sign-in session. It expires after 30 days, and signing out clears it and ends that session. We use this cookie to keep you signed in.</p>
      </section>

      <section class={sectionLayout}>
        <h2 class={headingLayout}>Service providers</h2>
        <p>Resend delivers verification and password reset emails. Cloudflare R2 stores uploaded recipe images.</p>
      </section>

      <section class={sectionLayout}>
        <h2 class={headingLayout}>Retention and account deletion</h2>
        <p>We keep your account and saved recipes while your account is active. You can request deletion in <a href="/account" class="underline underline-offset-4">My Account</a> and cancel the request within 30 days. After that period, our scheduled cleanup removes the account and its associated records from the database. For questions about separately stored recipe photos, contact us using the email below.</p>
      </section>

      <section class={sectionLayout}>
        <h2 class={headingLayout}>Your rights and contact</h2>
        <p>To request access, correction, erasure, restriction, or a portable copy of your data, or to object to processing where applicable, email <a href="mailto:privacy@rosemary-n-thyme.com" class="wrap-anywhere underline underline-offset-4">privacy@rosemary-n-thyme.com</a>.</p>
        <p>You can also lodge a complaint with a data protection authority. In Croatia, this is the <a href="https://azop.hr/" class="underline underline-offset-4">Croatian Personal Data Protection Agency (AZOP)</a>.</p>
      </section>
    </main>
  )
}
