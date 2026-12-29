// Offline renderer. Keep the PNGs in public/ so crawlers never need JavaScript.
import { execFileSync } from 'node:child_process'
import { mkdtempSync, readFileSync, rmSync, writeFileSync } from 'node:fs'
import { tmpdir } from 'node:os'
import { join } from 'node:path'
import { pathToFileURL } from 'node:url'

const chrome =
  process.env.CHROME_PATH ||
  (process.platform === 'darwin'
    ? '/Applications/Google Chrome.app/Contents/MacOS/Google Chrome'
    : 'google-chrome')
const mark = readFileSync('src/assets/nativeapi.svg', 'utf8')
const font = readFileSync(
  'node_modules/@fontsource-variable/geist/files/geist-latin-wght-normal.woff2',
).toString('base64')
const cards = JSON.parse(readFileSync('src/lib/og.json', 'utf8'))

function card(lang, title) {
  return `<!doctype html><html lang="${lang}"><meta charset="utf-8">
  <style>
    @font-face { font-family: Geist; src: url(data:font/woff2;base64,${font}) }
    body {
      margin: 0; width: 1200px; height: 630px; overflow: hidden;
      font-family: Geist, system-ui, sans-serif; color: #19181f;
      background: linear-gradient(130deg, #f6f5ff, #fff 54%, #f5f2ff);
    }
    main { position: relative; padding: 136px 0 0 108px }
    aside { position: absolute; top: -225px; right: -120px; opacity: .066 }
    aside svg { width: 555px; height: 555px }
    header { display:flex; align-items:center; gap:14px; margin-left:-6px;
      font-size:82px; letter-spacing:-.052em; font-weight: 835; line-height:1 }
    header svg { width:104px; height:104px }
    h1 { font-size:48px; font-weight:780; line-height:1.3; letter-spacing:-.035em; margin:39px 0 20px }
    :lang(zh) h1, :lang(ja) h1 { letter-spacing:-.02em }
    :lang(ja) h1 { font-size:44px }
    p { margin:0; color:#575566; font-size:28px; font-weight:500; letter-spacing:-.02em }
    footer { margin-top:52px; display:flex; align-items:center; gap:20px;
      font-size:24px; letter-spacing:-.02em; font-weight:600; color:#5940cd }
    i { background:#c7bdf7; width:5px; height:5px; border-radius:50% }
  </style>
  <aside>${mark}</aside>
  <main><header>${mark}nativeapi</header>
    <h1>${title}</h1>
    <p>Dart / Flutter · Rust · C# · JavaScript / TypeScript · Python · Go · Swift</p>
    <footer>macOS<i></i>Windows<i></i>Linux<i></i>Android<i></i>iOS<i></i>HarmonyOS PC<i></i>WASI</footer>
  </main></html>`
}

const temp = mkdtempSync(join(tmpdir(), 'nativeapi-og-'))
try {
  for (const [lang, { title, file: image }] of Object.entries(cards)) {
    const file = join(temp, lang + '.html')
    writeFileSync(file, card(lang, title))
    execFileSync(
      chrome,
      [
        '--headless',
        '--disable-gpu',
        '--disable-background-networking',
        '--force-device-scale-factor=1',
        '--window-size=1200,630',
        '--hide-scrollbars',
        '--no-first-run',
        '--no-default-browser-check',
        '--user-data-dir=' + join(temp, lang),
        '--virtual-time-budget=1000',
        '--screenshot=' + join(process.cwd(), 'public', image),
        pathToFileURL(file).href,
      ],
      { stdio: 'pipe', timeout: 30000 },
    )
    console.log(image)
  }
} finally {
  rmSync(temp, { recursive: true, force: true, maxRetries: 3 })
}
