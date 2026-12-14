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

## Interactive multi-window example

With the same toolchain and SDK, run this from the example directory.

```bash
swiftly run +6.4.2 bash scripts/windows.sh --serve
```

Open the printed local URL. Swift creates a full-size workspace and a floating
settings window in one WASM instance. Drag the title bar, resize from the lower
right, or minimize and restore the panel. The checkbox keeps its state. The
example mounts HTML in each frame using the window ID. Reload to start over.

Run the headless browser checks with the same command without `--serve`.

```bash
swiftly run +6.4.2 bash scripts/windows.sh
```

The script builds the interactive reactor under `.build/windows` and leaves the
default command binary available for Node and wasmkit. The browser provides the
[window host](../../core/docs/wasi.md#browser-windows-opt-in) and drives the event
loop after Swift returns. This reactor requires the host imports.
