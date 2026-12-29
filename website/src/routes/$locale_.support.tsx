import { createFileRoute, notFound, redirect } from '@tanstack/react-router'
import { isLocale, type Locale } from '@/lib/i18n'
import { pageHead } from '@/lib/seo'
import { getSupportCopy } from './support/_components/support-copy'
import { SupportPage } from './support/_components/support-page'

export const Route = createFileRoute('/$locale_/support')({
  beforeLoad: ({ params }) => {
    if (params.locale === 'en') throw redirect({ to: '/support' })
    if (!isLocale(params.locale)) throw notFound()
  },
  head: ({ params, matches }) => {
    if (!isLocale(params.locale) || matches.some(m => m.globalNotFound))
      return {}
    const copy = getSupportCopy(params.locale)
    return pageHead({
      locale: params.locale,
      path: '/support',
      title: copy.metaTitle,
      description: copy.metaDescription,
    })
  },
  component: LocalizedSupportPage,
})

function LocalizedSupportPage() {
  const { locale } = Route.useParams()
  return <SupportPage locale={locale as Locale} />
}
