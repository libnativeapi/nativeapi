#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."

# Keep the command build available for node:wasi and standalone runtimes.
options=(--swift-sdk swift-6.4.2-RELEASE_wasm --scratch-path .build/windows)
swift build "${options[@]}" -Xcc -DNATIVEAPI_WASI_WEB \
  -Xswiftc -Xclang-linker -Xswiftc -mexec-model=reactor \
  -Xlinker --export=__main_argc_argv -Xlinker --export=nativeapi_window_attach
products=$(swift build "${options[@]}" --show-bin-path)
exec node scripts/verify-browser.mjs "$products/SwiftWasiExample.wasm" "$@"
