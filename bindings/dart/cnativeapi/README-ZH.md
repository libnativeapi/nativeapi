# cnativeapi

通过 Dart FFI 调用 [libnativeapi](https://github.com/libnativeapi/nativeapi-core) 的 C 接口。绑定由 [ffigen](https://pub.dev/packages/ffigen) 生成。

[English](https://github.com/libnativeapi/nativeapi/blob/main/bindings/dart/cnativeapi/README.md) | 简体中文 · [使用方法](#使用方法) · [API 参考](https://pub.dev/documentation/cnativeapi/latest/)

需要直接调用 C 函数时使用本包。希望使用 Dart 对象并自动管理句柄时，可以选择 [`nativeapi`](https://pub.dev/packages/nativeapi)。

本包是纯 Dart 包，无需 Flutter。构建依赖它的 Dart 或 Flutter 应用时，[构建钩子](https://dart.dev/tools/hooks)（`hook/build.dart`）会将 nativeapi 核心库编译为动态库。Dart 使用 `@Native` 将外部函数绑定到该库。

## 平台与构建环境

请为目标平台准备支持 C++17 的工具链。

| 平台 | 构建要求 |
| --- | --- |
| Android | Android NDK |
| iOS 和 macOS | Xcode |
| Windows | 安装了 C++ 开发工具的 Visual Studio。启用 WinUI 3 需要 C++20。 |
| Linux | Clang 或 GCC、`pkg-config` 以及 GTK、X11 和 Xi 的开发包。 |

Linux 默认使用 GTK 3，与 Flutter 保持一致。如需 GTK 4，请安装对应的开发包，并在 `pubspec.yaml` 中将 `hooks.user_defines.cnativeapi.linux_backend` 设为 `gtk4`，也可以设置环境变量 `NATIVEAPI_LINUX_BACKEND=gtk4`。

### 跳过部分平台的原生库构建

如果应用只在部分平台调用 nativeapi，可在应用的 `pubspec.yaml` 中配置跳过构建和打包的平台。使用 pub 工作区时，请将以下构建选项写在工作区根目录的 `pubspec.yaml` 中。

```yaml
hooks:
  user_defines:
    cnativeapi:
      skip_platforms: [android, ios]
```

可选值为 `android`、`ios`、`linux`、`macos` 和 `windows`。在跳过的平台上仍可导入包，但调用原生函数会抛出 `ArgumentError`，因此请先判断当前平台。

### 在 Windows 上启用 WinUI 3

Windows 默认使用 Win32 后端。在 `pubspec.yaml` 中启用 WinUI 3 后，可以使用 `ContentDialog` 消息框、`MenuFlyout` 菜单、WinUI 3 视图、`AppWindow` 标题栏颜色和 `AppNotifications` 通知。

```yaml
hooks:
  user_defines:
    cnativeapi:
      winui3: true
```

构建钩子会在共享构建目录中还原固定版本的 Windows App SDK 1.6、C++/WinRT 和 WebView2 NuGet 包，生成 C++/WinRT 投影，启用 `NATIVEAPI_ENABLE_WINUI3` 编译核心库，并将 `Microsoft.WindowsAppRuntime.Bootstrap.dll` 放在可执行文件旁。

目标机器需要安装 [Windows App Runtime 1.6](https://learn.microsoft.com/en-us/windows/apps/windows-app-sdk/downloads-archive)。宿主程序应在清单中声明 `PerMonitorV2` DPI 感知模式，Flutter 的 Windows 宿主默认已启用。其他平台会忽略此选项。

### 选择构建模块

可在 `pubspec.yaml` 中按 `core/src/` 下的源文件名（不含扩展名）选择模块，依赖的本地头文件会自动解析。也可以排除不需要的模块或子功能。对应的环境变量为 `NATIVEAPI_INCLUDE_MODULES` 和 `NATIVEAPI_EXCLUDE_MODULES`。

```yaml
hooks:
  user_defines:
    cnativeapi:
      exclude_modules: [accessibility_manager, keyboard_monitor]
      # 或者只构建指定模块
      # include_modules: [tray_icon, shortcut_manager]
```

排除 `<name>` 会跳过相应的核心源文件，并定义 `NATIVEAPI_EXCLUDE_<UPPER_NAME>=1`。Dart FFI 在运行时按需解析符号，请避免调用已排除模块的 API。

## 使用方法

```bash
dart pub add cnativeapi
```

```dart
import 'package:cnativeapi/cnativeapi.dart';
```

[设备信息示例](example/cnativeapi_example.dart)演示如何读取和释放 C 字符串。在仓库的 `bindings/dart/cnativeapi` 目录下运行 `dart run example/cnativeapi_example.dart` 即可查看结果。

## 重新生成绑定

绑定由 `core/src/capi/` 中的 C 头文件生成。在仓库根目录运行以下命令即可重新生成所有绑定。

```bash
./codegen
```

仅更新本包时运行 `./codegen ffigen`。如果 ffigen 找不到 libclang，请设置 `LIBCLANG_PATH`。

## 许可证

[MIT](./LICENSE)
