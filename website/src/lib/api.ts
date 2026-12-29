import { notFound } from '@tanstack/react-router'
import index from '@/content/api-gen/index.json'
import { localizedPath, type Locale } from '@/lib/i18n'
import { pageHead } from '@/lib/seo'

/*
 * The API reference, compiled by scripts/build-api.mjs from the JSON that
 * ./codegen writes into content/api/. Signatures arrive as highlighted HTML,
 * doc comments as HTML rendered from their Markdown.
 */

export interface ApiLanguage {
  id: string
  label: string
}

export interface ApiItemSummary {
  key: string
  anchor: string
  kind: ApiItemKind
  summary?: string
  languages: string[]
}

export interface ApiModuleSummary {
  id: string
  header: string
  items: ApiItemSummary[]
}

export type ApiItemKind = 'class' | 'singleton' | 'struct' | 'enum' | 'event' | 'alias'

export type ApiMemberKind =
  | 'constructor'
  | 'method'
  | 'static'
  | 'listener'
  | 'field'
  | 'constant'
  | 'variant'

export interface ApiDoc {
  summary?: string
  details?: string
  params: { name: string, html?: string }[]
  returns?: string
  notes: { kind: string, html?: string }[]
}

export interface ApiSignature {
  name: string
  html: string
}

export interface ApiMember {
  key: string
  anchor: string
  kind: ApiMemberKind
  parent?: string
  doc?: ApiDoc
  signatures: Record<string, ApiSignature>
}

export interface ApiItem {
  key: string
  anchor: string
  kind: ApiItemKind
  doc?: ApiDoc
  signatures: Record<string, ApiSignature>
  members: ApiMember[]
}

export interface ApiModule {
  id: string
  header: string
  items: ApiItem[]
}

interface ApiIndex {
  languages: ApiLanguage[]
  modules: ApiModuleSummary[]
}

export const apiIndex = index as unknown as ApiIndex

/** The binding a bare /api link opens. */
export const defaultApiLanguage = 'dart'

export const apiLanguageStorageKey = 'nativeapi-api-language'

const moduleLoaders = import.meta.glob('../content/api-gen/modules/*.json', {
  import: 'default',
}) as Record<string, () => Promise<ApiModule>>

export function apiLanguage(id: string) {
  return apiIndex.languages.find(language => language.id === id)
}

export function isApiLanguage(id: string) {
  return apiLanguage(id) !== undefined
}

export async function loadApiModule(lang: string, id: string): Promise<ApiModule> {
  const loader = moduleLoaders[`../content/api-gen/modules/${id}.json`]
  if (!isApiLanguage(lang) || !loader) throw notFound()
  return loader()
}

export function apiPath(locale: Locale, lang?: string, module?: string, anchor?: string) {
  const path = ['/api', lang, module].filter(Boolean).join('/')
  return `${localizedPath(locale, path)}${anchor ? `#${anchor}` : ''}`
}

/** Where `key` (an item or member key) lives: its module and anchor. */
export function findApiSymbol(key: string) {
  const owner = key.split('::')[0]
  for (const module of apiIndex.modules) {
    const item = module.items.find(entry => entry.key === owner)
    if (item) return { module: module.id, anchor: item.anchor }
  }
  return undefined
}

/** Title, description and hreflang links of an API page. */
export function apiHead(locale: Locale, lang: string, module?: ApiModule) {
  const binding = apiLanguage(lang)
  if (!binding) return {}
  const { label } = binding
  const subject = module ? `${module.header} · ${label}` : label
  const reference = {
    en: 'API reference',
    zh: 'API 参考',
    ja: 'API リファレンス',
  }[locale]
  const symbols = module?.items
    .flatMap(item => item.signatures[lang]?.name ?? [])
    .slice(0, 4)
    .join(locale === 'en' ? ', ' : '、')
  const description =
    module && symbols
      ? {
          en: `Explore ${module.header} in NativeAPI for ${label}. View signatures and documentation for ${symbols}.`,
          zh: `查阅 NativeAPI 的 ${label} 版 ${module.header} 模块，了解 ${symbols} 的签名和用法。`,
          ja: `NativeAPI の ${label} 向け ${module.header} で、${symbols} のシグネチャと使い方を確認できます。`,
        }
      : {
          en: `Browse NativeAPI modules, classes, methods, enums and events for ${label}.`,
          zh: `按模块查阅 NativeAPI 的 ${label} 接口，包括类、方法、枚举和事件。`,
          ja: `NativeAPI の ${label} 向けクラス、メソッド、列挙型、イベントをモジュールごとに参照できます。`,
        }
  return pageHead({
    locale,
    path: apiPath('en', lang, module?.id),
    title: `${subject} ${reference} — NativeAPI`,
    description: description[locale],
    article: !!module,
  })
}
