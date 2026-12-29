import { createFileRoute } from '@tanstack/react-router'
import { pageHead } from '@/lib/seo'
import { getSupportCopy } from './support/_components/support-copy'
import { SupportPage } from './support/_components/support-page'

const copy = getSupportCopy('en')

export const Route = createFileRoute('/support')({
  head: ({ matches }) =>
    matches.some(m => m.globalNotFound)
      ? {}
      : pageHead({
          locale: 'en',
          path: '/support',
          title: copy.metaTitle,
          description: copy.metaDescription,
        }),
  component: () => <SupportPage locale="en" />,
})
