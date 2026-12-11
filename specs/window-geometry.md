# 窗口几何与锚定弹层规范

> 状态：**核心与七语言绑定已实施（macOS 已验证，Windows/Linux 待实机 GUI 复核）**
> 适用范围：`core/src/window.h`、`core/src/positioning_strategy.h`、`core/src/placement.h`、
>   `core/src/display.h` 及六平台 + WASI 实现与 C ABI / 七语言绑定生成
> 核实基准：2026-12-09，对照 `core/src/window.h`、`core/src/positioning_strategy.h`、`core/src/placement.h`、`core/src/clipboard.h`

本规范定义 `nativeapi` 作为四层跨平台架构中 **Layer 1（系统能力底座）** 所承担的窗口几何、坐标系换算、锚定弹层定位与系统能力收口边界，避免上层 UI 框架在各平台重复手写屏幕钳制、缩放换算与窗口胶水。

## 1. 职责定位：系统底座（Layer 1）与控件数据面（Layer 2）的分工

在四层架构（`Layer 4 框架语义层 → Layer 3 共享控制面与布局引擎 → Layer 2 通用原生控件数据面 → Layer 1 系统能力底座`）中，`nativeapi` 承接底部的 **Layer 1 + Layer 2**，并按职责拆分为两份规范：

- **本规范（Layer 1 系统底座）**：窗口外框与内容区逻辑坐标、多屏工作区与缩放因子转换、客户端区与屏幕坐标互转、锚定弹层纯几何求解（四向翻转/工作区钳制/箭头偏移）、所属无边框弹层窗口生命周期、以及跨平台通用 OS 能力（窗口视觉材质/无边框/非激活/任务栏可见性/点击穿透、剪贴板、安全存储、开机自启、单实例、物理键盘布局翻译、系统光标等）。
- **[view.md](view.md)（Layer 2 通用原生控件数据面）**：通用原生控件家族、绝对坐标批量摆放、同源叶子测量与根坐标原始指针事件，并通过模块过滤按需裁剪。
- **明确不负责（归属上层 Layer 3）**：应用内容区内部的声明式布局求解（提案-尺寸协商、约束求解、自定义布局回调）、手势与焦点控制面仲裁以及任何单一界面框架的专有语义。

## 2. 统一逻辑坐标系与多屏不变量

1. **统一逻辑点坐标**：`Window::GetBounds()`、`Window::GetContentBounds()`、`Window::GetPosition()`、`Display::GetBounds()`、`Display::GetWorkArea()` 与所有锚点/弹层几何接口，在全部平台严格使用**逻辑点、虚拟桌面左上角原点、`x` 向右、`y` 向下**。
2. **平台层消化缩放与原点差异**：
   - macOS 在平台层消化主屏左下角原点翻转；
   - Windows 在平台层消化 Per-Monitor V2 物理像素与逻辑点转换及多屏异构 DPI 偏移；
   - Linux（GTK 4 / Wayland / X11）在平台层消化整数与分数缩放倍率及显示器工作区边界。
3. **跨显示器边界连续性**：多显示器拼合桌面可能出现负坐标（副屏位于主屏左侧或上方）；所有坐标转换与钳制算法均不得假设坐标非负。

## 3. 窗口几何与扩展能力补齐

核实 `core/src/window.h`（2026-12-09），窗口外框与弹出窗口所需能力均已实施：`GetBounds()`、`GetContentBounds()`、`SetBounds()`、`SetContentBounds()`、`SetParentWindow()`、`SetNonActivating()`、`SetVisibleInTaskbar()`、`SetFrameless()`、`SetVisualEffect()`、`SetHasShadow()`、`SetCustomShadow()`、`SetLevel()`、`SetAlwaysOnTop()`、`SetInputShape()`，以及本节补齐的坐标互转、装饰边距查询、整窗穿透与外部点击关闭契约：

### 3.1 客户端区与屏幕坐标互转

```cpp
// core/src/window.h
Point ClientToScreen(Point client_point) const;
Point ScreenToClient(Point screen_point) const;
```

- `client_point` 原点为当前窗口内容区左上角（与 `View` 坐标系一致），单位逻辑点。
- `ClientToScreen` 返回对应虚拟桌面屏幕逻辑点坐标，自动计入标题栏高度、窗口边框宽度与当前显示器缩放因子；`ScreenToClient` 为其逆变换。
- 窗口尚未创建原生句柄或已销毁时返回 `{0, 0}`（遵循 [api-style.md](api-style.md) 几何查询降级约定）。

### 3.2 非客户区装饰边距查询

```cpp
// core/src/window.h
EdgeInsets GetFrameInsets() const;
```

- 返回窗口外框（`GetBounds()`）相对于内容区（`GetContentBounds()`）的上、右、下、左四边逻辑点边距（包含标题栏与系统边框）。
- 无边框窗口或内容延伸至标题栏下时如实反映当前有效边框边距，消除上层按平台猜标题栏高度的做法。

### 3.3 整窗点击穿透

```cpp
// core/src/window.h（存量接口，保持不变）
bool SetIgnoreMouseEvents(bool is_ignore_mouse_events, bool forward = false);
bool IsIgnoreMouseEvents() const;
```

- 控制整个窗口是否忽略指针命中并将输入透传至下方窗口（用于 HUD、浮动提示与覆盖层）；`forward` 在支持平台允许继续将移动事件转发给应用。
- 虽然 `SetInputShape()` 可表达任意形状裁剪，但整窗穿透是高频独立语义；复用 `window.h` 既有的 `SetIgnoreMouseEvents` / `IsIgnoreMouseEvents` 签名，避免引入歧义重载或破坏既有绑定。

## 4. 锚定弹层纯几何求解器（共享代码）

锚定弹层（Popover、下拉菜单、上下文菜单、工具提示）的四向翻转、工作区钳制与箭头偏移属于纯几何计算，不应在各平台或上层宿主各自重写。

### 4.1 位置与接口

放在 `core/src/positioning_strategy.h`（复用 `core/src/placement.h` 的 `Placement` 与 `foundation/geometry.h` 的 `Rectangle` / `Size`），作为 `PositioningStrategy` 的静态方法声明以便经 C ABI 导出至全部语言绑定，实现位于跨平台共享文件 `core/src/positioning_strategy.cpp`（零平台分支，遵循 [platform-seam.md](platform-seam.md)）：

```cpp
struct PopupLayoutResult {
  Rectangle bounds{0.0, 0.0, 0.0, 0.0};  ///< Final popup bounds in screen logical points.
  Placement resolved_edge = Placement::Top; ///< Effective placement after flip evaluation.
  double arrow_offset = 0.0; ///< Logical offset of the arrow along the anchor axis from popup origin.
  bool flipped = false;      ///< True when primary axis flipped to the opposite edge.
};

// Inside class PositioningStrategy:
static PopupLayoutResult ComputeAnchoredPopupLayout(
    const Rectangle& anchor_screen_rect,
    const Size& popup_size,
    Placement preferred_placement,
    const Rectangle& work_area,
    double margin = 4.0,
    double gap = 6.0);
```

### 4.2 求解规则（跨平台唯一真相）

1. **首选边布局**：按 `preferred_placement` 的主方向（`Top` / `Bottom` / `Left` / `Right`）加 `gap` 放置，按副轴对齐（`Start` / `Center` / `End`）相对 `anchor_screen_rect` 定位。
2. **主轴翻转判定**：若首选方向超出 `work_area`（扣除 `margin`），检查对向边剩余空间；对向边能完整容纳、或对向边可用空间严格大于首选边时翻转主方向（保持副轴对齐不变）并置 `flipped = true`。
3. **双轴工作区钳制**：最终 `bounds` 钳制至 `work_area` 扣除 `margin` 的安全矩形内；若弹层尺寸大于工作区，则锚定至安全矩形起点并保留原始宽高（或由调用方裁剪内容）。
4. **箭头偏移计算**：`arrow_offset` 为锚点中心点投影到最终 `bounds` 对应贴靠边上的相对逻辑偏移，并按可用边长做安全内缩，确保窗口钳制后箭头仍准确指向锚点中心。

## 5. 所属弹层窗口（Owned Popup）契约

针对桌面端需要突破紧凑宿主窗口边界的锚定弹层（如菜单栏小窗口内弹出的 Popover / Menu）：

1. **所有权与层级**：弹层窗口通过 `SetParentWindow(owner)` 归属宿主窗口，保持在宿主窗口之上且不抢占任务栏入口（`SetVisibleInTaskbar(false)`），无系统标题栏（`SetFrameless(true)`）。
2. **关闭隔离**：关闭或隐藏所属弹层窗口**严禁**触发应用主窗口退出计数或发送进程退出信号（如 Windows 下的误发 `WM_QUIT`）。
3. **外部点击与快捷键关闭**：通过 `Window::SetLightDismiss(bool is_light_dismiss)` / `Window::IsLightDismiss() const` 与 `WindowDismissRequestedEvent` 提供统一的自动关闭事件语义（点击所属弹层树外部区域或按下 Escape 键时发出关闭请求事件），并支持嵌套弹层栈（点击子菜单不误关父弹层）。

## 6. 跨平台通用 OS 能力收口边界与存量缺口

凡属于 Layer 1 的通用操作系统能力，必须优先在 `nativeapi` 补齐并经统一绑定暴露，禁止上层框架为单一平台维护重复通道：

- **剪贴板**：核实 `core/src/clipboard.h`（2026-12-09），已具备 `text`、`html`、`rtf`、`image`、`file_paths`、`ReadFormatBase64`/`WriteFormatBase64`、`GetChangeCount`、`IsConcealed` 及 `Has*` 探测，详见 [clipboard.md](clipboard.md)；上层应全面经 `Clipboard` 调用，不再保留单平台读写旁路。
- **窗口外框与外观**：`SetVisualEffect`、`SetFrameless`、`SetVisibleInTaskbar`、`SetNonActivating`、`SetParentWindow`、`ClientToScreen`、`ScreenToClient`、`GetFrameInsets`、`SetIgnoreMouseEvents` / `IsIgnoreMouseEvents`、`SetLightDismiss` / `IsLightDismiss` 与 `WindowDismissRequestedEvent` 均已在 `core/src/window.h`、六平台 + WASI 后端及七语言绑定中实施；Windows/Linux 实机上多屏异构 DPI 锚点精度、`SetVisualEffect` 外观与 Owned Popup 外部点击关闭交互待真机 GUI 复核。
- **物理键盘布局翻译与系统光标（存量缺口）**：死键安全的物理键码→UTF-8 字符翻译与系统光标切换当前尚未纳入 `nativeapi` 公共头，导致上层在 Windows 独享完整映射而 Linux 残缺；后续按需作为独立模块补齐。

## 7. 刻意取舍（Why Not）

- **为什么不在 `nativeapi` 中扩展声明式布局引擎来统一上层 UI 布局？**
  `nativeapi` 通过 C ABI 服务 7 种语言绑定，其 `View` 设计目标是轻量原生控件而非 UI 框架；在 C++ 侧实现声明式提案布局会导致自定义布局回调频繁跨 FFI 往返，且把重型 UI 框架依赖强加给所有绑定消费者。窗口之外的系统几何归 `nativeapi`，窗口之内的视图树布局归上层 UI 运行时，边界最清晰。
- **为什么将 `ComputeAnchoredPopupLayout` 做成纯函数而不是隐藏在平台弹窗打开调用里？**
  不同上层框架可能使用原生弹层窗口，也可能在受限环境（如 Wayland 或内嵌表面）中自行定位覆盖层；暴露纯几何求解函数可让所有平台与宿主复用同一套四向翻转、钳制与箭头偏移算法，并可通过无头单元测试 100% 锁定边界条件。

## 8. 未决

- `Window::GetFrameInsets()` 在 Wayland 客户端装饰（CSD）窗口下，是否应区分系统阴影外扩边距与可见边框边距。

## 9. 头文件与实现检查单

逐项核对 [api-style.md](api-style.md) 与下列条目：

- [x] `ClientToScreen`、`ScreenToClient`、`GetFrameInsets`、`SetIgnoreMouseEvents` / `IsIgnoreMouseEvents`、`SetLightDismiss` / `IsLightDismiss` / `WindowDismissRequestedEvent` 全部遵循逻辑点、左上角原点、y 向下约定，并在六平台目录与 `wasi/` 提供符号实现。
- [x] `PositioningStrategy::ComputeAnchoredPopupLayout` 置于共享 `.cpp`，无平台 `#ifdef`，单元测试（`core/tests/positioning_strategy_test.cpp`）覆盖四向首选边、边缘翻转、空间不足折中、负坐标副屏与大尺寸弹层钳制。
- [x] 新增公共类型/方法通过 `./codegen` 同步 C ABI、七语言绑定与 `website/content/api/`，未手改任何 `AUTO-GENERATED` 文件。
- [ ] 所属弹层窗口销毁/隐藏与多屏异构 DPI 实测锚点误差 `≤ 1` 逻辑点在 Windows 与 Linux 真机 GUI 环境复核通过。
