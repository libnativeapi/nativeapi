# 日志规范：库内诊断输出

> 状态：已实施
> 适用范围：`core/src` 全部非生成代码
> 核实基准：2026-12-03，`core/src/foundation/log.{h,cpp}`

本规范回答：**core 内部的诊断信息往哪写、默认是否可见、使用者怎么打开。**

## 1. 定位

- 写日志的宏与内部实现（`foundation/log.h`）是 **库内部设施**，不被任何公共头或
  `include/nativeapi.h` 引用，也不在 codegen 的 `API_HEADERS` 里，只在 `.cpp` / `.mm` 里
  使用；库不向外暴露通用写日志 API。
- **默认关闭**。库被嵌进别人的应用，不能往对方的 stderr / logcat 里倒东西；
  排查问题时由使用者按需打开。
- 开关与输出路径支持两种配置方式：**环境变量**（免改代码、免重编译）和 **`Application` 公共 API**
  （`SetLogLevel` / `GetLogLevel` / `SetLogFile` / `GetLogFile`，同步导出到全部绑定）。

## 2. 打开方式

### 2.1 环境变量

| 环境变量 | 取值 | 作用 |
|---|---|---|
| `NATIVEAPI_LOG` | `trace` / `debug` / `info` / `warn` / `error` / `off`（大小写不敏感；`1`/`true`/`on` = `debug`，`0`/`false`/`none` = `off`） | 最低输出级别；未设或无法识别时为 `off` |
| `NATIVEAPI_LOG_FILE` | UTF-8 路径 | 追加写入该文件（每行 flush）；单独设置时级别取 `debug` |

```bash
NATIVEAPI_LOG=debug flutter run -d macos
NATIVEAPI_LOG_FILE=/tmp/nativeapi.log ./build/examples/window_example/window_example
```

环境变量在**第一次**写日志、查询级别或调用 `Application` 日志 API 时读取一次，之后修改环境不生效。

### 2.2 `Application` API

调用方也可以在运行时通过 `Application` 单例开关日志或切换输出文件（会覆盖环境变量设置）：

```cpp
auto& app = nativeapi::Application::GetInstance();
app.SetLogLevel(nativeapi::LogLevel::Debug);
app.SetLogFile("/tmp/nativeapi.log");  // 传空字符串关闭文件并恢复平台控制台
```

`LogLevel` 枚举值：`Off`（默认，0）、`Error`、`Warning`、`Info`、`Debug`、`Trace`。
内部单元测试也可以直接调用 `detail::SetLogLevel()` / `detail::SetLogFile()`。

## 3. 输出

配置了文件且能打开时只写文件；否则写平台控制台：

| 平台 | 控制台 |
|---|---|
| macOS / Linux / iOS / WASM | stderr |
| Windows | stderr + `OutputDebugStringW`（GUI 进程通常没有控制台） |
| Android | logcat，tag `nativeapi` |
| OpenHarmony | hilog，domain `0x0001`，tag `nativeapi` |

文件打不开时退回控制台，并在控制台写一行说明。

行格式：

```
2026-12-03 21:40:20.508 [0x1f30a9300] W nativeapi/TrayIcon: SNI: lost D-Bus name ... (tray_icon_linux.cpp:681)
<本地时间，毫秒>          [线程 id]     级别 nativeapi/<tag>: <消息> (<源文件>:<行>)
```

## 4. 写日志

```cpp
#include "../../foundation/log.h"

NATIVEAPI_LOG_DEBUG("Window", "created id=" << id << " size=" << w << "x" << h);
NATIVEAPI_LOG_WARN("KeyboardMonitor", "Failed to install keyboard hook. Error: " << GetLastError());
```

规则：

1. **库内一律用 `NATIVEAPI_LOG_*`**。不得再直接写 `std::cout` / `std::cerr` /
   `printf` / `NSLog` / `g_warning` / `OutputDebugString`。
2. **tag 用模块的类名**（`Window`、`TrayIcon`、`Menu`、`KeyboardMonitor`……），
   不再在消息里手写 `[nativeapi]` 或类名前缀——格式已经带了。
3. 消息参数是流表达式，**只在级别开启时求值**；关闭时开销是一次原子读。
   因此不要为了省开销在外面再包一层 `if`，也不要在消息表达式里放有副作用的调用。
4. 级别选择：

   | 级别 | 用于 |
   |---|---|
   | `ERROR` | 操作失败且调用方拿到的是降级结果（对象没建出来、捕获到异常） |
   | `WARN` | 运行时原生调用失败 / 环境缺失，某功能没生效，但对象仍可用 |
   | `INFO` | 少量生命周期节点（一次性初始化完成、选用了哪个后端） |
   | `DEBUG` | 运行时平台能力回退（如 Linux Wayland 下不支持的功能）与排查用的状态变化 |
   | `TRACE` | 留给临时排查；不提交逐次调用记录 |

5. **该写什么**：原生调用在运行时失败、导致公共 API 返回 `false` / `nullptr` / 空值或
   静默放弃的地方，写一条 `WARN` / `ERROR`，带上原生错误细节（`GetLastError()`、
   `HRESULT`、`NSError`、`GError`、SDK 错误码）。
6. **不该写什么**：成功路径、逐次调用记录（「Window show requested」「SetBounds called」）、
   静态的平台未实现 stub（「X not implemented on Android」——已写在 API 平台可用性注释里）、
   防御性 no-throw 吞异常样板、每帧 / 每条消息 / 每次点击的热路径、单纯的参数校验失败。
   也不另设模块级的调试开关环境变量——统一走 `NATIVEAPI_LOG`。
7. 日志**不是错误通道**。公共 API 的失败仍按 [api-style.md](api-style.md) 用返回值表达；
   日志只补充「为什么」。

## 5. C ABI

生成的 `src/capi/*_c.cpp` 在每个 `try` 外捕获逃逸的异常，以 tag `CApi` 写一条 `ERROR`
（`std::exception` 带 `what()`），然后返回失败值。这段代码由
`tools/codegen/capi` 的 `render_catch` 生成，改生成器，不改生成物。
