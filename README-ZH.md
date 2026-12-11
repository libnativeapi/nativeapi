# nativeapi

基于同一套 C++ 核心库，为 Dart/Flutter、Rust、C#、JavaScript/TypeScript、Python、Go 和 Swift 提供统一的原生系统 API 访问能力——涵盖窗口、托盘图标、菜单、显示器、键盘、对话框、存储等。

| Android | iOS | Linux | macOS | Windows |
|:-------:|:---:|:-----:|:-----:|:-------:|
| ✅ | ✅ | ✅ | ✅ | ✅ |

🚧 **开发中**：API 仍在积极演进中。

[English](./README.md) | 简体中文

本仓库汇集了所有语言绑定：Dart、Rust、C#、JS、Python、Go 和 Swift 绑定、代码生成器、设计规范以及公共工具均直接位于此仓库中，C++ 核心库（[nativeapi-core](https://github.com/libnativeapi/nativeapi-core)）作为 git submodule 检出。核心库的变更与其重新生成的绑定（core → codegen → bindings）会一起提交和追踪。

## 语言绑定

| 绑定 | 包 / 模块 | 状态 |
| --- | --- | --- |
| [Dart / Flutter](bindings/dart) | pub.dev 上的 [`nativeapi`](https://pub.dev/packages/nativeapi)、[`cnativeapi`](https://pub.dev/packages/cnativeapi)；`nativeapi_flutter`（尚未发布） | 已发布 |
| [Rust](bindings/rust) | crates.io 上的 [`nativeapi`](https://crates.io/crates/nativeapi)、[`cnativeapi`](https://crates.io/crates/cnativeapi) | 已发布 |
| [C#](bindings/csharp) | `NativeAPI` | 尚未发布到 NuGet；需从源码构建 |
| [JavaScript / TypeScript](bindings/js) | `nativeapi`（适用于 Node.js、Deno 与 Bun 的 Node-API 插件） | 尚未发布到 npm |
| [Python](bindings/python) | `nativeapi`（`ctypes`，Python 3.10+） | 原型阶段，尚未发布到 PyPI |
| [Go](bindings/go) | `github.com/libnativeapi/nativeapi/bindings/go`（cgo，Go 1.22+） | 从源码构建 |
| [Swift](bindings/swift) | `NativeAPI`（SwiftPM，macOS 11+，Swift 5.9+） | 从源码构建 |

各绑定的安装与使用方式请参阅对应目录下的 README。

[Native Shell 示例](examples/nsh_shared) 展示了如何在 NSH Rust 应用中使用 nativeapi，包括带原生菜单的托盘图标、全局快捷键与消息对话框。

## 历史沿革

本仓库曾先后名为 `nativeapi-flutter` 和 `nativeapi-workspace`，现更名为 `nativeapi`；旧名称会自动重定向至此，原有的提交历史、Issue 与 Star 均已保留。原 `workspace`、`nativeapi-rust` 和 `nativeapi-csharp` 仓库的提交历史也已合并进来，因此 Rust 和 C# 绑定在 `bindings/` 下保留了完整的历史记录，原 `nativeapi-rust` 与 `nativeapi-csharp` 仓库已归档。

## 目录结构

| 路径 | 说明 |
| --- | --- |
| [core](https://github.com/libnativeapi/nativeapi-core) | submodule：C++ 核心库（`nativeapi-core`） |
| [bindings/dart](bindings/dart) | Dart 绑定（包含 `nativeapi`、`cnativeapi`、`nativeapi_flutter`） |
| [bindings/rust](bindings/rust) | Rust 绑定（包含 `nativeapi`、`cnativeapi` crate） |
| [bindings/csharp](bindings/csharp) | C# 绑定 |
| [bindings/js](bindings/js) | JavaScript / TypeScript 绑定（Node-API 插件） |
| [bindings/python](bindings/python) | Python 绑定（`ctypes`） |
| [bindings/go](bindings/go) | Go 绑定（cgo） |
| [bindings/swift](bindings/swift) | Swift 绑定（SwiftPM） |
| [examples](examples) | 各绑定的示例应用，按绑定加前缀：`flutter_*`、`rust_*`、`csharp_*`、`js_*`、`python_*`、`go_*`、`swift_*` 等 |
| [tools/codegen](tools/codegen) | C ABI 与各语言绑定代码生成器 |
| [specs](specs) | 核心库公共 API 的设计规范 |

## 快速开始

```bash
git clone --recursive https://github.com/libnativeapi/nativeapi.git
```

如果克隆时未加 `--recursive`：

```bash
git submodule update --init --recursive
```

根目录的 `pubspec.yaml` 是 Dart 包与 Flutter 示例的 pub workspace（及 melos）根目录，根目录的 `Cargo.toml` 是 Rust crate 与示例的 Cargo workspace，因此可以直接在仓库根目录运行 `flutter pub get` 和 `cargo build`。C# 解决方案位于 `bindings/csharp/NativeAPI.slnx`。

## 代码生成

`tools/codegen` 会根据 `core/` 中的 C++ 头文件生成 C ABI 与所有语言绑定。请通过根目录的封装脚本运行：

```bash
./codegen         # 完整生成：先生成 C ABI，再生成所有绑定
./codegen check   # 检查生成文件是否最新（CI 模式）
./codegen readme  # 将共享 README 片段（tools/readme/）同步到各 README
./codegen sync    # 核心库变更后：重新生成全部代码、重跑 bindgen/ffigen，
                  #   并依次提交 core 与本仓库（可加 --push 推送，-m "..." 指定 core 提交信息）
```

详情请参阅 [tools/codegen/README.md](tools/codegen/README.md)。

## 常用任务

```bash
make status   # 查看本仓库及 core submodule 的工作区状态
make sync     # 将 core fast-forward 到 origin/main
make bump     # 暂存更新后的 core submodule 指针
```

绑定、工具与规范相关的改动直接在本仓库提交。`core` 内的改动请在其子目录中按独立仓库的方式提交和推送，待确认组合兼容后再在本仓库记录更新后的指针。

## 问题反馈

- API 需求与原生行为缺陷 → [nativeapi-core issues](https://github.com/libnativeapi/nativeapi-core/issues)
- 特定语言绑定的问题 → [nativeapi issues](https://github.com/libnativeapi/nativeapi/issues)

## 发布

各语言绑定通过各自的标签触发发布：`v<version>` 会将 Dart 包发布到 pub.dev（`dart-release.yml`），`rust-v<version>` 会将 Rust crate 发布到 crates.io（`rust-release.yml`）。C#、JS、Python 与 Go 绑定尚未发布。

## 关联项目

<table>
  <tr>
    <td width="320" valign="middle">
      <a href="https://beyondtranslate.com/zh">
        <img src="https://beyondtranslate.com/og-image-zh.png" width="320" alt="Beyond Translate" />
      </a>
    </td>
    <td valign="middle">
      <h3><a href="https://beyondtranslate.com/zh">Beyond Translate</a></h3>
      <p>
        由本项目维护者打造的本地优先原生 macOS AI &amp; OCR 翻译应用。支持任意应用划词与截图取词，自由接入 OpenAI、Claude、Gemini、DeepSeek 或本地模型，自带密钥、无需注册。
      </p>
      <p>
        <a href="https://beyondtranslate.com/zh/download">
          <img src="https://img.shields.io/badge/立即下载-D6FF3F?style=flat-square" height="22" alt="立即下载" />
        </a>
        &nbsp;
        <a href="https://github.com/beyondtranslate/beyondtranslate">
          <img src="https://img.shields.io/github/stars/beyondtranslate/beyondtranslate?style=flat-square&logo=github&label=GitHub&labelColor=111A26&color=223044" height="22" alt="GitHub Stars" />
        </a>
      </p>
    </td>
  </tr>
</table>

## 许可证

MIT
