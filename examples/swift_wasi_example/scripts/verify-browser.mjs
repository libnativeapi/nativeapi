#!/usr/bin/env node
import { createServer } from 'node:http';
import { existsSync, readFileSync } from 'node:fs';
import { spawn } from 'node:child_process';
import { delimiter, resolve, dirname, extname } from 'node:path';
import { fileURLToPath } from 'node:url';

const __dirname = dirname(fileURLToPath(import.meta.url));
const exampleDir = resolve(__dirname, '..');
const webDir = resolve(exampleDir, 'web');

function resolveWasmPath() {
  const file = process.argv.slice(2).find(arg => arg !== '--serve');
  if (file) {
    return resolve(process.cwd(), file);
  }
  const candidates = [
    resolve(exampleDir, '.build/out/Products/Release-webassembly-wasm32/SwiftWasiExample.wasm'),
    resolve(exampleDir, '.build/out/Products/Debug-webassembly-wasm32/SwiftWasiExample.wasm'),
    resolve(exampleDir, '.build/wasm32-unknown-wasip1/release/SwiftWasiExample.wasm'),
    resolve(exampleDir, '.build/wasm32-unknown-wasip1/debug/SwiftWasiExample.wasm'),
  ];
  for (const candidate of candidates) {
    if (existsSync(candidate)) return candidate;
  }
  throw new Error('SwiftWasiExample.wasm not found. Build it first.');
}

function findChrome() {
  const candidates = [
    process.env.CHROME_BIN,
    '/Applications/Google Chrome.app/Contents/MacOS/Google Chrome',
    '/Applications/Chromium.app/Contents/MacOS/Chromium',
    'google-chrome',
    'chromium',
    'chromium-browser',
  ].filter(Boolean);
  const paths = (process.env.PATH || '').split(delimiter);
  for (const bin of candidates) {
    if (bin.includes('/') ? existsSync(bin) : paths.some(dir => existsSync(resolve(dir, bin)))) {
      return bin;
    }
  }
  throw new Error('Chrome not found. Set CHROME_BIN to its executable path.');
}

const wasmPath = resolveWasmPath();
const mimeTypes = {
  '.html': 'text/html; charset=utf-8',
  '.js': 'text/javascript; charset=utf-8',
  '.css': 'text/css; charset=utf-8',
  '.wasm': 'application/wasm',
};

let resolveResult;
const resultPromise = new Promise((r) => {
  resolveResult = r;
});

const server = createServer((req, res) => {
  const urlPath = (req.url || '/').split('?')[0];
  if (req.method === 'POST' && urlPath === '/__result') {
    let body = '';
    req.setEncoding('utf8');
    req.on('data', (chunk) => {
      body += chunk;
    });
    req.on('end', () => {
      res.writeHead(204);
      res.end();
      try {
        resolveResult(JSON.parse(body));
      } catch (err) {
        resolveResult({ passed: false, exitCode: -1, error: String(err) });
      }
    });
    return;
  }

  let filePath;
  if (urlPath === '/' || urlPath === '/index.html') {
    filePath = resolve(webDir, 'index.html');
  } else if (['/wasi-shim.js', '/windows.js'].includes(urlPath)) {
    filePath = resolve(webDir, urlPath.slice(1));
  } else if (
    [
      '/window-host.js',
      '/window-host.css',
      '/application-host.js',
      '/clipboard-host.js',
      '/file-dialog-host.js',
      '/message-dialog-host.js',
      '/url-opener-host.js',
    ].includes(urlPath)
  ) {
    filePath = resolve(exampleDir, '../../core/web', urlPath.slice(1));
  } else if (urlPath === '/SwiftWasiExample.wasm') {
    filePath = wasmPath;
  } else {
    res.writeHead(404);
    res.end('Not found');
    return;
  }
  const data = readFileSync(filePath);
  res.writeHead(200, { 'Content-Type': mimeTypes[extname(filePath)] || 'application/octet-stream' });
  res.end(data);
});

await new Promise((r) => server.listen(0, '127.0.0.1', r));
const { port } = server.address();
if (process.argv.includes('--serve')) {
  console.log(`http://127.0.0.1:${port}/`);
  await new Promise(resolve => server.once('close', resolve));
  process.exit(0);
}
const url = `http://127.0.0.1:${port}/?report=1`;

const chrome = findChrome();
const child = spawn(
  chrome,
  [
    '--headless=new',
    '--no-sandbox',
    '--disable-gpu',
    '--disable-background-networking',
    '--no-first-run',
    url,
  ],
  { stdio: ['ignore', 'pipe', 'pipe'] },
);

let chromeStderr = '';
child.stderr.on('data', (chunk) => {
  chromeStderr += chunk.toString();
});

const timeout = setTimeout(() => {
  resolveResult({
    passed: false,
    exitCode: -1,
    error: `Timed out waiting for browser result.\nChrome stderr:\n${chromeStderr}`,
  });
}, 30000);

try {
  const result = await resultPromise;
  clearTimeout(timeout);
  console.log(`Browser exitCode=${result.exitCode} passed=${result.passed}`);
  if (result.stdout) console.log(result.stdout.trim());
  if (result.stderr) console.error('--- stderr ---\n' + result.stderr.trim());
  if (result.error) console.error('ERROR:', result.error);
  if (!result.passed) {
    process.exitCode = 1;
  }
} finally {
  child.kill('SIGTERM');
  server.close();
}
