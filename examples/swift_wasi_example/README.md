# Swift WASI Example

Builds a single-threaded `wasm32-unknown-wasip1` executable with Swift 6.4+ and runs the **same `.wasm` binary** in both a WASI runtime and a standard browser (no COOP/COEP headers or SharedArrayBuffer required).

## Build

Requires the open-source Swift 6.4.2 toolchain (e.g. via Swiftly) and the matching `swift-6.4.2-RELEASE_wasm` Swift SDK:

```bash
cd examples/swift_wasi_example
swiftly run +6.4.2 swift build --swift-sdk swift-6.4.2-RELEASE_wasm
```

## Run in a WASI runtime

With Swift's bundled `wasmkit`:

```bash
swiftly run +6.4.2 wasmkit run .build/out/Products/Debug-webassembly-wasm32/SwiftWasiExample.wasm
```

Or with Node.js built-in `node:wasi`:

```bash
node scripts/run-wasi.mjs
```

## Run in a browser

Automated verification in headless Chrome:

```bash
node scripts/verify-browser.mjs
```

The browser runner (`web/index.html` + `web/wasi-shim.js`) loads the exact same `SwiftWasiExample.wasm` binary using a minimal zero-dependency `wasi_snapshot_preview1` shim.
