// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

// ignore_for_file: unused_import, unnecessary_import

import 'dart:async' hide Timer;
import 'dart:ffi' as ffi;

import 'package:cnativeapi/cnativeapi.dart' as c;
import 'package:ffi/ffi.dart' as pkg_ffi;

import 'foundation/color.dart';
import 'window.dart';

import 'shared_types.dart';
import 'callbacks.dart';
import 'support.dart';

/// Raw C enum conversion for [SystemColorRole].
extension SystemColorRoleNativeRaw on SystemColorRole {
  /// The corresponding raw C enum value.
  c.native_system_color_role_t get raw =>
      c.native_system_color_role_t.fromValue(value);
}

/// Raw C enum conversion for [SystemColorSpace].
extension SystemColorSpaceNativeRaw on SystemColorSpace {
  /// The corresponding raw C enum value.
  c.native_system_color_space_t get raw =>
      c.native_system_color_space_t.fromValue(value);
}

/// Raw C enum conversion for [SystemColorSource].
extension SystemColorSourceNativeRaw on SystemColorSource {
  /// The corresponding raw C enum value.
  c.native_system_color_source_t get raw =>
      c.native_system_color_source_t.fromValue(value);
}

/// Raw C enum conversion for [SystemColorBackend].
extension SystemColorBackendNativeRaw on SystemColorBackend {
  /// The corresponding raw C enum value.
  c.native_system_color_backend_t get raw =>
      c.native_system_color_backend_t.fromValue(value);
}

/// Raw C enum conversion for [SystemColorChangeReason].
extension SystemColorChangeReasonNativeRaw on SystemColorChangeReason {
  /// The corresponding raw C enum value.
  c.native_system_color_change_reason_t get raw =>
      c.native_system_color_change_reason_t.fromValue(value);
}

/// A single resolved semantic system color with availability and provenance.
///
/// Color space, alpha, and missing-value contract:
/// - `color` uses sRGB (`SystemColorSpace::SRGB`) with 8-bit straight (non-premultiplied) RGBA channels (`r`, `g`, `b`, `a` in `[0, 255]`).
/// - Native translucency is preserved in `color.a` (`0` = fully transparent, `255` = fully opaque). Callers should composite translucent colors over the appropriate surface rather than discarding alpha.
/// - When a role is unsupported or cannot be queried, `available` is `false`, `source` is `SystemColorSource::Missing`, and `color` is `Color::Transparent` (`{0, 0, 0, 0}`).
class SystemColorEntry {
  /// Creates a [SystemColorEntry] value.
  const SystemColorEntry({
    required this.available,
    required this.color,
    required this.source,
  });

  /// True when a color value was resolved; false when missing or unsupported.
  final bool available;

  /// Resolved straight-alpha sRGB color (`Color::Transparent` when unavailable).
  final Color color;

  /// Provenance indicating whether this value is native, high-contrast, derived, fallback, or missing.
  final SystemColorSource source;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SystemColorEntry &&
          other.available == available &&
          other.color == color &&
          other.source == source);

  @override
  int get hashCode => Object.hash(available, color, source);

  @override
  String toString() =>
      'SystemColorEntry(available: $available, color: $color, source: $source)';

  /// Reads a [SystemColorEntry] from its native C form.
  factory SystemColorEntry.fromNative(c.native_system_color_entry_t raw) =>
      SystemColorEntry(
        available: raw.available,
        color: Color.fromNative(raw.color),
        source: SystemColorSource.fromValue(raw.sourceAsInt),
      );

  /// Allocates the C form; free it with [freeNative].
  ffi.Pointer<c.native_system_color_entry_t> allocNative() {
    final pointer = pkg_ffi.calloc<c.native_system_color_entry_t>();
    pointer.ref.available = available;
    final colorPointer = color.allocNative();
    pointer.ref.color = colorPointer.ref;
    pkg_ffi.calloc.free(colorPointer);
    pointer.ref.sourceAsInt = source.value;
    return pointer;
  }

  /// Frees a native C struct previously allocated by [allocNative].
  static void freeNative(ffi.Pointer<c.native_system_color_entry_t> pointer) {
    pkg_ffi.calloc.free(pointer);
  }
}

/// Immutable snapshot of resolved semantic system colors for a window or system context.
///
/// Color space, transparency, dynamic resolution, and missing values:
/// - All available entries are converted to sRGB (`color_space == SystemColorSpace::SRGB`) with 8-bit straight (non-premultiplied) RGBA components in `[0, 255]`.
/// - Dynamic colors (AppKit catalog `NSColor`s, WinUI 3 `ThemeResource` brushes, UxTheme colors, and GTK CSS theme colors) are resolved eagerly at query time in the target window's effective appearance (`effective_brightness`), high-contrast mode (`high_contrast`), and activation state (`window_active`). Re-query or subscribe to `SystemColorsChangedEvent` to react to subsequent changes.
/// - Missing or unsupported roles report `available == false`, `source == SystemColorSource::Missing`, and `color == {0, 0, 0, 0}`.
/// - When the platform or requested backend is unsupported, or the queried window is null/destroyed, `valid` is `false` and every entry is missing.
class SystemColorsSnapshot {
  /// Creates a [SystemColorsSnapshot] value.
  const SystemColorsSnapshot({
    required this.valid,
    required this.windowId,
    required this.backend,
    required this.colorSpace,
    required this.effectiveBrightness,
    required this.highContrast,
    required this.windowActive,
    required this.perWindowAppearanceSupported,
    required this.primaryText,
    required this.secondaryText,
    required this.disabledText,
    required this.windowBackground,
    required this.controlBackground,
    required this.separator,
    required this.accent,
    required this.selectedBackground,
    required this.selectedText,
    required this.unfocusedSelectedBackground,
    required this.unfocusedSelectedText,
    required this.focusRing,
  });

  /// True when the snapshot was resolved on a supported backend for a valid target.
  final bool valid;

  /// WindowId of the queried window, or 0 (`IdAllocator::kInvalidId`) for a system-level query.
  final WindowId windowId;

  /// Concrete backend used to sample these colors (`Native` or `WinUI3` when valid).
  final SystemColorBackend backend;

  /// Color space of all available entries (`SRGB` when valid, `Unknown` otherwise).
  final SystemColorSpace colorSpace;

  /// Effective appearance resolved for this snapshot (`Light` or `Dark` when valid).
  final Brightness effectiveBrightness;

  /// True when OS high-contrast / increased-contrast mode was active during sampling.
  final bool highContrast;

  /// True when the queried window was active/focused at query time (false for system queries).
  final bool windowActive;

  /// True when the backend natively resolved colors in the queried window's own appearance context without falling back to process-wide or system-wide theme colors.
  final bool perWindowAppearanceSupported;

  /// Primary foreground text color.
  final SystemColorEntry primaryText;

  /// Secondary foreground text color.
  final SystemColorEntry secondaryText;

  /// Disabled foreground text color.
  final SystemColorEntry disabledText;

  /// Primary window surface background color.
  final SystemColorEntry windowBackground;

  /// Standard control surface background color.
  final SystemColorEntry controlBackground;

  /// Hairline separator / divider color.
  final SystemColorEntry separator;

  /// System accent / tint color.
  final SystemColorEntry accent;

  /// Active/focused selection highlight background color.
  final SystemColorEntry selectedBackground;

  /// Active/focused selection foreground text color.
  final SystemColorEntry selectedText;

  /// Unfocused/inactive selection highlight background color.
  final SystemColorEntry unfocusedSelectedBackground;

  /// Unfocused/inactive selection foreground text color.
  final SystemColorEntry unfocusedSelectedText;

  /// Keyboard focus indicator / focus ring stroke color.
  final SystemColorEntry focusRing;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SystemColorsSnapshot &&
          other.valid == valid &&
          other.windowId == windowId &&
          other.backend == backend &&
          other.colorSpace == colorSpace &&
          other.effectiveBrightness == effectiveBrightness &&
          other.highContrast == highContrast &&
          other.windowActive == windowActive &&
          other.perWindowAppearanceSupported == perWindowAppearanceSupported &&
          other.primaryText == primaryText &&
          other.secondaryText == secondaryText &&
          other.disabledText == disabledText &&
          other.windowBackground == windowBackground &&
          other.controlBackground == controlBackground &&
          other.separator == separator &&
          other.accent == accent &&
          other.selectedBackground == selectedBackground &&
          other.selectedText == selectedText &&
          other.unfocusedSelectedBackground == unfocusedSelectedBackground &&
          other.unfocusedSelectedText == unfocusedSelectedText &&
          other.focusRing == focusRing);

  @override
  int get hashCode => Object.hash(
    valid,
    windowId,
    backend,
    colorSpace,
    effectiveBrightness,
    highContrast,
    windowActive,
    perWindowAppearanceSupported,
    primaryText,
    secondaryText,
    disabledText,
    windowBackground,
    controlBackground,
    separator,
    accent,
    selectedBackground,
    selectedText,
    unfocusedSelectedBackground,
    unfocusedSelectedText,
    focusRing,
  );

  @override
  String toString() =>
      'SystemColorsSnapshot(valid: $valid, windowId: $windowId, backend: $backend, colorSpace: $colorSpace, effectiveBrightness: $effectiveBrightness, highContrast: $highContrast, windowActive: $windowActive, perWindowAppearanceSupported: $perWindowAppearanceSupported, primaryText: $primaryText, secondaryText: $secondaryText, disabledText: $disabledText, windowBackground: $windowBackground, controlBackground: $controlBackground, separator: $separator, accent: $accent, selectedBackground: $selectedBackground, selectedText: $selectedText, unfocusedSelectedBackground: $unfocusedSelectedBackground, unfocusedSelectedText: $unfocusedSelectedText, focusRing: $focusRing)';

  /// Reads a [SystemColorsSnapshot] from its native C form.
  factory SystemColorsSnapshot.fromNative(
    c.native_system_colors_snapshot_t raw,
  ) => SystemColorsSnapshot(
    valid: raw.valid,
    windowId: raw.window_id,
    backend: SystemColorBackend.fromValue(raw.backendAsInt),
    colorSpace: SystemColorSpace.fromValue(raw.color_spaceAsInt),
    effectiveBrightness: Brightness.fromValue(raw.effective_brightnessAsInt),
    highContrast: raw.high_contrast,
    windowActive: raw.window_active,
    perWindowAppearanceSupported: raw.per_window_appearance_supported,
    primaryText: SystemColorEntry.fromNative(raw.primary_text),
    secondaryText: SystemColorEntry.fromNative(raw.secondary_text),
    disabledText: SystemColorEntry.fromNative(raw.disabled_text),
    windowBackground: SystemColorEntry.fromNative(raw.window_background),
    controlBackground: SystemColorEntry.fromNative(raw.control_background),
    separator: SystemColorEntry.fromNative(raw.separator),
    accent: SystemColorEntry.fromNative(raw.accent),
    selectedBackground: SystemColorEntry.fromNative(raw.selected_background),
    selectedText: SystemColorEntry.fromNative(raw.selected_text),
    unfocusedSelectedBackground: SystemColorEntry.fromNative(
      raw.unfocused_selected_background,
    ),
    unfocusedSelectedText: SystemColorEntry.fromNative(
      raw.unfocused_selected_text,
    ),
    focusRing: SystemColorEntry.fromNative(raw.focus_ring),
  );

  /// Allocates the C form; free it with [freeNative].
  ffi.Pointer<c.native_system_colors_snapshot_t> allocNative() {
    final pointer = pkg_ffi.calloc<c.native_system_colors_snapshot_t>();
    pointer.ref.valid = valid;
    pointer.ref.window_id = windowId;
    pointer.ref.backendAsInt = backend.value;
    pointer.ref.color_spaceAsInt = colorSpace.value;
    pointer.ref.effective_brightnessAsInt = effectiveBrightness.value;
    pointer.ref.high_contrast = highContrast;
    pointer.ref.window_active = windowActive;
    pointer.ref.per_window_appearance_supported = perWindowAppearanceSupported;
    final primaryTextPointer = primaryText.allocNative();
    pointer.ref.primary_text = primaryTextPointer.ref;
    pkg_ffi.calloc.free(primaryTextPointer);
    final secondaryTextPointer = secondaryText.allocNative();
    pointer.ref.secondary_text = secondaryTextPointer.ref;
    pkg_ffi.calloc.free(secondaryTextPointer);
    final disabledTextPointer = disabledText.allocNative();
    pointer.ref.disabled_text = disabledTextPointer.ref;
    pkg_ffi.calloc.free(disabledTextPointer);
    final windowBackgroundPointer = windowBackground.allocNative();
    pointer.ref.window_background = windowBackgroundPointer.ref;
    pkg_ffi.calloc.free(windowBackgroundPointer);
    final controlBackgroundPointer = controlBackground.allocNative();
    pointer.ref.control_background = controlBackgroundPointer.ref;
    pkg_ffi.calloc.free(controlBackgroundPointer);
    final separatorPointer = separator.allocNative();
    pointer.ref.separator = separatorPointer.ref;
    pkg_ffi.calloc.free(separatorPointer);
    final accentPointer = accent.allocNative();
    pointer.ref.accent = accentPointer.ref;
    pkg_ffi.calloc.free(accentPointer);
    final selectedBackgroundPointer = selectedBackground.allocNative();
    pointer.ref.selected_background = selectedBackgroundPointer.ref;
    pkg_ffi.calloc.free(selectedBackgroundPointer);
    final selectedTextPointer = selectedText.allocNative();
    pointer.ref.selected_text = selectedTextPointer.ref;
    pkg_ffi.calloc.free(selectedTextPointer);
    final unfocusedSelectedBackgroundPointer = unfocusedSelectedBackground
        .allocNative();
    pointer.ref.unfocused_selected_background =
        unfocusedSelectedBackgroundPointer.ref;
    pkg_ffi.calloc.free(unfocusedSelectedBackgroundPointer);
    final unfocusedSelectedTextPointer = unfocusedSelectedText.allocNative();
    pointer.ref.unfocused_selected_text = unfocusedSelectedTextPointer.ref;
    pkg_ffi.calloc.free(unfocusedSelectedTextPointer);
    final focusRingPointer = focusRing.allocNative();
    pointer.ref.focus_ring = focusRingPointer.ref;
    pkg_ffi.calloc.free(focusRingPointer);
    return pointer;
  }

  /// Frees a native C struct previously allocated by [allocNative].
  static void freeNative(
    ffi.Pointer<c.native_system_colors_snapshot_t> pointer,
  ) {
    pkg_ffi.calloc.free(pointer);
  }
}

/// Base class for system color change events.
sealed class SystemColorsEvent {
  /// Creates a [SystemColorsEvent].
  const SystemColorsEvent();

  /// Reads the event out of its C form. Returns null for a variant this
  /// binding does not know about.
  static SystemColorsEvent? fromNative(c.native_system_colors_event_t raw) {
    if (raw.typeAsInt ==
        c
            .native_system_colors_event_type_t
            .NATIVE_SYSTEM_COLORS_EVENT_TYPE_CHANGED
            .value) {
      return SystemColorsChangedEvent(
        windowId: raw.data.changed.window_id,
        changeReason: SystemColorChangeReason.fromValue(
          raw.data.changed.change_reasonAsInt,
        ),
        snapshot: SystemColorsSnapshot.fromNative(raw.data.changed.snapshot),
      );
    }
    return null;
  }
}

/// Event emitted when system or observed-window semantic colors change.
///
/// Emitted asynchronously on the main/UI thread whenever OS theme, accent color, high-contrast settings, or an observed window's appearance override or activation state produces a different resolved snapshot.
final class SystemColorsChangedEvent extends SystemColorsEvent {
  /// Creates a [SystemColorsChangedEvent].
  const SystemColorsChangedEvent({
    required this.windowId,
    required this.changeReason,
    required this.snapshot,
  });

  /// Gets the affected window ID, or 0 (`IdAllocator::kInvalidId`) for a system-level change.
  ///
  /// Returns: Affected WindowId, or 0 for system-level updates.
  final WindowId windowId;

  /// Gets the reason that triggered this color update.
  ///
  /// Returns: SystemColorChangeReason describing what changed.
  final SystemColorChangeReason changeReason;

  /// Gets the freshly resolved semantic color snapshot.
  ///
  /// Returns: Updated SystemColorsSnapshot in sRGB.
  final SystemColorsSnapshot snapshot;
}

/// Singleton querying platform semantic system colors per window and observing theme, accent, high-contrast, and appearance changes.
///
/// Appearance precedence matches `Window::SetBrightness()`:
/// 1. Per-window override (`Window::SetBrightness()` set to `Light` or `Dark`)
/// 2. Application-level override (`Application::SetBrightness()` set to `Light` or `Dark`)
/// 3. Operating system appearance (when both window and application are `Brightness::System`)
///
/// Platform data sources:
/// - macOS: AppKit dynamic catalog `NSColor` resolved inside each `NSWindow`'s `effectiveAppearance` via `performAsCurrentDrawingAppearance:` and converted to `NSColorSpace.sRGBColorSpace`. Observes `AppleInterfaceThemeChangedNotification`, `NSSystemColorsDidChangeNotification`, `AppleColorPreferencesChangedNotification`, `NSWorkspaceAccessibilityDisplayOptionsDidChangeNotification`, and per-window `effectiveAppearance` KVO plus key/main/close notifications.
/// - Windows (Classic Win32 / `SystemColorBackend::Native`): Win32 `GetSysColor()`, UxTheme `OpenThemeData()` / `GetThemeColor()` (`Explorer::*` and `DarkMode_Explorer::*` / `DarkMode_ItemsView` / `DarkMode_CFD`), DWM/Explorer accent registry keys, and `SPI_GETHIGHCONTRAST`. Observes `WM_SETTINGCHANGE`, `WM_THEMECHANGED`, `WM_SYSCOLORCHANGE`, `WM_DWMCOLORIZATIONCOLORCHANGED`, HKCU theme/accent/high-contrast registry keys, and per-window `WM_ACTIVATE` / `WM_NCDESTROY`.
/// - Windows (WinUI 3 / `SystemColorBackend::WinUI3`): Windows App SDK 1.6 XAML `XamlControlsResources` `ThemeDictionaries` (`Light`, `Dark`/`Default`, `HighContrast`) resolved for each window's effective `ElementTheme`, plus `Windows.UI.ViewManagement.UISettings` accent values. Completely decoupled from classic Win32 sampling.
/// - Linux: GTK 4 / GTK 3 theme CSS named colors and widget style contexts, per-window `GtkCssProvider` named light/dark theme variants (without mutating global `GtkSettings`), XDG Desktop Portal `org.freedesktop.appearance` (`color-scheme`, `accent-color`, `contrast`), and GNOME GSettings `high-contrast`.
///
/// Example usage:
///
/// ```cpp
/// auto& colors = nativeapi::SystemColors::GetInstance();
/// if (nativeapi::SystemColors::IsSupported()) {
///   auto window = std::make_shared<nativeapi::Window>();
///   window->SetBrightness(nativeapi::Brightness::Dark);
///   auto snap = colors.GetWindowSnapshot(window);
///   if (snap.valid && snap.primary_text.available) {
///     auto rgba = snap.primary_text.color.ToRGBA();
///     (void)rgba;
///   }
///   colors.ObserveWindow(window);
///   auto id = colors.AddListener<nativeapi::SystemColorsChangedEvent>(
///       [](const nativeapi::SystemColorsChangedEvent& event) {
///         auto updated = event.GetSnapshot();
///         (void)updated;
///       });
///   colors.RemoveListener(id);
///   colors.UnobserveWindow(window->GetId());
/// }
/// ```
class SystemColors {
  const SystemColors._();

  /// The shared instance backed by the native singleton.
  static const SystemColors instance = SystemColors._();

  /// Checks if semantic system color queries are supported on this platform.
  ///
  /// Returns: true if at least one backend can resolve native system colors; false otherwise.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported - AppKit dynamic NSColor per NSWindow appearance
  /// - Windows: ✅ Fully supported - Classic Win32/UxTheme and optional WinUI 3 backends
  /// - Linux: ✅ Supported - GTK 4 / GTK 3 theme colors and XDG Desktop Portal settings
  /// - Android: ❌ Not implemented - Always returns false
  /// - iOS: ❌ Not implemented - Always returns false
  /// - OpenHarmony: ❌ Not implemented - Always returns false
  bool isSupported() {
    return c.native_system_colors_is_supported();
  }

  /// Checks whether a specific system color backend is supported at runtime.
  ///
  /// - `backend`: Backend to probe (`Auto`, `Native`, or `WinUI3`).
  ///
  /// Returns: true if `backend` can resolve colors on this platform/build; false otherwise.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ `Auto` and `Native` supported; `WinUI3` returns false
  /// - Windows: ✅ `Auto` and `Native` supported; `WinUI3` returns true only when built with `NATIVEAPI_ENABLE_WINUI3`
  /// - Linux: ✅ `Auto` and `Native` supported; `WinUI3` returns false
  /// - Android: ❌ Not implemented - Always returns false
  /// - iOS: ❌ Not implemented - Always returns false
  /// - OpenHarmony: ❌ Not implemented - Always returns false
  bool isBackendSupported(SystemColorBackend backend) {
    return c.native_system_colors_is_backend_supported(backend.raw);
  }

  /// Checks whether the given backend natively resolves per-window light/dark overrides.
  ///
  /// - `backend`: Backend to probe (defaults to `SystemColorBackend::Auto`).
  ///
  /// Returns: true if per-window appearance overrides can be resolved independently of application/system theme; false otherwise.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported (macOS 10.14+)
  /// - Windows: ✅ WinUI 3 resolves per-window ElementTheme; ⚠️ Classic Win32 resolves per-window DarkMode_* UxTheme where available and marks fallback roles with `SystemColorSource::SystemFallback`
  /// - Linux: ⚠️ Partial - Uses per-window named GTK theme variants when available; falls back to display/system theme with `SystemColorSource::SystemFallback` otherwise
  /// - Android: ❌ Not implemented - Always returns false
  /// - iOS: ❌ Not implemented - Always returns false
  /// - OpenHarmony: ❌ Not implemented - Always returns false
  bool isPerWindowAppearanceSupported(SystemColorBackend backend) {
    return c.native_system_colors_is_per_window_appearance_supported(
      backend.raw,
    );
  }

  /// Resolves semantic system colors in the application/system appearance context.
  ///
  /// Uses `Application::SetBrightness()` if set, otherwise the OS system theme. `window_id` is `0` (`IdAllocator::kInvalidId`) and `window_active` is `false`.
  ///
  /// - `backend`: Backend to sample (`Auto`, `Native`, or `WinUI3`).
  ///
  /// Returns: Resolved snapshot; `valid` is `false` if unsupported or backend unavailable.
  ///
  /// **See also:** IsSupported() and IsBackendSupported() for platform availability.
  SystemColorsSnapshot getSystemSnapshot(SystemColorBackend backend) {
    final raw = c.native_system_colors_get_system_snapshot(backend.raw);
    final result = SystemColorsSnapshot.fromNative(raw);
    final rawPointer = pkg_ffi.calloc<c.native_system_colors_snapshot_t>();
    rawPointer.ref = raw;
    c.native_system_colors_snapshot_free(rawPointer);
    pkg_ffi.calloc.free(rawPointer);
    return result;
  }

  /// Resolves semantic system colors in a specific window's effective appearance context.
  ///
  /// Respects `Window::SetBrightness()` &gt; `Application::SetBrightness()` &gt; system appearance without leaking application-level colors onto windows with an explicit per-window override. Also captures the window's live activation state (`window_active`) and current high-contrast state (`high_contrast`).
  ///
  /// - `window`: Target window to query. Passing `nullptr` or a closed/destroyed window returns an invalid snapshot (`valid == false`).
  /// - `backend`: Backend to sample (`Auto` picks the window's active backend; `Native` or `WinUI3` selects that backend explicitly on Windows).
  ///
  /// Returns: Resolved snapshot in sRGB, or an invalid snapshot (`valid == false`) if `window` is null/destroyed or `backend` is unsupported.
  ///
  /// **See also:** IsSupported() and IsBackendSupported() for platform availability.
  SystemColorsSnapshot getWindowSnapshot(
    Window? window,
    SystemColorBackend backend,
  ) {
    final raw = c.native_system_colors_get_window_snapshot(
      window?.nativeHandle ?? 0,
      backend.raw,
    );
    final result = SystemColorsSnapshot.fromNative(raw);
    final rawPointer = pkg_ffi.calloc<c.native_system_colors_snapshot_t>();
    rawPointer.ref = raw;
    c.native_system_colors_snapshot_free(rawPointer);
    pkg_ffi.calloc.free(rawPointer);
    return result;
  }

  /// Convenience query returning a single semantic color entry at the system level.
  ///
  /// - `role`: Semantic color role to query.
  /// - `backend`: Backend to sample (defaults to `SystemColorBackend::Auto`).
  ///
  /// Returns: Resolved SystemColorEntry, or a missing entry if unsupported.
  ///
  /// **See also:** GetSystemSnapshot() for color space, alpha, and platform availability.
  SystemColorEntry getSystemColor(
    SystemColorRole role,
    SystemColorBackend backend,
  ) {
    final raw = c.native_system_colors_get_system_color(role.raw, backend.raw);
    final result = SystemColorEntry.fromNative(raw);
    final rawPointer = pkg_ffi.calloc<c.native_system_color_entry_t>();
    rawPointer.ref = raw;
    c.native_system_color_entry_free(rawPointer);
    pkg_ffi.calloc.free(rawPointer);
    return result;
  }

  /// Convenience query returning a single semantic color entry for a specific window.
  ///
  /// - `window`: Target window to query.
  /// - `role`: Semantic color role to query.
  /// - `backend`: Backend to sample (defaults to `SystemColorBackend::Auto`).
  ///
  /// Returns: Resolved SystemColorEntry, or a missing entry if `window` is invalid or unsupported.
  ///
  /// **See also:** GetWindowSnapshot() for color space, alpha, and platform availability.
  SystemColorEntry getWindowColor(
    Window? window,
    SystemColorRole role,
    SystemColorBackend backend,
  ) {
    final raw = c.native_system_colors_get_window_color(
      window?.nativeHandle ?? 0,
      role.raw,
      backend.raw,
    );
    final result = SystemColorEntry.fromNative(raw);
    final rawPointer = pkg_ffi.calloc<c.native_system_color_entry_t>();
    rawPointer.ref = raw;
    c.native_system_color_entry_free(rawPointer);
    pkg_ffi.calloc.free(rawPointer);
    return result;
  }

  /// Begins tracking a window for appearance, activation, and system theme changes.
  ///
  /// Holds only a weak reference to `window` so observation never extends window lifetime. When the window is closed or destroyed, native observers are detached automatically and no further events are emitted for its WindowId. Subscribe via `AddListener<SystemColorsChangedEvent>()` to receive updates.
  ///
  /// - `window`: Live window to observe.
  /// - `backend`: Backend used when re-sampling this window on changes.
  ///
  /// Returns: true if the window is now observed; false if `window` is null, destroyed, or `backend` is unsupported.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported - Observes `effectiveAppearance` KVO, key/main activation, and close notifications
  /// - Windows: ✅ Fully supported - Observes `WM_ACTIVATE`, `WM_NCDESTROY`, brightness overrides, and system theme/accent/high-contrast changes
  /// - Linux: ✅ Supported - Observes GTK `notify::is-active`, `destroy`, brightness overrides, and portal/theme changes
  /// - Android: ❌ Not implemented - Always returns false
  /// - iOS: ❌ Not implemented - Always returns false
  /// - OpenHarmony: ❌ Not implemented - Always returns false
  bool observeWindow(Window? window, SystemColorBackend backend) {
    return c.native_system_colors_observe_window(
      window?.nativeHandle ?? 0,
      backend.raw,
    );
  }

  /// Stops tracking a previously observed window.
  ///
  /// - `windowId`: WindowId of the window to stop observing.
  ///
  /// Returns: true if the window was being observed and has been removed; false otherwise.
  ///
  /// **See also:** ObserveWindow() for platform availability.
  bool unobserveWindow(WindowId windowId) {
    return c.native_system_colors_unobserve_window(windowId);
  }

  /// Checks whether a window is currently being observed for color changes.
  ///
  /// - `windowId`: WindowId to query.
  ///
  /// Returns: true if `window_id` is actively observed and still alive; false otherwise.
  ///
  /// **See also:** ObserveWindow() for platform availability.
  bool isObservingWindow(WindowId windowId) {
    return c.native_system_colors_is_observing_window(windowId);
  }

  /// Re-queries system colors and all observed windows, emitting events on changes.
  ///
  /// Useful after external state mutations or in environments without a running desktop notification daemon. Emits `SystemColorsChangedEvent` asynchronously only for snapshots whose resolved values actually changed.
  ///
  /// Returns: true if system color querying succeeded; false if unsupported or failed.
  ///
  /// **See also:** IsSupported() for platform availability.
  bool refresh() {
    return c.native_system_colors_refresh();
  }

  /// Re-queries a specific window and emits a change event if its observed snapshot changed.
  ///
  /// If `window` is currently observed via ObserveWindow(), compares against its cached snapshot and emits `SystemColorsChangedEvent` on changes.
  ///
  /// - `window`: Target window to refresh.
  /// - `backend`: Backend to use when re-sampling `window`.
  ///
  /// Returns: true if the window snapshot was successfully queried; false if `window` is null/destroyed or `backend` is unsupported.
  ///
  /// **See also:** GetWindowSnapshot() for platform availability.
  bool refreshWindow(Window? window, SystemColorBackend backend) {
    return c.native_system_colors_refresh_window(
      window?.nativeHandle ?? 0,
      backend.raw,
    );
  }

  /// Registers [callback] for every `SystemColorsEvent` this `SystemColors` emits.
  ///
  /// Delivered on the registering isolate, including events from native UI threads.
  /// The callback may return a Future; borrowed handles stay valid until it completes.
  /// Events queued before removal are skipped if their callback has not started.
  ListenerId addListener(FutureOr<void> Function(SystemColorsEvent) callback) {
    final callable =
        ffi.NativeCallable<
          ffi.Void Function(
            ffi.Pointer<ffi.Void>,
            ffi.Uint64,
            ffi.Pointer<ffi.Void>,
          )
        >.listener((
          ffi.Pointer<ffi.Void> event,
          int delivery,
          ffi.Pointer<ffi.Void> _,
        ) {
          unawaited(
            NativeCallbacks.deliverEvent(
              delivery,
              () => event == ffi.nullptr
                  ? null
                  : SystemColorsEvent.fromNative(
                      event.cast<c.native_system_colors_event_t>().ref,
                    ),
              callback,
            ),
          );
        });
    return c.native_system_colors_add_listener_async(
      callable.nativeFunction.cast(),
      NativeCallbacks.userData(callable),
      NativeCallbacks.release,
    );
  }

  /// Unregisters a listener. Returns false if unknown.
  bool removeListener(ListenerId listenerId) =>
      c.native_system_colors_remove_listener(listenerId);
}
