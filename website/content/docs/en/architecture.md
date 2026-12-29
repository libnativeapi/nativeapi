# Architecture

nativeapi is one C++ library with generated bindings around it. A change to the native API is made once, in the core headers, and reaches every language by regenerating the bindings.

## The core

The public C++ headers in `core/` ([nativeapi-core](https://github.com/libnativeapi/nativeapi-core)) define the API shared by the bindings. Each platform chooses how to call system services. Desktop implementations use AppKit on macOS, Win32 on Windows and GTK on Linux. Android implementations can call the Android SDK through JNI, and iOS implementations can call UIKit from Objective-C++.

The design rules for the public API — the object model, naming, the event system, managers and the C ABI — live in [`specs/`](../../../../specs/README.md).

## The C ABI

Bindings call the core through a C ABI with handles for objects, plain structs for values and functions such as `native_window_set_title`. The generator produces this interface and an umbrella header from the C++ headers.

## Mobile host integration

In Flutter, the `cnativeapi` build hook compiles the native library and Flutter bundles it with the app through Native Assets. Once the library loads, Dart can call the core through FFI. The host app still owns the lifecycle, receives system callbacks and declares permissions. Modules that depend on these resources need the host to supply them.

Receiving a link and opening a link follow independent paths in the same app.

| Task | Call path | Requirements |
| --- | --- | --- |
| Receive a `myapp://` link | OS → app → `protocol_handler` plugin → core → Dart | Declare the scheme in the Android manifest or iOS Info.plist. The plugin forwards URLs at launch and while the app is running. |
| Open an external web page | Dart → `UrlOpener` → core → OS | The platform needs an outbound implementation. The Android backend in Dart package 0.6.4 is a stub, even with the inbound plugin installed. |

The OS can deliver a link before Dart starts. The plugin forwards it immediately so the core can retain the initial URL and dispatch subsequent events. See the [plugin setup guide](https://github.com/leanflutter/protocol_handler/blob/main/MIGRATION.md) and [inbound link tests on the Android emulator and iOS simulator](../../../../tools/gui/protocol_handler_verification.md).

### When the library loads but a feature fails

1. **Check the version and platform.** Read the platform notes for your release. Generated bindings include operations that some platforms still implement as stubs.
2. **Check the host.** The Android clipboard currently requires `NativeActivity` initialization. Receiving deep links in a regular `FlutterActivity` leaves the [clipboard runtime](../../../../specs/clipboard.md) uninitialized.
3. **Check the result.** Call `isSupported()` when available and handle failures from the operation itself. On Android with Dart package 0.6.4, `UrlOpener.instance.canOpen(url)` can return `true` for a valid HTTPS URL while `open(url).success` is `false`. Fall back to your app’s existing link handler in that case.

The [mobile roadmap #144](https://github.com/libnativeapi/nativeapi/issues/144) tracks pending work on [Android host integration](https://github.com/libnativeapi/nativeapi/issues/145), [iOS scene management](https://github.com/libnativeapi/nativeapi/issues/146) and [asynchronous URL opening](https://github.com/libnativeapi/nativeapi/issues/151).

## The generator

`tools/codegen` parses the headers with libclang into an intermediate representation, emits the C ABI from it, and then generates every binding from the same representation. Each generator follows its language's conventions — the same setter is `window.title = …` in Dart and Python, `set_title` in Rust, `SetTitle` in C# and Go, and `setTitle` in TypeScript.

```bash
./codegen            # C ABI, then all bindings
./codegen check      # verify nothing is stale (CI mode)
```

Generated files start with `AUTO-GENERATED. DO NOT EDIT.`; hand-written runtime code (event loops, memory management, widgets) lives next to them.

## The bindings

| Binding | How it reaches the C ABI |
| --- | --- |
| Dart / Flutter | `dart:ffi`; the `cnativeapi` build hook compiles the core |
| Rust | `cnativeapi` raw FFI under the safe `nativeapi` crate; `build.rs` compiles the core |
| C# | P/Invoke against a native library built with CMake |
| JavaScript / TypeScript | a Node-API addon with a typed TypeScript layer |
| Python | `ctypes` over a shared library — no compiled extension module |
| Go | cgo against a shared library built with CMake |
| Swift | SwiftPM compiles the core and Swift calls the C ABI through `CNativeAPI` |
