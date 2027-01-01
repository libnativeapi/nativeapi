# 架构规范：分层与代码组织

> 状态：已实施，移动端宿主接入的存量缺口见 §2.2
> 适用范围：`core/` 仓库全部源码
> 核实基准：2026-12-09，对照 `core/src` 与 `core/src/CMakeLists.txt`。§2.1–2.2 于 2026-12-26 对照 core `06c266b` 复核。

本规范回答：**一段新代码应该放在哪一层、哪个目录、叫什么名字**，以及 `nativeapi` 在跨平台四层架构中的职责边界。
类型的语义归属见 [object-model.md](object-model.md)，平台代码怎么写见
[platform-seam.md](platform-seam.md)，窗口几何与系统能力收口边界见
[window-geometry.md](window-geometry.md)。

## 0. 生态分层定位（Layer 1 系统底座 + Layer 2 通用控件数据面）

在与上层跨平台界面框架协同的四层架构中，`nativeapi` 承接 **Layer 1（系统能力底座）** 与桌面端 **Layer 2（通用原生控件数据面）**：

```text
Layer 4  框架语义层（声明式界面语法、命令式框架兼容门面、基础库垫片）
Layer 3  共享控制面（状态求值、唯一布局引擎、手势/焦点/动画、保留树差量对账）
Layer 2  nativeapi::View 家族（通用原生控件数据面：叶子测量、绝对摆放、原生滚动/虚拟列表、批量提交）
Layer 1  nativeapi（窗口生命周期与逻辑坐标系、多屏/缩放、弹层几何求解、通用 OS 能力）
```

- **同进程零重复包装**：桌面端上层框架以纯绑定代码直接消费 `nativeapi` 的 `Window` 与 `View` 家族，复用同一套 WinUI 3 XAML Islands / GTK 4 / AppKit 原生表面，不再在外部另起独立 C++ 控件宿主与动态库加载器。
- **边界红线**：`nativeapi` 只提供跨框架通用的系统能力与原生控件数据面原语（见 [window-geometry.md](window-geometry.md) 与 [view.md](view.md)），**绝不**引入声明式界面布局求解器、手势状态机或单一上层框架特化属性袋；扩展 UI 控件模块与可选移动端能力（如 `speech_synthesizer`、`speech_recognizer`）均通过 `ModuleFilter.cmake` 按需裁剪，轻量消费者零体积负担。
- **明确非目标（系统级合成输入注入）**：`nativeapi` **不**提供向任意前台应用发送合成按键/复制快捷键事件（如 macOS `CGEventPost`、Windows `SendInput`、Linux `XTest`）的跨平台接口。此类能力跨越操作系统安全隔离与商店审核边界（macOS 依赖受限 Accessibility/TCC 授权且 Mac App Store 禁止、Wayland 合成器按安全模型禁止应用向其他窗口注入输入、Windows 受 UIPI 权限隔离限制），且语义高度绑定特定桌面取词/自动化场景，不属于 Layer 1 通用系统能力底座；确有需求的宿主应在应用层或独立平台扩展中自行实现并做好商店构建剔除。

## 1. 四层结构

```
include/nativeapi.h    单一公共入口
src/
├── foundation/        底座：不依赖上层，也不含平台分支
├── *.h / *.cpp        跨平台接口层：公共 API 的唯一定义处
├── platform/<os>/     平台实现层：各构建目标的实现或不支持桩
└── capi/              C ABI 层：由 codegen 生成
```

依赖方向严格自上而下，**不得反向**：`foundation/` 不引用接口层，接口层不引用
`platform/`（平台代码通过接缝被链接进来，见 platform-seam.md），`capi/` 只引用接口层。

### 1.1 foundation 层

12 个头文件，全部与平台无关，是其余各层的公共词汇表：

| 文件 | 职责 | 规范 |
|---|---|---|
| `event.h` / `event_emitter.h` | 事件基类与发射器 | [event-system.md](event-system.md) |
| `handle_table.h` | 世代句柄表，C ABI 引用生命周期 | [handle-ownership.md](handle-ownership.md) |
| `id_allocator.h` | 类型化整数 ID 分配 + `IdTypeTag` 注册表 | [object-model.md](object-model.md) |
| `object_registry.h` | `TId → shared_ptr<TObject>` 的加锁容器模板 | [managers.md](managers.md) |
| `native_object_provider.h` | 暴露平台原生句柄的基类 | [platform-seam.md](platform-seam.md) |
| `dispatcher.h`（+ `dispatcher_common.h` / `dispatcher_platform.h` 内部拆分） | 主线程投递（`RunOnMainThread`） | [event-system.md](event-system.md) §3.2 |
| `geometry.h` / `color.h` | 值类型 | [object-model.md](object-model.md) |
| `keyboard.h` | 键盘值类型，另含 `KeyboardEvent` 层级（层级放这里是历史遗留） | [event-system.md](event-system.md) |
| `log.h` | 库内诊断日志（内部设施，不进公共 API / C ABI） | [logging.md](logging.md) |

新增 foundation 文件的门槛：**被两层以上使用，且不含任何平台分支**。只有一个消费者
的工具函数放在消费者旁边。

### 1.2 接口层

`src/*.h` 是公共 API 的**唯一**定义处。平台实现不得新增公共类型，也不得改变签名。

### 1.3 平台层

见第 2 节与 [platform-seam.md](platform-seam.md)。

### 1.4 C ABI 层

`src/capi/` 28 个头中 27 个、27 个实现中 26 个带 `// AUTO-GENERATED. DO NOT EDIT.`
横幅。**手工编辑会在下次生成时丢失。** 详见 [c-abi.md](c-abi.md)。

## 2. 平台矩阵

六个原生平台和一个 WebAssembly 编译后端，`src/CMakeLists.txt` 每次构建**只选一个**目录：

| 目录 | 选择条件 | 扩展名 | 链接 |
|---|---|---|---|
| `windows/` | `WIN32` | `.cpp` | user32 shell32 dwmapi gdiplus crypt32 advapi32 version（`NATIVEAPI_ENABLE_WINUI3=ON` 时可选接入 WinUI 3 组件） |
| `macos/` | `APPLE` | `.mm` | Cocoa、Carbon、ServiceManagement |
| `linux/` | `CMAKE_SYSTEM_NAME STREQUAL "Linux"` | `.cpp` | 默认 GTK 4（`NATIVEAPI_LINUX_BACKEND=GTK4`，配 libadwaita 主题集成），可选 `GTK3`（`gtk+-3.0`，兼容旧宿主）；X11、XI、pthread |
| `android/` | `ANDROID` | `.cpp` | log、android |
| `ios/` | `CMAKE_SYSTEM_NAME STREQUAL "iOS"` | `.mm` | UIKit、Foundation、CoreGraphics |
| `ohos/` | `CMAKE_SYSTEM_NAME STREQUAL "OHOS"` | `.cpp` | hilog_ndk、deviceinfo_ndk、native_display_manager、ohpreferences、pasteboard、udmf、ace_napi |
| `wasi/` | `WASI` / `CMAKE_SYSTEM_NAME STREQUAL "WASI"` | `.cpp` | 无宿主系统库；单线程、无异常展开依赖 |

`wasi/` 是单线程 WASI（`wasm32-unknown-wasip1`）编译后端：完整 C++ / C ABI 可链接，
共享算法可用，原生桌面服务显式返回不支持。它不依赖线程或 C++ 异常展开，产出的标准
`.wasm` 可直接运行在 WASI 运行时（`wasmkit` / `wasmtime` / Node `node:wasi`）及浏览器
WASI Shim 中。构建、运行语义与限制见 [core/docs/wasi.md](../core/docs/wasi.md)。新增
平台接缝时也必须补齐此目录；WASI 全库链接测试会验证平台符号完整性。

分支顺序有讲究：`ANDROID` 和 `iOS` 判断必须排在 `APPLE` / 通用分支之前，否则会落到
桌面实现上。最后的 `else()` 分支**不编译任何平台源码**——新平台在接上之前，整个库
只剩接口层符号，链接期才报错。

### 2.1 模块完整性不变量

新增跨平台模块时，六个原生平台和 WASI 都要能解析该模块所需的平台符号。
没有对应系统能力或尚未实现的平台可复用 `platform/shared/stubs/` 下的桩。
**链接成功只说明符号齐全。** 桩应按公共接口约定报告不支持，能力探测与操作结果要一致。

平台专属的辅助文件不受此约束（`windows/dpi_utils`、`windows/string_utils`、
`windows/window_message_dispatcher`、`macos/coordinate_utils`）。

### 2.2 移动端宿主接入

宿主是持有应用生命周期和 UI 事件循环的应用或框架。判断一项能力放在哪里，先看
**谁能取得所需的系统对象，谁最先收到系统回调**。

| 职责 | 归属 | 示例 |
|---|---|---|
| 定义跨语言可见的操作、结果和失败语义 | core 公共接口，绑定由此生成 | `ProtocolHandler` 提供初始 URL 和后续事件 |
| 调用系统服务，管理平台资源与线程投递 | core 的平台实现 | Android 经 JNI 调用系统服务，iOS 经 Objective-C++ 访问系统框架 |
| 提供应用上下文、转发生命周期和启动事件、配置应用清单 | 宿主及其适配代码 | Android 转发 Activity 收到的 Intent，iOS 转发应用或场景代理收到的 URL |

能直接查询的能力无需额外的宿主回调，例如 iOS `AppInfo` 读取应用包信息。
依赖宿主的能力要单独定义接入约定。平台对象留在私有接缝中，不进入公共头或生成的
C ABI。变更手写宿主入口时，检查依赖这些符号的插件和其他宿主。示例见
[协议处理器的兼容性约定](protocol-handler.md)。

**存量缺口（core `06c266b`）**

- Android [剪贴板](clipboard.md) 的支持探测依赖 `android::Initialize(ANativeActivity*)`。
  普通 `FlutterActivity` 没有这个入口。`ProtocolHandler` 单独保存宿主传入的应用上下文，
  接收深链接成功不能证明通用运行时已初始化。线程投递的例外见[事件系统 §2.2](event-system.md)。
- Android `UrlOpener` 使用不支持桩。`IsSupported()` 返回 false，但桩继承的
  `Impl::CanOpen()` 对通过语法校验的 URL 返回 true，`Open()` 返回 `kUnsupportedPlatform`。
- iOS `UrlOpener` 在主线程等待同一线程执行系统完成回调，可能阻塞至 3 秒超时。
  新增异步操作时，主线程发起请求后应交还事件循环，由系统回调报告结果。

## 3. 命名约定

### C++

| 对象 | 约定 | 例 |
|---|---|---|
| 类 / 方法 | PascalCase | `WindowManager`、`GetSize()` |
| 成员变量 | snake_case + 尾下划线 | `window_id_`、`pimpl_` |
| 枚举 | 类型与值均 PascalCase | `MenuItemType::Checkbox` |
| 文件 | snake_case | `window_manager.h` |
| 平台实现文件 | `<模块>_<平台>.<ext>` | `window_macos.mm` |

### C ABI

由生成器统一产出，人工不决定，仅供阅读时对照：

| 对象 | 约定 | 例 |
|---|---|---|
| 句柄类型 | `native_<类型>_t`（`uint64_t`） | `native_window_t` |
| ID 类型 | `native_<类型>_id_t`（`unsigned int`） | `native_window_id_t` |
| 函数 | `native_<模块>_<动作>` | `native_window_manager_get_current` |
| 枚举值 | `NATIVE_` 前缀 + SCREAMING_SNAKE | `NATIVE_DISPLAY_EVENT_TYPE_ADDED` |
| 文件 | `<模块>_c.h` / `<模块>_c.cpp` | `window_manager_c.h` |

## 4. 构建

- C++17，通过 `target_compile_features(nativeapi PUBLIC cxx_std_17)` 传播给消费者。
  这条是 PUBLIC 而非目录作用域变量——早期版本用后者，导致 tests/examples 以工具链
  默认标准编译，头文件里的 `std::optional` 编译失败。
- 静态库 `nativeapi`，公共包含目录只有 `include/`。
- 模块按需裁剪：`core/cmake/ModuleFilter.cmake` 支持通过 `NATIVEAPI_INCLUDE_MODULES` 与 `NATIVEAPI_EXCLUDE_MODULES`（CMake 变量或同名环境变量）按模块名包含/排除源码，并自动解析模块依赖，使上层仅链接实际使用的 OS 能力模块。
- `examples/` 下 23 个示例是事实上的集成测试。命名 `<模块>_example` 走 C++ API，
  `<模块>_c_example` 走 C ABI；覆盖并不完整（`window_manager`、`tray_manager`、
  `image`、`secure_storage` 等目前没有对应示例）。改动公共 API 后至少构建相关示例。

## 5. 新增模块检查单

- [ ] 类型归属：身份对象还是值对象（[object-model.md](object-model.md)）？
- [ ] 接口层建 `src/<模块>.h`（+ 必要的 `.cpp` 共享逻辑）。
- [ ] 选定平台接缝形态（[platform-seam.md](platform-seam.md)）。
- [ ] 六个原生平台与 WASI 都有实现或桩，验证不支持时的探测和操作结果。
- [ ] 依赖移动端宿主时，说明初始化入口、清单要求、回调线程及宿主失效后的行为。
      分别验证未接入、正常接入和宿主重建，异步请求不能重复完成或引用已销毁的对象。
- [ ] 身份对象：在 `foundation/id_allocator.h` 的 `IdTypeTag` 注册表**追加**条目
      （当前 13 条，只可追加不可改号）。
- [ ] 需要跨 ABI：把头文件加入 `tools/codegen/shared/src/lib.rs` 的 `API_HEADERS`
      （当前 34 条），然后 `./codegen`，不要手写 `capi/`。
- [ ] 加 `examples/<模块>_example/`。
