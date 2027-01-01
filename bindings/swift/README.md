# nativeapi for Swift

Native APIs for Swift on macOS, Windows, Linux, iOS and Android, backed by the libnativeapi C ABI.
The generated API covers windows, views, menus, tray icons, displays, keyboard,
dialogs, preferences, storage and the other APIs currently exposed by the C ABI.

This is a source-checkout binding: the Swift package compiles the workspace's
`core/` submodule directly through SwiftPM (no CMake step and no separate
native library at runtime). It is not published as a standalone Swift package
yet.

## Requirements

- macOS 11 or later, Windows with the official Swift toolchain and Visual
  Studio C++ build tools, or Linux with GTK 4 (or GTK 3 via
  `NATIVEAPI_LINUX_BACKEND=GTK3`), X11 and XI development packages
- Swift 5.9 or later (Xcode 15+); the package builds in Swift 5 language mode
- The `core` submodule checked out:

```bash
git clone --recursive https://github.com/libnativeapi/nativeapi.git
# or, in an existing checkout:
git submodule update --init core
```

## Use from SwiftPM

Add the checkout as a path dependency. The package name is `NativeAPI`, which
also names the product:

```swift
dependencies: [
  .package(name: "NativeAPI", path: "../nativeapi/bindings/swift")
],
targets: [
  .executableTarget(
    name: "MyApp",
    dependencies: [.product(name: "NativeAPI", package: "NativeAPI")]
  )
]
```

```swift
import NativeAPI

let window = Window.create()
window?.setTitle("My Swift App")
window?.setSize(Size(width: 900, height: 600), animate: false)
window?.center()
window?.show()
```

Build and test the package itself from `bindings/swift`:

```bash
swift build
swift test
```

On Windows, default Git checkouts build directly without Developer Mode,
POSIX symlinks, or manual `mklink /J` junctions:

```powershell
swift build
swift test
```

The Windows target compiles the Win32 backend, without the optional WinUI 3
layer. Core is compiled into the Swift executable, which links the Windows
system libraries.
Use a Swift version compatible with the installed MSVC headers. Swift 6.4.2
has been used for the Windows source build.

### SwiftUI hosts on macOS

Run `swift run --package-path examples/swift_host_example` from the workspace root.
The [SwiftUI host example](../../examples/swift_host_example/README.md) covers
window-local anchors, non-activating overlays, shortcut recording, and rendering
one icon for a native menu and its submenu. Its component code imports only
`SwiftUI` and `NativeAPI`.

### Filtering modules

`Package.swift` reads `NATIVEAPI_INCLUDE_MODULES` and `NATIVEAPI_EXCLUDE_MODULES`
(comma- or semicolon-separated `core/src/` stems) and trims both `CNativeAPI`
and `NativeAPI` together:

```bash
# Exclude specific modules (e.g. Mac App Store builds)
NATIVEAPI_EXCLUDE_MODULES="accessibility_manager,keyboard_monitor" swift build

# Include only selected modules (transitive local #include dependencies are resolved automatically)
NATIVEAPI_INCLUDE_MODULES="tray_icon,shortcut_manager" swift build

# Combine both
NATIVEAPI_INCLUDE_MODULES="application,window,tray_icon,shortcut_manager" \
NATIVEAPI_EXCLUDE_MODULES="keyboard_monitor" swift build
```

Excluded modules are omitted from `CNativeAPI` and `NativeAPI`, and define
`NATIVEAPI_EXCLUDE_<UPPER_NAME>` for both C/C++ and Swift.

## Build for iOS and Android

From `bindings/swift`, select the iOS SDK with Xcode or use an installed Swift
SDK for Android. For example, these commands build for an Apple Silicon
simulator and an arm64 Android device.

```bash
NATIVEAPI_MOBILE_PRESET=1 swift build --triple arm64-apple-ios15.0-simulator \
  --sdk "$(xcrun --sdk iphonesimulator --show-sdk-path)"
NATIVEAPI_MOBILE_PRESET=1 swift build --swift-sdk aarch64-unknown-linux-android23
```

The optional preset adds `tray_icon`, `tray_manager`, `window_taskbar`,
`launch_at_login`, `screen_capturer`, `screen_recorder` and `audio_capturer` to
the exclusion list. For OpenHarmony, pass the same environment to
`scripts/build-ohos.sh` and the CMake configure step.

Android hosts that drive their own UI loop should call
`Application.shared.installMainQueue()` on the UI thread after its `ALooper`
is ready. Create `RunLoopTimer` instances on that thread as well.

## Build for WASI (and Browser)

`Package.swift` selects the platform implementation target via SwiftPM target
conditions (`.when(platforms:)`), so cross-compiling to single-threaded WASI
(`wasm32-unknown-wasip1`) works directly from macOS or Linux using the open-source
Swift 6.4+ toolchain and matching WebAssembly Swift SDK:

```bash
cd bindings/swift
swiftly run +6.4.2 swift build --swift-sdk swift-6.4.2-RELEASE_wasm --target NativeAPI
```

The WASI build compiles `core/src/platform/wasi/` with no threading
dependencies or unsafe compiler flags. The resulting standard WASI Preview 1
`.wasm` runs
both in WASI runtimes (`wasmkit`, `wasmtime`, Node.js `node:wasi`) and in
standard browsers through a `wasi_snapshot_preview1` shim without COOP/COEP
headers. See [examples/swift_wasi_example](../../examples/swift_wasi_example)
for the portable command and the optional browser reactor with multiple DOM
windows. The reactor uses the [NativeAPI window host](../../core/docs/wasi.md#browser-windows-opt-in).

## Build for HarmonyOS PC

Use Swift 6.4.2 with its ARM64 Static Linux SDK and DevEco Studio's HarmonyOS
NDK (API 26 is used by the SwiftUIPort HAP). Build the generated Swift binding
against the extracted ARM64 sysroot:

```sh
bash scripts/build-ohos.sh /path/to/musl-1.2.5.sdk/aarch64 /path/to/swift-objects
```

The script produces `NativeAPI.o` and `NativeAPI.swiftmodule`. Set
`SWIFT_TOOLCHAIN_BIN` to the Swift 6.4.2 toolchain's `usr/bin` to use it
without Swiftly. Pass the output directory and `Sources/CNativeAPI/include`
as Swift import paths when compiling the consumer.

In the HAP's CMake project, add `bindings/swift/ohos` with `add_subdirectory`
and link `nativeapi_swift_ohos`, `NativeAPI.o`, and the Swift runtime into the
UIAbility's shared library. CMake builds the core with the HarmonyOS NDK.
The N-API module calls `nativeapi::ohos::Initialize(env)` on the ArkTS UI
thread before using NativeAPI. Attach the `UIAbilityContext` with
`AttachContext` in `onCreate` and release it with `DetachContext` in
`onDestroy`. Include `ohos_runtime.h` for these functions.

This workflow uses the Static Linux SDK for Swift objects and the HarmonyOS
NDK for the native host. The desktop SwiftPM workflow above uses the host SDK.

To compare the Swift binding against the OpenHarmony `text-metrics` smoke
test, measure on the UI thread once the window and its content are attached.
This calls the native C ABI directly. Compare the output with the first
label in the smoke test, using the same device and font scale.

```swift
import NativeAPI

let options = TextLayoutOptions(
  fontSize: 13, fontWeight: 400, italic: false, maxWidth: 124, lineLimit: 2,
  lineHeight: 0, lineSpacing: 0, tracking: 0, scaleFactor: 0, textAlignment: .start)
let metrics = NativeAPI.View.measureTextLayout("First line\nSecond line", options: options)
print(metrics.valid, metrics.lineCount, metrics.firstBaseline, metrics.lastBaseline)
```

## API conventions

- **Constructors and factories** are static, and return `nil` when the native
  side fails: `Window.create()`, `Preferences.createWithScope("my-app")`,
  `DisplayManager.shared.getPrimary()`.
- **Singletons** are `.shared` instances: `Application.shared`,
  `DisplayManager.shared`, `Clipboard.shared`. They hold no owned handle.
- **Owned handles.** Every object returned by a constructor, getter, factory or
  list owns one reference. `dispose()` releases it immediately (call it on the
  UI thread). `deinit` otherwise hands the handle to
  `native_handle_finalize`, which returns to the UI thread before releasing,
  so dropping a reference from another thread is safe. Single-threaded WASI
  releases directly because a wasm32 pointer cannot hold a 64-bit handle.
- **Derived views** subclass their base: `Label`, `Button`, `TextField` and
  `ImageView` are `View` subclasses, and `Label` can be passed to
  `View.addSubview`. Each subclass releases with its own C function.
- **Structs** are Swift value types with memberwise initializers. Optional
  fields default to `nil` and string lists to `[]`. `Color` also carries the
  named constants (`Color.black`) and helpers (`Color.fromHex`, `color.toRgba()`).
- **Enums** are `CInt`-backed Swift enums. Unknown values fall back to the
  first case rather than trapping. `ModifierKey` is an `OptionSet` because the
  core treats it as a bitmask: pass combinations like `[.meta, .shift]`.
- **Strings** are copied in both directions; the binding handles the native
  allocations.

```swift
guard let preferences = Preferences.createWithScope("my-app") else { exit(1) }
defer { preferences.dispose() }

if preferences.set("theme", value: "dark") {
  print(preferences.get("theme", defaultValue: "system") ?? "system")
}
```

## JSON bridge (`NativeJSON`)

`NativeJSON` provides a minimal, Swift-only `Codable` JSON bridge
(`NativeJSON.encode(_:)` and `NativeJSON.decode(_:from:)`) that exposes only
Swift standard library types (`[UInt8]` and `Sequence` of `UInt8`, including
`Foundation.Data`) without adding any C/C++ core ABI.

Tradeoffs:
- Internally delegates to `Foundation` / `FoundationEssentials` `JSONEncoder`
  and `JSONDecoder` using default settings, creating a fresh coder per call to
  avoid mutable shared state.
- Compiled only on targets where `Foundation` or `FoundationEssentials` is
  importable (WASI builds without Foundation omit `NativeJSON`).
- Callers that need custom key/date strategies or encoder configuration should
  use `JSONEncoder` / `JSONDecoder` directly.

## Secure storage on macOS

`SecureStorage` uses only the [Data Protection Keychain](https://developer.apple.com/documentation/technotes/tn3137-on-mac-keychains).
It never searches or migrates login keychain entries, and does not enable iCloud sync.
Plan for users to sign in again after upgrading.

Run in a user session. Sign and provision the host executable with its
`com.apple.application-identifier` entitlement. Use distinct app identifiers for
development and production. Each host reads and writes its own private access
group, even when both use the same scope and key. An unprovisioned test runner
can report `AccessDenied` even when the OS supports secure storage.

Interaction is allowed by default. Disable it on the instance used by background
tasks before starting work. Accessibility controls when an item can be decrypted.

```swift
if let store = SecureStorage.createWithScope("example.credentials") {
    store.setInteractionAllowed(false)
    store.setAccessibility(.whenUnlockedThisDeviceOnly)
    let result = store.read("provider.fixture")
    // Check result.status before using result.value.
}
```

Only `NotFound` indicates a missing key. A locked keychain or a required prompt
can produce `AccessDenied` during silent access. If the system cannot enforce
silent access, reads fail with `Unsupported`. Writes return false on failure.
Use a separate interactive instance for user-initiated operations.

## Events and callbacks

An event source exposes `addListener` and `removeListener`. The closure runs
synchronously on the UI thread and receives a typed enum whose payload is
already copied or retained, so it is safe to capture:

```swift
let listener = window.addListener { event in
  switch event {
  case .closeRequested(_, let request):
    // A close request can be vetoed or answered later.
    if request?.isCancelable == true {
      _ = request?.cancel()
    }
  case .moved(_, let position):
    print("moved to \(position.x), \(position.y)")
  default:
    break
  }
}

_ = window.removeListener(listener)
```

`addListener` returns a `ListenerId`; `0` means registration failed. The
closure context is released through the C ABI's `release_user_data` hook, so
removing the listener (or destroying its owner) reclaims it.

Callbacks that the core invokes once, such as `Clipboard.readText` or
`WindowManager.shared.setWillShowHook`, take ordinary escaping closures. Their
payload arguments are borrowed for the duration of the closure and copied into
Swift values by the binding. For payload-carrying callbacks the binding
completes the native delivery token after the closure returns.

## Threads

Create, use and release native objects on the UI thread. UI work belongs there;
use `DispatchQueue.main.async` to return to it from another queue. Console tools
can run the native loop with:

```swift
let exitCode = Application.shared.runWithWindow(window)
```

On macOS the OS owns the main thread; initialize the binding there.

## Examples

The examples are standalone SwiftPM packages that depend on
`../../bindings/swift`:

```bash
cd examples/swift_window_example
swift run SwiftWindowExample            # close the window to exit
swift run SwiftWindowExample --smoke    # self-closing check

cd examples/swift_display_example
swift run
```

| Example | nativeapi features |
| --- | --- |
| [Window](../../examples/swift_window_example) | Window creation, title, size, centering, event listeners, application loop. |
| [Display](../../examples/swift_display_example) | Display enumeration, geometry, work areas, scale and primary display. |
| [WASI](../../examples/swift_wasi_example) | Single-threaded WASI (`wasm32-unknown-wasip1`) executable running in both WASI runtimes and browsers. |

## Generation

From the workspace root:

```bash
./codegen bindings --lang swift
./codegen check --lang swift
```

The generated files live in `Sources/NativeAPI/` (mirroring `core/src/`, so
`foundation/geometry.h` becomes `Foundation/Geometry.swift`) and start with
`AUTO-GENERATED. DO NOT EDIT.`. `Sources/NativeAPI/Support.swift`, the thin
per-file forwarding shims under `Sources/CNativeAPI*/CoreSources/`, and the
mirrored WASI compatibility headers under `WasiCompat/` are generated as well.
`Package.swift`, `Sources/CNativeAPI/include/nativeapi.h` (which includes
`../../../../../core/include/nativeapi.h` directly without symlinks), the tests
and the examples are hand-written.

## Contributing

Development happens in [nativeapi](https://github.com/libnativeapi/nativeapi), which holds every binding and the code generator and checks out the core library as a submodule:

```bash
git clone --recursive https://github.com/libnativeapi/nativeapi.git
```

Files marked `AUTO-GENERATED. DO NOT EDIT.` are generated from the C++ headers in [nativeapi-core](https://github.com/libnativeapi/nativeapi-core). To change the C++ API or platform implementations, open a pull request **only** in [nativeapi-core](https://github.com/libnativeapi/nativeapi-core) — maintainers will regenerate and sync the main repository after merge. Do **not** open pull requests in `libnativeapi/nativeapi` that only bump the `core` submodule pointer or update generated binding/reference files; only open a PR in the main repo if you modified hand-written (non-generated) code under `bindings/`, `tools/codegen/`, `specs/`, `examples/`, or `website/`.

Report all bugs and feature requests in [nativeapi issues](https://github.com/libnativeapi/nativeapi/issues). Include the affected package or binding, its version, your operating system, and a minimal reproduction.
