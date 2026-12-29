# 架构

nativeapi 是一个 C++ 库，外面包着生成的绑定。原生 API 的改动只需在核心头文件里做一次，重新生成绑定后即可抵达所有语言。

## 核心

`core/`（[nativeapi-core](https://github.com/libnativeapi/nativeapi-core)）的 C++ 公共头文件定义各语言共享的 API。各平台自行选择调用系统服务的方式，例如 macOS 使用 AppKit，Windows 使用 Win32，Linux 使用 GTK，Android 可通过 JNI 调用 Android SDK，iOS 可通过 Objective-C++ 调用 UIKit。

公开 API 的设计规则——对象模型、命名、事件系统、管理器与 C ABI——见 [`specs/`](../../../../specs/README.md)。

## C ABI

绑定通过 C ABI 调用核心。对象用句柄表示，值用普通结构体，函数形如 `native_window_set_title`。生成器从 C++ 头文件生成这套接口及其总头文件。

## 移动端宿主接入

在 Flutter 中，`cnativeapi` 的构建钩子编译原生库，Flutter 通过 Native Assets 将它打包进应用。库加载后，Dart 可以通过 FFI 调用核心。应用仍然掌握生命周期、系统回调和权限声明。需要这些信息时，宿主必须把它们接入对应模块。

以链接为例，同一款应用里有两条独立的路径。

| 需求 | 调用路径 | 接入条件 |
| --- | --- | --- |
| 接收 `myapp://` 链接 | 系统 → 应用 → `protocol_handler` 插件 → 核心 → Dart | 在 Android Manifest 或 iOS Info.plist 声明协议，并由插件转发冷启动和运行中的 URL |
| 打开外部网页 | Dart → `UrlOpener` → 核心 → 系统 | 需要该平台的出站实现。Dart 包 0.6.4 的 Android 端仍为桩，安装入站插件也无法开启此功能 |

系统可能在 Dart 启动前就把链接交给应用。插件负责及时转发，核心保存初始 URL 并派发后续事件。参见[插件配置指南](https://github.com/leanflutter/protocol_handler/blob/main/MIGRATION.md)和 [Android、iOS 模拟器入站验证报告](../../../../tools/gui/protocol_handler_verification.md)。

### 库已加载，功能仍不可用时

1. **核对版本和平台。** 查看当前版本的 API 平台说明。生成的绑定也包含尚未实现的操作。
2. **核对宿主。** Android 剪贴板目前依赖 `NativeActivity` 初始化。普通 `FlutterActivity` 即使能接收深链接，也不会因此完成[剪贴板初始化](../../../../specs/clipboard.md)。
3. **检查调用结果。** 如果 API 提供 `isSupported()`，先检查支持情况，再处理操作返回的失败信息。在 Android 上使用 Dart 包 0.6.4 时，`UrlOpener.instance.canOpen(url)` 对合法 HTTPS 地址可能返回 `true`，而 `open(url).success` 为 `false`。此时可回退到应用已有的链接处理方式。

[移动端规划 #144](https://github.com/libnativeapi/nativeapi/issues/144) 跟踪尚未完成的工作，包括 [Android 宿主接入](https://github.com/libnativeapi/nativeapi/issues/145)、[iOS 场景管理](https://github.com/libnativeapi/nativeapi/issues/146)和[异步打开链接](https://github.com/libnativeapi/nativeapi/issues/151)。

## 生成器

`tools/codegen` 用 libclang 将头文件解析为中间表示，由此生成 C ABI，再从同一份表示生成每个绑定。每个生成器都遵循所属语言的惯例——同一个 setter 在 Dart 和 Python 中是 `window.title = …`，在 Rust 中是 `set_title`，在 C# 和 Go 中是 `SetTitle`，在 TypeScript 中是 `setTitle`。

```bash
./codegen            # 先生成 C ABI，再生成全部绑定
./codegen check      # 检查生成结果是否过期（CI 模式）
```

生成的文件以 `AUTO-GENERATED. DO NOT EDIT.` 开头；手写的运行时代码（事件循环、内存管理、组件）与之并存。

## 绑定

| 绑定 | 接入 C ABI 的方式 |
| --- | --- |
| Dart / Flutter | `dart:ffi`；`cnativeapi` 的构建钩子编译核心 |
| Rust | 安全的 `nativeapi` crate 之下是原始 FFI `cnativeapi`；`build.rs` 编译核心 |
| C# | 对 CMake 构建的原生库做 P/Invoke |
| JavaScript / TypeScript | Node-API 插件加上带类型的 TypeScript 层 |
| Python | 基于共享库的 `ctypes`，无需编译扩展模块 |
| Go | 通过 cgo 调用 CMake 构建的共享库 |
| Swift | SwiftPM 编译核心，Swift 通过 `CNativeAPI` 调用 C ABI |
