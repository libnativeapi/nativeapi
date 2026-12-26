import {
  defaultLocale,
  getMessages,
  githubUrl,
  homeLocaleRedirectScript,
  locales,
  localizedPath,
  type Locale,
} from './i18n'
import cards from './og.json'

export const siteUrl = new URL(
  import.meta.env.VITE_SITE_URL ||
    'https://nativeapi-website.lijy91.workers.dev',
).origin
const language = { en: 'en', ja: 'ja', zh: 'zh-Hans' }
const ogLocale = { en: 'en_US', ja: 'ja_JP', zh: 'zh_CN' }

export function pageUrl(locale: Locale, path: string) {
  return siteUrl + localizedPath(locale, path)
}

export function alternates(
  path: string,
  available: readonly Locale[] = locales,
) {
  const fallback = available.includes(defaultLocale)
    ? defaultLocale
    : available[0]
  return [
    ...available.map((locale) => ({
      rel: 'alternate',
      hrefLang: language[locale],
      href: pageUrl(locale, path),
    })),
    { rel: 'alternate', hrefLang: 'x-default', href: pageUrl(fallback, path) },
  ]
}

interface PageOptions {
  locale: Locale
  path: string
  title: string
  description: string
  available?: readonly Locale[]
  contentLocale?: Locale
  article?: boolean
}

export function pageHead({
  locale,
  path,
  title,
  description,
  available,
  contentLocale = locale,
  article = false,
}: PageOptions) {
  const url = pageUrl(locale, path)
  const canonical = pageUrl(contentLocale, path)
  const image = siteUrl + '/' + cards[locale].file
  const alt = 'NativeAPI — ' + cards[locale].title
  const meta: Record<string, string>[] = [
    { title },
    { name: 'description', content: description },
    { property: 'og:site_name', content: 'NativeAPI' },
    { property: 'og:type', content: article ? 'article' : 'website' },
    { property: 'og:title', content: title },
    { property: 'og:description', content: description },
    { property: 'og:url', content: url },
    { property: 'og:locale', content: ogLocale[locale] },
    { property: 'og:image', content: image },
    { property: 'og:image:type', content: 'image/png' },
    { property: 'og:image:width', content: '1200' },
    { property: 'og:image:height', content: '630' },
    { property: 'og:image:alt', content: alt },
    { name: 'twitter:card', content: 'summary_large_image' },
    { name: 'twitter:title', content: title },
    { name: 'twitter:description', content: description },
    { name: 'twitter:image', content: image },
    { name: 'twitter:image:alt', content: alt },
  ]
  if (locale !== contentLocale)
    meta.push({ name: 'robots', content: 'noindex, follow' })

  const graph: Record<string, unknown>[] = [
    {
      '@type': article ? 'TechArticle' : 'WebPage',
      name: title,
      headline: title,
      description,
      url,
      image,
      inLanguage: language[contentLocale],
      isPartOf: { '@type': 'WebSite', name: 'NativeAPI', url: siteUrl + '/' },
    },
  ]
  if (path === '/') {
    graph.push(
      {
        '@type': 'SoftwareSourceCode',
        name: 'NativeAPI',
        url,
        image,
        description,
        codeRepository: githubUrl,
        license: githubUrl + '/blob/main/LICENSE',
        programmingLanguage: [
          'C++',
          'Dart',
          'Rust',
          'C#',
          'JavaScript',
          'TypeScript',
          'Python',
          'Go',
          'Swift',
        ],
      },
      {
        '@type': 'FAQPage',
        inLanguage: language[locale],
        mainEntity: getMessages(locale).home.faqs.map(
          ({ question, answer }) => ({
            '@type': 'Question',
            name: question,
            acceptedAnswer: { '@type': 'Answer', text: answer },
          }),
        ),
      },
    )
  }
  const json = JSON.stringify({
    '@context': 'https://schema.org',
    '@graph': graph,
  }).replace(/</g, '\\u003c')
  return {
    meta,
    links: [
      { rel: 'canonical', href: canonical },
      ...alternates(path, available),
    ],
    scripts: [{ type: 'application/ld+json', children: json }],
  }
}

export function homeHead(locale: Locale) {
  const head = pageHead({ locale, path: '/', ...getMessages(locale).metadata })
  if (locale !== defaultLocale) return head
  return {
    ...head,
    scripts: [...head.scripts, { children: homeLocaleRedirectScript() }],
  }
}
