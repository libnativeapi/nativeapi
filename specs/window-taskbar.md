# 窗口任务栏（WindowTaskbar）

> 状态：已实施（Windows 原生实现，其余平台留桩）
> 适用范围：`core/src/window_taskbar.h`、`window_taskbar.cpp`、`window_taskbar_impl.h`、
> `core/src/window.h`（`Window::GetTaskbar()`）、`core/src/platform/*/window_taskbar_*`、
> `core/src/platform/windows/application_windows.cpp`
> 核实基准：2026-12-01

`WindowTaskbar` 控制单个顶层窗口在操作系统任务栏上的表现：5 态进度条、自定义叠加图标、
自定义缩略图（保留 Aero Peek 实时预览）、缩略图工具栏（最多 7 个可交互按钮）以及闪烁提醒。

窗口是否出现在任务栏上由既有 `Window::SetVisibleInTaskbar()` / `IsVisibleInTaskbar()`
管理；窗口标题由 `Window::SetTitle()` / `GetTitle()` 管理；跨平台应用级 Dock/Launcher
进度与文字角标保留在 `Application::SetProgressBar()` / `SetBadgeLabel()`。

## 1. 对象模型

- **`WindowTaskbar`**：无集合 ID 的身份对象（`IdTypeTag` 28），禁拷贝禁移动，继承
  `EventEmitter<TaskbarEvent>`，无公共构造函数。通过 `Window::GetTaskbar()` 惰性创建并
  缓存；若底层原生窗口已失效则返回 `nullptr`。
  同一原生窗口的多个 `Window` 包装各自缓存其 `WindowTaskbar` 句柄，但共享同一份按原生
  窗口键控的底层状态。
- **`TaskbarThumbnailButton`**：带整数 ID 的身份对象（`TaskbarThumbnailButtonId`，
  `IdTypeTag` 29），禁拷贝禁移动，继承 `EventEmitter<TaskbarEvent>`。对标 `MenuItem`：
  独立构造与配置属性，添加到某个 `WindowTaskbar` 后，修改属性立即同步到原生缩略图工具栏。
  同一按钮同一时刻最多挂接在一个 `WindowTaskbar` 上。
- **值类型**：`TaskbarProgressState`、`TaskbarFlashTarget`、`TaskbarFlashOptions`、
  `TaskbarEvent`、`TaskbarThumbnailButtonClickedEvent`。

## 2. 规则与边界

- **进度状态与数值分离**：`SetProgressState(TaskbarProgressState)` 切换 5 种状态
  （`None`、`Indeterminate`、`Normal`、`Paused`、`Error`）；`SetProgressValue(double)`
  接收 `[0.0, 1.0]` 内的有限浮点值（非法值返回 `false` 且不修改状态）。当当前状态为
  `None` 或 `Indeterminate` 时，`SetProgressValue` 自动切到 `Normal`；当当前状态为
  `Paused` 或 `Error` 时，更新数值同时保留原状态（屏蔽 Win32 `SetProgressValue` 隐式重置为
  `TBPF_NORMAL` 的行为）。
- **叠加图标**：`SetOverlayIcon(image, description)` 接收 `std::shared_ptr<Image>`（`nullptr`
  清除）和无障碍描述。Windows 上与 `Application::SetBadgeLabel()` 共享同一 `HWND` 的叠加
  槽位，遵循后写入生效语义。
- **自定义缩略图**：`SetThumbnail(image)` 接收 `std::shared_ptr<Image>`（`nullptr` 还原为系统
  默认），`GetThumbnail()` 返回当前自定义缩略图，`ResetThumbnail()` 等价于 `SetThumbnail(nullptr)`。
  Windows 上通过 DWM `DWMWA_FORCE_ICONIC_REPRESENTATION` / `DWMWA_HAS_ICONIC_BITMAP` 响应
  `WM_DWMSENDICONICTHUMBNAIL`（按比例缩放并铺不透明底色后调用 `DwmSetIconicThumbnail`），同时
  响应 `WM_DWMSENDICONICLIVEPREVIEWBITMAP`（窗口可见时用 `PrintWindow(..., PW_RENDERFULLCONTENT)`
  并按 `DWMWA_EXTENDED_FRAME_BOUNDS` 裁剪抓取真实画面，最小化或抓取失败时以深色底居中合成封面
  兜底，再调用 `DwmSetIconicLivePreviewBitmap`），从而在自定义缩略图时保留 Aero Peek 实时预览。
- **缩略图工具栏**：集合方法遵循 `Menu` 约定（`AddThumbnailButton` / `InsertThumbnailButton` /
  `RemoveThumbnailButton*` / `ClearThumbnailButtons` / `GetAllThumbnailButtons`），上限 7 个
  按钮（`WindowTaskbar::GetMaxThumbnailButtonCount()`）。不采用 `vector<shared_ptr>` 入参以
  保持与 C ABI 生成器完全兼容。点击事件在被点击的 `TaskbarThumbnailButton` 以及该 `HWND`
  关联的所有活跃 `WindowTaskbar` 实例上通过 `EmitAsync` 派发。
- **闪烁提醒**：`StartFlashing(TaskbarFlashOptions)` 接收目标（`All`/`Caption`/`Taskbar`）、
  次数（`0` 为持续）、间隔毫秒（`0` 为系统默认）和 `stop_on_foreground`；负数参数返回 `false`。
  `StopFlashing()` 停止闪烁。

## 3. Windows 实现要点

- 使用 `ITaskbarList3` 与 `FlashWindowEx`；所有 COM / 子类化操作同步派发到目标 `HWND` 所属的
  Win32 线程，并兼容 `RPC_E_CHANGED_MODE`。
- 在 `HWND` 上安装独立窗口子类（`SetWindowSubclass`），放行 UIPI 过滤的
  `TaskbarButtonCreated` 与 `WM_COMMAND`：
  - 每次同步缩略图工具栏时固定使用 7 个槽位（未用槽位标记 `THBF_HIDDEN | THBF_NONINTERACTIVE`）：
    在当前任务栏项尚未初始化工具栏时调用 `ThumbBarAddButtons`，成功后再将已初始化标记置为 `true`；
    后续同步优先调用 `ThumbBarUpdateButtons`（新版 Windows 11 壳层如 build 26300 对重复的
    `ThumbBarAddButtons` 返回 `S_OK` 却不更新已有工具栏），仅在返回 `E_INVALIDARG`（任务栏项
    被壳层重建后工具栏已消失）时回退调用 `ThumbBarAddButtons`。这样既满足单次生命周期只能 `Add`
    一次的约束，也能在窗口隐藏再显示后自动恢复按钮。
  - 收到 `TaskbarButtonCreated`（窗口首次建按钮、隐藏后重新显示或 `explorer.exe` 重启）时重新绑定
    `ITaskbarList3` 并自动重放进度、叠加图标与 7 槽工具栏。
  - `WM_COMMAND` 中 `HIWORD(wParam) == THBN_CLICKED` 按槽位映射按钮并 `EmitAsync`。
  - `WM_NCDESTROY` 时销毁全部持有 `HICON`、解除按钮挂接并释放共享状态。
- `Application::SetProgressBar` / `Application::SetBadgeLabel` 在 Windows 上复用同一 per-`HWND`
  状态，使任务栏重建后同样自动恢复且避免两套 `ITaskbarList3` 冲突。

## 4. 平台矩阵

| 平台 | `IsSupported()` | `GetMaxThumbnailButtonCount()` | 行为 |
|---|---|---|---|
| Windows | `true`（存在运行中的 `Shell_TrayWnd` 时） | `7` | `ITaskbarList3` + `FlashWindowEx` |
| macOS / Linux / Android / iOS / OpenHarmony / WASM | `false` | `0` | 全部写入返回 `false`，读取返回默认值；应用级进度与角标见 `Application` |

## 5. 未决

- **Jump List（`ICustomDestinationList`）**：应用级能力、强依赖 AppUserModelID，后续单独设计。
- **跨平台窗口提醒**：macOS `requestUserAttention:` / Linux `gtk_window_set_urgency_hint` 若需
  统一入口，后续可在 `Window` 上另增跨平台 `RequestAttention` / `CancelAttention`。
