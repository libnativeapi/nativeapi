# cnativeapi

Raw Dart FFI bindings to the C API of [libnativeapi](https://github.com/libnativeapi/nativeapi-core), generated with [ffigen](https://pub.dev/packages/ffigen).

> This package provides low-level FFI bindings and is typically used as an internal dependency of [`nativeapi`](https://pub.dev/packages/nativeapi). You generally don't need to depend on it directly.

It is a plain Dart package and does not depend on Flutter. Its [build hook](https://dart.dev/tools/hooks) (`hook/build.dart`) compiles the nativeapi core into a shared library whenever a Dart or Flutter app that depends on it is built, and every function is an `@Native` external bound to that library.

## Platform Support

| Android | iOS | Linux | macOS | Windows |
|:-------:|:---:|:-----:|:-----:|:-------:|
| ✅ | ✅ | ✅ | ✅ | ✅ |

Building needs a C++17 toolchain for the target: Xcode on macOS and iOS, the Android NDK, Visual Studio on Windows, and on Linux clang or GCC plus the GTK 3, X11 and Xi development packages (found with `pkg-config`).

### Leaving the library out on some platforms

An app that uses nativeapi on only some of its platforms can skip building and bundling the native library on the others. List them in the app's `pubspec.yaml`, or in the workspace root's if the app is in a pub workspace:

```yaml
hooks:
  user_defines:
    cnativeapi:
      skip_platforms: [android, ios]
```

The names are `android`, `ios`, `linux`, `macos` and `windows`. On a skipped platform, importing the package works, but calling into nativeapi throws an `ArgumentError`, so guard those calls with a platform check.

### Enabling the WinUI 3 backend on Windows

On Windows, the build hook compiles the Win32 backend by default. An app can opt in to `nativeapi-core`'s WinUI 3 backend (`ContentDialog` message dialogs, `MenuFlyout` menus, WinUI 3 views, `AppWindow` title-bar colors and `AppNotifications`) in its `pubspec.yaml` (or the pub workspace root's):

```yaml
hooks:
  user_defines:
    cnativeapi:
      winui3: true
```

When enabled on Windows, the hook restores the pinned Windows App SDK 1.6, C++/WinRT and WebView2 NuGet packages once into its shared build directory, generates the C++/WinRT projections, compiles core with `NATIVEAPI_ENABLE_WINUI3`, and bundles `Microsoft.WindowsAppRuntime.Bootstrap.dll` beside the executable. Target machines must have the [Windows App Runtime 1.6](https://learn.microsoft.com/en-us/windows/apps/windows-app-sdk/downloads-archive) installed, and the host executable should declare `PerMonitorV2` DPI awareness in its manifest (enabled by default in Flutter's Windows runner). On other platforms this setting is ignored.

### Filtering modules

An app can include only specific `core/src/` module stems (automatically resolving transitive local `#include` dependencies) or exclude unwanted modules and sub-features in `pubspec.yaml` (or via `NATIVEAPI_INCLUDE_MODULES` / `NATIVEAPI_EXCLUDE_MODULES` environment variables):

```yaml
hooks:
  user_defines:
    cnativeapi:
      exclude_modules: [accessibility_manager, keyboard_monitor, shortcut_media]
      # or include_modules: [tray_icon, shortcut_manager]
```

Each excluded entry `<name>` omits matching core sources and defines `NATIVEAPI_EXCLUDE_<UPPER_NAME>=1` (for example, `shortcut_media` omits macOS media-key `CGEventTap` / `IOHIDCheckAccess` symbols while keeping regular shortcuts). Because Dart FFI resolves symbols lazily at runtime, avoid calling APIs from excluded modules.

## Usage

```dart
import 'package:cnativeapi/cnativeapi.dart';
```

See [example/cnativeapi_example.dart](example/cnativeapi_example.dart); run it with `dart run example/cnativeapi_example.dart`.

For higher-level Dart APIs, use the [`nativeapi`](https://pub.dev/packages/nativeapi) package instead.

## Regenerating Bindings

Bindings are generated from the C headers in `core/src/capi/`. From the repository root:

```bash
./codegen
```

or, for this package alone, `./codegen ffigen` (set `LIBCLANG_PATH` if ffigen cannot find libclang).

## License

[MIT](./LICENSE)
