import { createFileRoute, notFound, redirect } from '@tanstack/react-router'
import { HomePage } from './index'
import { getGithubStats } from '@/lib/github-stats'
import { isLocale, type Locale } from '@/lib/i18n'
import { homeHead } from '@/lib/seo'

export const Route = createFileRoute('/$locale')({
  beforeLoad: ({ params }) => {
    if (params.locale === 'en') {
      throw redirect({ to: '/' })
    }
    if (!isLocale(params.locale)) {
      throw notFound()
    }
  },
  head: ({ params, matches }) =>
    isLocale(params.locale) && !matches.some(match => match.globalNotFound)
      ? homeHead(params.locale)
      : {},
  loader: () => getGithubStats(),
  component: LocalizedHomePage,
})

function LocalizedHomePage() {
  const { locale } = Route.useParams()
  const githubStats = Route.useLoaderData()
  return <HomePage locale={locale as Locale} githubStats={githubStats} />
}
