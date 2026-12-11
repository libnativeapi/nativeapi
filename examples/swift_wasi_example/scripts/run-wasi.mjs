#!/usr/bin/env node
import { readFileSync, existsSync } from 'node:fs';
import { resolve, dirname } from 'node:path';
import { fileURLToPath } from 'node:url';
import { WASI } from 'node:wasi';

const __dirname = dirname(fileURLToPath(import.meta.url));
const exampleDir = resolve(__dirname, '..');

function resolveWasmPath() {
  if (process.argv[2]) {
    return resolve(process.cwd(), process.argv[2]);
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
  throw new Error(
    'SwiftWasiExample.wasm not found. Build it first with:\n' +
      '  swiftly run +6.4.2 swift build --swift-sdk swift-6.4.2-RELEASE_wasm',
  );
}

const wasmPath = resolveWasmPath();
const wasi = new WASI({
  version: 'preview1',
  args: ['SwiftWasiExample.wasm', ...process.argv.slice(3)],
  env: {},
});

const bytes = readFileSync(wasmPath);
const { instance } = await WebAssembly.instantiate(bytes, {
  wasi_snapshot_preview1: wasi.wasiImport,
});

const exitCode = wasi.start(instance);
process.exit(typeof exitCode === 'number' ? exitCode : 0);
