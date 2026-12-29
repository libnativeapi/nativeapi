import { createFileRoute } from '@tanstack/react-router'
import { apiIndex, apiPath } from '@/lib/api'
import { docsAvailableLocales, docsManifest, docsPath } from '@/lib/docs'
import { locales, type Locale } from '@/lib/i18n'
import { alternates, pageUrl, siteUrl } from '@/lib/seo'

function escapeXml(s: string) {
  return s
    .replaceAll('&', '&amp;')
    .replaceAll('"', '&quot;')
    .replaceAll('<', '&lt;')
    .replaceAll('>', '&gt;')
}

function sitemap() {
  const urls: string[] = []
  function add(path: string, languages: readonly Locale[] = locales) {
    const links = alternates(path, languages)
      .map(
        ({ hrefLang, href }) =>
          `<xhtml:link rel="alternate" hreflang="${hrefLang}" href="${escapeXml(href)}"/>`,
      )
      .join('')
    for (const lang of languages) {
      urls.push(
        `<url><loc>${escapeXml(pageUrl(lang, path))}</loc>${links}</url>`,
      )
    }
  }

  add('/')
  add('/support')
  urls.push(`<url><loc>${siteUrl}/brand-identity</loc></url>`)
  const slugs = new Set(
    Object.values(docsManifest.locales).flatMap((data) => data.slugs),
  )
  for (const slug of slugs)
    add(docsPath('en', slug), docsAvailableLocales(slug))
  for (const { id } of apiIndex.languages) {
    add(apiPath('en', id))
    for (const module of apiIndex.modules) add(apiPath('en', id, module.id))
  }
  return `<?xml version="1.0" encoding="UTF-8"?>
<urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9" xmlns:xhtml="http://www.w3.org/1999/xhtml">
${urls.join('\n')}
</urlset>`
}

export const Route = createFileRoute('/sitemap.xml')({
  server: {
    handlers: {
      GET: () =>
        new Response(sitemap(), {
          headers: {
            'Content-Type': 'application/xml; charset=utf-8',
            'Cache-Control': 'public, max-age=3600',
          },
        }),
    },
  },
})
