// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

// ignore_for_file: unused_import, unnecessary_import

import 'dart:async' hide Timer;
import 'dart:ffi' as ffi;

import 'package:cnativeapi/cnativeapi.dart' as c;
import 'package:ffi/ffi.dart' as pkg_ffi;

import 'foundation/color.dart';
import 'foundation/event_request.dart';
import 'foundation/geometry.dart';
import 'image.dart';
import 'view.dart';
import 'window_shadow.dart';
import 'window_shape.dart';
import 'window_taskbar.dart';

import 'shared_types.dart';
import 'callbacks.dart';
import 'support.dart';

/// Raw C enum conversion for [Brightness].
extension BrightnessNativeRaw on Brightness {
  /// The corresponding raw C enum value.
  c.native_brightness_t get raw => c.native_brightness_t.fromValue(value);
}

/// Raw C enum conversion for [TitleBarStyle].
extension TitleBarStyleNativeRaw on TitleBarStyle {
  /// The corresponding raw C enum value.
  c.native_title_bar_style_t get raw =>
      c.native_title_bar_style_t.fromValue(value);
}

/// Raw C enum conversion for [WindowDockSide].
extension WindowDockSideNativeRaw on WindowDockSide {
  /// The corresponding raw C enum value.
  c.native_window_dock_side_t get raw =>
      c.native_window_dock_side_t.fromValue(value);
}

/// Raw C enum conversion for [WindowCornerPreference].
extension WindowCornerPreferenceNativeRaw on WindowCornerPreference {
  /// The corresponding raw C enum value.
  c.native_window_corner_preference_t get raw =>
      c.native_window_corner_preference_t.fromValue(value);
}

/// Raw C enum conversion for [WindowLevel].
extension WindowLevelNativeRaw on WindowLevel {
  /// The corresponding raw C enum value.
  c.native_window_level_t get raw => c.native_window_level_t.fromValue(value);
}

/// Raw C enum conversion for [WindowProperty].
extension WindowPropertyNativeRaw on WindowProperty {
  /// The corresponding raw C enum value.
  c.native_window_property_t get raw =>
      c.native_window_property_t.fromValue(value);
}

/// Raw C enum conversion for [WindowOcclusionState].
extension WindowOcclusionStateNativeRaw on WindowOcclusionState {
  /// The corresponding raw C enum value.
  c.native_window_occlusion_state_t get raw =>
      c.native_window_occlusion_state_t.fromValue(value);
}

/// Raw C enum conversion for [VisualEffect].
extension VisualEffectNativeRaw on VisualEffect {
  /// The corresponding raw C enum value.
  c.native_visual_effect_t get raw => c.native_visual_effect_t.fromValue(value);
}

/// Raw C enum conversion for [ResizeEdge].
extension ResizeEdgeNativeRaw on ResizeEdge {
  /// The corresponding raw C enum value.
  c.native_resize_edge_t get raw => c.native_resize_edge_t.fromValue(value);
}

/// Raw C enum conversion for [WindowOrientation].
extension WindowOrientationNativeRaw on WindowOrientation {
  /// The corresponding raw C enum value.
  c.native_window_orientation_t get raw =>
      c.native_window_orientation_t.fromValue(value);
}

/// Settings applied by Window::SetPopupWindow().
///
/// They are the composition every anchored popup, menu, tooltip and floating panel needs; each field maps onto one existing Window setter, so the preset is only a shorthand and the setters can still be called afterwards.
class PopupWindowOptions {
  /// Creates a [PopupWindowOptions] value.
  const PopupWindowOptions({
    required this.nonActivating,
    required this.frameless,
    required this.visibleInTaskbar,
    required this.lightDismiss,
    required this.hasShadow,
    required this.level,
  });

  /// Do not activate the application or take keyboard focus when shown (SetNonActivating).
  final bool nonActivating;

  /// Hide the system title bar and frame (SetFrameless).
  final bool frameless;

  /// Keep the popup out of the taskbar and window switcher (SetVisibleInTaskbar).
  final bool visibleInTaskbar;

  /// Emit WindowDismissRequestedEvent on outside clicks and Escape (SetLightDismiss).
  final bool lightDismiss;

  /// Draw the system shadow around the frameless popup (SetHasShadow).
  final bool hasShadow;

  /// Stacking level relative to other windows (SetLevel). Normal is enough to stay above the parent on every desktop platform; Floating or Status also keep the popup above other applications' windows.
  final WindowLevel level;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PopupWindowOptions &&
          other.nonActivating == nonActivating &&
          other.frameless == frameless &&
          other.visibleInTaskbar == visibleInTaskbar &&
          other.lightDismiss == lightDismiss &&
          other.hasShadow == hasShadow &&
          other.level == level);

  @override
  int get hashCode => Object.hash(
    nonActivating,
    frameless,
    visibleInTaskbar,
    lightDismiss,
    hasShadow,
    level,
  );

  @override
  String toString() =>
      'PopupWindowOptions(nonActivating: $nonActivating, frameless: $frameless, visibleInTaskbar: $visibleInTaskbar, lightDismiss: $lightDismiss, hasShadow: $hasShadow, level: $level)';

  /// Reads a [PopupWindowOptions] from its native C form.
  factory PopupWindowOptions.fromNative(c.native_popup_window_options_t raw) =>
      PopupWindowOptions(
        nonActivating: raw.non_activating,
        frameless: raw.frameless,
        visibleInTaskbar: raw.visible_in_taskbar,
        lightDismiss: raw.light_dismiss,
        hasShadow: raw.has_shadow,
        level: WindowLevel.fromValue(raw.levelAsInt),
      );

  /// Allocates the C form; free it with [freeNative].
  ffi.Pointer<c.native_popup_window_options_t> allocNative() {
    final pointer = pkg_ffi.calloc<c.native_popup_window_options_t>();
    pointer.ref.non_activating = nonActivating;
    pointer.ref.frameless = frameless;
    pointer.ref.visible_in_taskbar = visibleInTaskbar;
    pointer.ref.light_dismiss = lightDismiss;
    pointer.ref.has_shadow = hasShadow;
    pointer.ref.levelAsInt = level.value;
    return pointer;
  }

  /// Frees a native C struct previously allocated by [allocNative].
  static void freeNative(ffi.Pointer<c.native_popup_window_options_t> pointer) {
    pkg_ffi.calloc.free(pointer);
  }
}

/// Base class for all window-related events
///
/// This class provides common functionality for window events, including access to the window ID that triggered the event.
///
/// WindowManager reports observed changes for every process window. Window subscriptions receive those observations for their native identity, and Window itself produces cancellable close requests before its native action.
sealed class WindowEvent {
  /// Creates a [WindowEvent].
  const WindowEvent();

  /// Get the window ID associated with this event
  ///
  /// Returns: The window ID
  WindowId get windowId;

  /// Reads the event out of its C form. Returns null for a variant this
  /// binding does not know about.
  static WindowEvent? fromNative(c.native_window_event_t raw) {
    if (raw.typeAsInt ==
        c.native_window_event_type_t.NATIVE_WINDOW_EVENT_TYPE_FOCUSED.value) {
      return WindowFocusedEvent(windowId: raw.window_id);
    }
    if (raw.typeAsInt ==
        c.native_window_event_type_t.NATIVE_WINDOW_EVENT_TYPE_BLURRED.value) {
      return WindowBlurredEvent(windowId: raw.window_id);
    }
    if (raw.typeAsInt ==
        c.native_window_event_type_t.NATIVE_WINDOW_EVENT_TYPE_MINIMIZED.value) {
      return WindowMinimizedEvent(windowId: raw.window_id);
    }
    if (raw.typeAsInt ==
        c.native_window_event_type_t.NATIVE_WINDOW_EVENT_TYPE_MAXIMIZED.value) {
      return WindowMaximizedEvent(windowId: raw.window_id);
    }
    if (raw.typeAsInt ==
        c.native_window_event_type_t.NATIVE_WINDOW_EVENT_TYPE_RESTORED.value) {
      return WindowRestoredEvent(windowId: raw.window_id);
    }
    if (raw.typeAsInt ==
        c.native_window_event_type_t.NATIVE_WINDOW_EVENT_TYPE_MOVED.value) {
      return WindowMovedEvent(
        windowId: raw.window_id,
        newPosition: Point.fromNative(raw.data.moved.new_position),
      );
    }
    if (raw.typeAsInt ==
        c.native_window_event_type_t.NATIVE_WINDOW_EVENT_TYPE_RESIZED.value) {
      return WindowResizedEvent(
        windowId: raw.window_id,
        newSize: Size.fromNative(raw.data.resized.new_size),
      );
    }
    if (raw.typeAsInt ==
        c.native_window_event_type_t.NATIVE_WINDOW_EVENT_TYPE_CREATED.value) {
      return WindowCreatedEvent(windowId: raw.window_id);
    }
    if (raw.typeAsInt ==
        c.native_window_event_type_t.NATIVE_WINDOW_EVENT_TYPE_CLOSED.value) {
      return WindowClosedEvent(windowId: raw.window_id);
    }
    if (raw.typeAsInt ==
        c
            .native_window_event_type_t
            .NATIVE_WINDOW_EVENT_TYPE_ENTERED_FULL_SCREEN
            .value) {
      return WindowEnteredFullScreenEvent(windowId: raw.window_id);
    }
    if (raw.typeAsInt ==
        c
            .native_window_event_type_t
            .NATIVE_WINDOW_EVENT_TYPE_EXITED_FULL_SCREEN
            .value) {
      return WindowExitedFullScreenEvent(windowId: raw.window_id);
    }
    if (raw.typeAsInt ==
        c
            .native_window_event_type_t
            .NATIVE_WINDOW_EVENT_TYPE_CLOSE_REQUESTED
            .value) {
      return WindowCloseRequestedEvent(
        windowId: raw.window_id,
        request: EventRequest.borrowed(raw.data.close_requested.request),
      );
    }
    if (raw.typeAsInt ==
        c
            .native_window_event_type_t
            .NATIVE_WINDOW_EVENT_TYPE_PROPERTY_CHANGED
            .value) {
      return WindowPropertyChangedEvent(
        windowId: raw.window_id,
        property: WindowProperty.fromValue(
          raw.data.property_changed.propertyAsInt,
        ),
      );
    }
    if (raw.typeAsInt ==
        c
            .native_window_event_type_t
            .NATIVE_WINDOW_EVENT_TYPE_OCCLUSION_CHANGED
            .value) {
      return WindowOcclusionChangedEvent(
        windowId: raw.window_id,
        occlusionState: WindowOcclusionState.fromValue(
          raw.data.occlusion_changed.occlusion_stateAsInt,
        ),
      );
    }
    if (raw.typeAsInt ==
        c.native_window_event_type_t.NATIVE_WINDOW_EVENT_TYPE_DOCKED.value) {
      return WindowDockedEvent(
        windowId: raw.window_id,
        side: WindowDockSide.fromValue(raw.data.docked.sideAsInt),
      );
    }
    if (raw.typeAsInt ==
        c.native_window_event_type_t.NATIVE_WINDOW_EVENT_TYPE_UNDOCKED.value) {
      return WindowUndockedEvent(windowId: raw.window_id);
    }
    if (raw.typeAsInt ==
        c
            .native_window_event_type_t
            .NATIVE_WINDOW_EVENT_TYPE_SCALE_FACTOR_CHANGED
            .value) {
      return WindowScaleFactorChangedEvent(
        windowId: raw.window_id,
        scaleFactor: raw.data.scale_factor_changed.scale_factor,
      );
    }
    if (raw.typeAsInt ==
        c
            .native_window_event_type_t
            .NATIVE_WINDOW_EVENT_TYPE_DISMISS_REQUESTED
            .value) {
      return WindowDismissRequestedEvent(windowId: raw.window_id);
    }
    if (raw.typeAsInt ==
        c
            .native_window_event_type_t
            .NATIVE_WINDOW_EVENT_TYPE_MODIFIERS_CHANGED
            .value) {
      return WindowModifiersChangedEvent(
        windowId: raw.window_id,
        modifiers: raw.data.modifiers_changed.modifiers,
      );
    }
    if (raw.typeAsInt ==
        c
            .native_window_event_type_t
            .NATIVE_WINDOW_EVENT_TYPE_SAFE_AREA_INSETS_CHANGED
            .value) {
      return WindowSafeAreaInsetsChangedEvent(
        windowId: raw.window_id,
        safeAreaInsets: EdgeInsets.fromNative(
          raw.data.safe_area_insets_changed.safe_area_insets,
        ),
        keyboardInsets: EdgeInsets.fromNative(
          raw.data.safe_area_insets_changed.keyboard_insets,
        ),
      );
    }
    if (raw.typeAsInt ==
        c
            .native_window_event_type_t
            .NATIVE_WINDOW_EVENT_TYPE_BECAME_KEY
            .value) {
      return WindowBecameKeyEvent(windowId: raw.window_id);
    }
    if (raw.typeAsInt ==
        c
            .native_window_event_type_t
            .NATIVE_WINDOW_EVENT_TYPE_RESIGNED_KEY
            .value) {
      return WindowResignedKeyEvent(windowId: raw.window_id);
    }
    if (raw.typeAsInt ==
        c
            .native_window_event_type_t
            .NATIVE_WINDOW_EVENT_TYPE_BECAME_MAIN
            .value) {
      return WindowBecameMainEvent(windowId: raw.window_id);
    }
    if (raw.typeAsInt ==
        c
            .native_window_event_type_t
            .NATIVE_WINDOW_EVENT_TYPE_RESIGNED_MAIN
            .value) {
      return WindowResignedMainEvent(windowId: raw.window_id);
    }
    if (raw.typeAsInt ==
        c
            .native_window_event_type_t
            .NATIVE_WINDOW_EVENT_TYPE_PASTE_REQUESTED
            .value) {
      return WindowPasteRequestedEvent(windowId: raw.window_id);
    }
    return null;
  }
}

/// Event emitted when a window gains keyboard focus.
///
/// Subscribe on the Window instance or on WindowManager. Once focus transitions settle, `Window::IsFocused()` returns true and `WindowManager::GetFocused()` returns this window. On macOS, a non-activating panel emits this event (along with `WindowBecameKeyEvent`) without activating the application or changing the main window.
///
/// **Note:** Platform availability:
/// - macOS: ✅ Fully supported - Emitted on `NSWindowDidBecomeKeyNotification`.
/// - Windows: ✅ Fully supported - Emitted when foreground activation moves to this top-level window (both Classic Win32 and WinUI 3 windows).
/// - Linux: ✅ Fully supported - Emitted when `gtk_window_is_active()` becomes true.
/// - Android: ❌ Not implemented - Never emitted.
/// - iOS: ✅ Fully supported - Emitted on `UIWindowDidBecomeKeyNotification`.
/// - OpenHarmony: ✅ Supported - Emitted when the attached native window gains focus.
final class WindowFocusedEvent extends WindowEvent {
  /// Creates a [WindowFocusedEvent].
  const WindowFocusedEvent({required this.windowId});

  @override
  final WindowId windowId;
}

/// Event emitted when a window loses keyboard focus.
///
/// Subscribe on the Window instance or on WindowManager. Once focus transitions settle, `Window::IsFocused()` returns false.
///
/// **Note:** Platform availability:
/// - macOS: ✅ Fully supported - Emitted on `NSWindowDidResignKeyNotification`.
/// - Windows: ✅ Fully supported - Emitted when foreground activation leaves this top-level window or when a focused window is destroyed (both Classic Win32 and WinUI 3 windows).
/// - Linux: ✅ Fully supported - Emitted when `gtk_window_is_active()` becomes false.
/// - Android: ❌ Not implemented - Never emitted.
/// - iOS: ✅ Fully supported - Emitted on `UIWindowDidResignKeyNotification`.
/// - OpenHarmony: ✅ Supported - Emitted when the attached native window loses focus.
final class WindowBlurredEvent extends WindowEvent {
  /// Creates a [WindowBlurredEvent].
  const WindowBlurredEvent({required this.windowId});

  @override
  final WindowId windowId;
}

/// Event class for window minimized
///
/// This event is emitted when a window is minimized to the taskbar or dock.
///
/// **Note:** Platform availability:
/// - macOS: ✅ Fully supported
/// - Windows: ✅ Fully supported
/// - Linux: ⚠️ X11 only - A Wayland compositor does not tell a client that it was minimized.
/// - Android: ❌ Not applicable - Never emitted
/// - iOS: ❌ Not applicable - Never emitted
/// - OpenHarmony: ⚠️ Native window mode changes; hiding a child does not imply minimization.
final class WindowMinimizedEvent extends WindowEvent {
  /// Creates a [WindowMinimizedEvent].
  const WindowMinimizedEvent({required this.windowId});

  @override
  final WindowId windowId;
}

/// Event class for window maximized
///
/// This event is emitted when a window is maximized to fill the entire screen. Entering full screen is not maximizing and does not emit it.
///
/// **Note:** Platform availability:
/// - macOS: ✅ Fully supported - A zoom counts as maximizing; emitted while the zoom animation is still settling.
/// - Windows: ✅ Fully supported
/// - Linux: ✅ Fully supported
/// - Android: ❌ Not applicable - Never emitted
/// - iOS: ❌ Not applicable - Never emitted
/// - OpenHarmony: ⚠️ Native window mode changes where the device supports maximization.
final class WindowMaximizedEvent extends WindowEvent {
  /// Creates a [WindowMaximizedEvent].
  const WindowMaximizedEvent({required this.windowId});

  @override
  final WindowId windowId;
}

/// Event class for window restored
///
/// This event is emitted when a window leaves the minimized or the maximized state. A maximized window that was minimized and comes back is restored (to maximized) once.
///
/// **Note:** Platform availability:
/// - macOS: ✅ Fully supported
/// - Windows: ✅ Fully supported
/// - Linux: ⚠️ Leaving the maximized state everywhere; leaving the minimized state on X11 only.
/// - Android: ❌ Not applicable - Never emitted
/// - iOS: ❌ Not applicable - Never emitted
/// - OpenHarmony: ⚠️ Native transitions out of maximized/minimized mode.
final class WindowRestoredEvent extends WindowEvent {
  /// Creates a [WindowRestoredEvent].
  const WindowRestoredEvent({required this.windowId});

  @override
  final WindowId windowId;
}

/// Event class for window moved
///
/// This event is emitted when a window is moved to a new position on the screen, repeatedly while the user drags it. A resize from the top or left edge moves the window as well and emits both events.
///
/// **Note:** Platform availability:
/// - macOS: ✅ Fully supported
/// - Windows: ✅ Fully supported
/// - Linux: ⚠️ X11 only - A Wayland client never learns where its window is.
/// - Android: ❌ Not applicable - Never emitted
/// - iOS: ❌ Not applicable - Never emitted
/// - OpenHarmony: ✅ Native rectangle-change notifications on attached windows, in logical coordinates.
final class WindowMovedEvent extends WindowEvent {
  /// Creates a [WindowMovedEvent].
  const WindowMovedEvent({required this.windowId, required this.newPosition});

  @override
  final WindowId windowId;

  /// Get the new position of the window
  ///
  /// Returns: The position Window::GetPosition() reported when the event was emitted
  final Point newPosition;
}

/// Event class for window resized
///
/// This event is emitted when a window is resized to a new size, repeatedly while the user drags an edge and for every step of an animated resize. Maximizing and restoring resize the window too.
///
/// **Note:** Platform availability:
/// - macOS: ✅ Fully supported
/// - Windows: ✅ Fully supported
/// - Linux: ✅ Fully supported
/// - Android: ❌ Not applicable - Never emitted
/// - iOS: ❌ Not applicable - Never emitted
/// - OpenHarmony: ✅ Native rectangle-change notifications on attached windows, in logical coordinates.
final class WindowResizedEvent extends WindowEvent {
  /// Creates a [WindowResizedEvent].
  const WindowResizedEvent({required this.windowId, required this.newSize});

  @override
  final WindowId windowId;

  /// Get the new size of the window
  ///
  /// Returns: The size Window::GetSize() reported when the event was emitted
  final Size newSize;
}

/// Event class for a window appearing
///
/// This event is emitted the first time a window is shown — not when the native window object is allocated, which no platform reports for windows the library did not create. A window that is created and never shown emits nothing; hiding and showing it again does not emit a second event.
///
/// Windows that were already on screen when the first listener was added emit no WindowCreatedEvent, but still emit WindowClosedEvent.
///
/// **Note:** Platform availability:
/// - macOS: ✅ Fully supported
/// - Windows: ✅ Fully supported
/// - Linux: ✅ Fully supported
/// - Android: ❌ Not applicable - Never emitted
/// - iOS: ❌ Not applicable - Never emitted
/// - OpenHarmony: ✅ Emitted once when the host attaches the native window.
final class WindowCreatedEvent extends WindowEvent {
  /// Creates a [WindowCreatedEvent].
  const WindowCreatedEvent({required this.windowId});

  @override
  final WindowId windowId;
}

/// Event class for a window going away for good
///
/// This event is emitted when a window is closed and its native window is being torn down, whoever closed it. Hiding a window does not emit it, and neither does closing a window that was never shown. By the time the event arrives WindowManager::Get() may no longer return the window: use the ID to drop whatever was kept for it. Events the close itself causes, such as WindowBlurredEvent, may still follow it.
///
/// It cannot veto the close; that is what a close-requested event is for.
///
/// **Note:** Platform availability:
/// - macOS: ✅ Fully supported
/// - Windows: ✅ Fully supported
/// - Linux: ✅ Fully supported
/// - Android: ❌ Not applicable - Never emitted
/// - iOS: ❌ Not applicable - Never emitted
/// - OpenHarmony: ✅ Native destruction invalidates all wrappers and removes the registry entry.
final class WindowClosedEvent extends WindowEvent {
  /// Creates a [WindowClosedEvent].
  const WindowClosedEvent({required this.windowId});

  @override
  final WindowId windowId;
}

/// Event class for a window entering full screen
///
/// This event is emitted once a window is full screen, whoever made it so: SetFullScreen(), or the user through the system's own controls where there are any. IsFullScreen() already returns true. The new size is reported by WindowResizedEvent.
///
/// **Note:** Platform availability:
/// - macOS: ✅ Fully supported - The green button, the View menu and SetFullScreen() alike; emitted once the full-screen animation has finished.
/// - Windows: ⚠️ SetFullScreen() only - Windows has no full-screen window state, so a window another component makes borderless and monitor-sized is not reported.
/// - Linux: ✅ Fully supported - Whatever the window manager reports, SetFullScreen() and its own shortcuts (F11 in many) alike; emitted when the window manager confirms it.
/// - Android: ❌ Not applicable - Never emitted
/// - iOS: ❌ Not applicable - Never emitted
/// - OpenHarmony: ⚠️ Confirmed SDK fullscreen changes. Freeform windows use native window mode; phone/non-freeform windows use the SDK fullscreen property, which can change with content layout without enlarging a child frame.
final class WindowEnteredFullScreenEvent extends WindowEvent {
  /// Creates a [WindowEnteredFullScreenEvent].
  const WindowEnteredFullScreenEvent({required this.windowId});

  @override
  final WindowId windowId;
}

/// Event class for a window leaving full screen
///
/// This event is emitted once a window is no longer full screen, whoever ended it. IsFullScreen() already returns false.
///
/// **Note:** Platform availability:
/// - macOS: ✅ Fully supported - Emitted once the animation back has finished.
/// - Windows: ⚠️ SetFullScreen() only - See WindowEnteredFullScreenEvent.
/// - Linux: ✅ Fully supported - Emitted when the window manager confirms it.
/// - Android: ❌ Not applicable - Never emitted
/// - iOS: ❌ Not applicable - Never emitted
/// - OpenHarmony: ⚠️ Confirmed SDK fullscreen exits; see WindowEnteredFullScreenEvent for freeform mode versus phone content-layout semantics.
final class WindowExitedFullScreenEvent extends WindowEvent {
  /// Creates a [WindowExitedFullScreenEvent].
  const WindowExitedFullScreenEvent({required this.windowId});

  @override
  final WindowId windowId;
}

/// A close-button / native close gesture or Window::Close request. Each native window has one shared request across all subscribed wrappers. Bare forced close and system shutdown requests have IsCancelable() == false and cannot be held by an observer. WindowManager continues reporting WindowClosedEvent after the native window actually closes; it does not produce this request.
final class WindowCloseRequestedEvent extends WindowEvent {
  /// Creates a [WindowCloseRequestedEvent].
  const WindowCloseRequestedEvent({
    required this.windowId,
    required this.request,
  });

  @override
  final WindowId windowId;

  /// Returns the shared close request, which observers can cancel or hold when cancelable.
  final EventRequest request;
}

/// Event class for a change of one of the window's properties
///
/// Emitted once per property whose value changed, whoever changed it: a Window setter on any wrapper of the native window, or another component or the system changing the native window directly where the platform reports that. Setting a property to the value it already has emits nothing. Read the new value through the getter WindowProperty names; it already returns it.
///
/// Listen on the Window to follow one window, or on WindowManager for all.
///
/// **Note:** Platform availability:
/// - macOS: ✅ Supported - Setters, and direct changes to the NSWindow's title, style mask (resizable, minimizable, closable, title bar) and level.
/// - Windows: ✅ Supported - Setters, and direct changes to the window text, styles and topmost state.
/// - Linux: ✅ Supported - Setters, and direct changes to the GtkWindow's title, resizable and deletable properties and the window manager's above/below state.
/// - Android: ❌ Not applicable - Never emitted
/// - iOS: ❌ Not applicable - Never emitted
/// - OpenHarmony: ⚠️ Successful nativeapi property changes; external title/policy changes have no public SDK query.
final class WindowPropertyChangedEvent extends WindowEvent {
  /// Creates a [WindowPropertyChangedEvent].
  const WindowPropertyChangedEvent({
    required this.windowId,
    required this.property,
  });

  @override
  final WindowId windowId;

  /// Returns: The property whose value changed
  final WindowProperty property;
}

/// Event class for a change of whether a window can be seen
///
/// Emitted when Window::GetOcclusionState() changes for a window that was already seen once, whoever caused it: showing, hiding, minimizing, moving it or other windows. GetOcclusionState() on the event is the new state.
///
/// **See also:** Window::GetOcclusionState() for platform availability. On Windows the state is recomputed shortly after windows change, so a brief covering may not be reported.
final class WindowOcclusionChangedEvent extends WindowEvent {
  /// Creates a [WindowOcclusionChangedEvent].
  const WindowOcclusionChangedEvent({
    required this.windowId,
    required this.occlusionState,
  });

  @override
  final WindowId windowId;

  /// Returns: The new state
  final WindowOcclusionState occlusionState;
}

/// Emitted after a desktop toolbar reservation is created or changed.
///
/// **See also:** Window::Dock() for platform availability.
final class WindowDockedEvent extends WindowEvent {
  /// Creates a [WindowDockedEvent].
  const WindowDockedEvent({required this.windowId, required this.side});

  @override
  final WindowId windowId;

  /// Gets the reserved screen edge. @return Left or Right.
  final WindowDockSide side;
}

/// Emitted after this window's desktop toolbar reservation is removed.
///
/// **See also:** Window::Undock() for platform availability.
final class WindowUndockedEvent extends WindowEvent {
  /// Creates a [WindowUndockedEvent].
  const WindowUndockedEvent({required this.windowId});

  @override
  final WindowId windowId;
}

/// Event class for a change of the window's backing pixel scale factor.
///
/// Emitted when the window moves to a display with a different DPI or when the operating system changes the display scale factor of the window's screen. By the time this event is delivered, Window::GetScaleFactor() reflects the new backing scale factor. This event tracks backing pixel scale rather than accessibility text scaling (SystemTypographySnapshot::text_scale_factor).
///
/// **Note:** Platform availability:
/// - macOS: ✅ Supported - NSWindowDidChangeBackingPropertiesNotification
/// - Windows: ✅ Supported - WM_DPICHANGED and per-window DPI changes (both classic Win32 and WinUI 3 windows)
/// - Linux: ✅ Supported - GTK 4.12+ `GdkSurface::notify::scale` (fractional) and `GtkWidget::notify::scale-factor` notifications
/// - Android: ❌ Not applicable - Never emitted
/// - iOS: ❌ Not applicable - Never emitted
/// - OpenHarmony: ✅ Supported - Window density and geometry notifications
final class WindowScaleFactorChangedEvent extends WindowEvent {
  /// Creates a [WindowScaleFactorChangedEvent].
  const WindowScaleFactorChangedEvent({
    required this.windowId,
    required this.scaleFactor,
  });

  @override
  final WindowId windowId;

  /// Gets the window's new backing scale factor (1.0 at standard DPI).
  ///
  /// Returns: The new scale factor.
  final double scaleFactor;
}

/// Event class emitted when a light-dismiss window should dismiss.
///
/// Emitted on a window with SetLightDismiss(true) when the user clicks outside the window (and its owned child popup stack) or presses Escape while the window is visible. Subscribe on the Window instance via Window::AddListener&lt;WindowDismissRequestedEvent&gt;().
///
/// **See also:** Window::SetLightDismiss() for platform availability.
final class WindowDismissRequestedEvent extends WindowEvent {
  /// Creates a [WindowDismissRequestedEvent].
  const WindowDismissRequestedEvent({required this.windowId});

  @override
  final WindowId windowId;
}

/// Event class emitted when keyboard modifier state changes for a window.
///
/// Emitted on a Window when modifier keys (including Shift, Ctrl, Alt, Meta, Fn, Caps Lock, Num Lock, and Scroll Lock) change while the window is active, or when the window regains or loses focus after modifier state changed. Observation is scoped to the window's listeners, stops immediately when all listeners are removed, and does not require global keyboard permissions.
///
/// **Note:** Platform availability:
/// - macOS: ✅ Fully supported - Uses an app-local `NSEventMaskFlagsChanged` monitor scoped to this window plus key-window notifications.
/// - Windows: ✅ Fully supported - Observes modifier key and activation messages on this window's message dispatcher.
/// - Linux: ✅ Fully supported - Observes GTK 4 keyboard device modifier/Caps Lock notifications or GTK 3 `GdkKeymap` `state-changed` plus window activation.
/// - Android: ❌ Not applicable - Never emitted.
/// - iOS: ❌ Not applicable - Never emitted.
/// - OpenHarmony: ❌ Not applicable - Never emitted.
final class WindowModifiersChangedEvent extends WindowEvent {
  /// Creates a [WindowModifiersChangedEvent].
  const WindowModifiersChangedEvent({
    required this.windowId,
    required this.modifiers,
  });

  @override
  final WindowId windowId;

  /// Gets the current modifier key bitmask (matching ModifierKey values).
  ///
  /// Returns: Bitmask of active ModifierKey flags.
  final int modifiers;
}

/// Emitted when a window's system safe-area insets or on-screen software keyboard insets change.
///
/// Subscribe on the Window instance via Window::AddListener&lt;WindowSafeAreaInsetsChangedEvent&gt;() or on WindowManager to observe safe-area and software keyboard geometry changes.
///
/// **See also:** Window::GetSafeAreaInsets() and Window::GetKeyboardInsets() for platform availability and logical pixel units.
final class WindowSafeAreaInsetsChangedEvent extends WindowEvent {
  /// Creates a [WindowSafeAreaInsetsChangedEvent].
  const WindowSafeAreaInsetsChangedEvent({
    required this.windowId,
    required this.safeAreaInsets,
    required this.keyboardInsets,
  });

  @override
  final WindowId windowId;

  /// Gets the window's updated system safe-area insets in logical points.
  ///
  /// Returns: Safe-area insets (top, right, bottom, left).
  final EdgeInsets safeAreaInsets;

  /// Gets the window's updated software keyboard occlusion insets in logical points.
  ///
  /// Returns: Keyboard occlusion insets (top, right, bottom, left).
  final EdgeInsets keyboardInsets;
}

/// Event emitted when a window becomes the platform's native key window.
///
/// Subscribe on the Window instance or on WindowManager. Only emitted on platforms where `Window::IsKeyWindowSupported()` is true; never synthesized on platforms without a native key-window role. Once transitions settle, `Window::IsKeyWindow()` returns true and `WindowManager::GetKeyWindow()` returns this window.
///
/// **Note:** Platform availability:
/// - macOS: ✅ Fully supported - Emitted on `NSWindowDidBecomeKeyNotification`.
/// - Windows: ❌ Not supported - Never emitted.
/// - Linux: ❌ Not supported - Never emitted.
/// - Android: ❌ Not supported - Never emitted.
/// - iOS: ✅ Fully supported - Emitted on `UIWindowDidBecomeKeyNotification`.
/// - OpenHarmony: ❌ Not supported - Never emitted.
final class WindowBecameKeyEvent extends WindowEvent {
  /// Creates a [WindowBecameKeyEvent].
  const WindowBecameKeyEvent({required this.windowId});

  @override
  final WindowId windowId;
}

/// Event emitted when a window resigns native key-window status.
///
/// Subscribe on the Window instance or on WindowManager. Only emitted on platforms where `Window::IsKeyWindowSupported()` is true. Once transitions settle, `Window::IsKeyWindow()` returns false.
///
/// **Note:** Platform availability:
/// - macOS: ✅ Fully supported - Emitted on `NSWindowDidResignKeyNotification`.
/// - Windows: ❌ Not supported - Never emitted.
/// - Linux: ❌ Not supported - Never emitted.
/// - Android: ❌ Not supported - Never emitted.
/// - iOS: ✅ Fully supported - Emitted on `UIWindowDidResignKeyNotification`.
/// - OpenHarmony: ❌ Not supported - Never emitted.
final class WindowResignedKeyEvent extends WindowEvent {
  /// Creates a [WindowResignedKeyEvent].
  const WindowResignedKeyEvent({required this.windowId});

  @override
  final WindowId windowId;
}

/// Event emitted when a window becomes the platform's native main window.
///
/// Subscribe on the Window instance or on WindowManager. Only emitted on platforms where `Window::IsMainWindowSupported()` is true; never synthesized on platforms without a native main-window role. Once transitions settle, `Window::IsMainWindow()` returns true and `WindowManager::GetMainWindow()` returns this window.
///
/// **Note:** Platform availability:
/// - macOS: ✅ Fully supported - Emitted on `NSWindowDidBecomeMainNotification`.
/// - Windows: ❌ Not supported - Never emitted.
/// - Linux: ❌ Not supported - Never emitted.
/// - Android: ❌ Not supported - Never emitted.
/// - iOS: ❌ Not supported - Never emitted.
/// - OpenHarmony: ❌ Not supported - Never emitted.
final class WindowBecameMainEvent extends WindowEvent {
  /// Creates a [WindowBecameMainEvent].
  const WindowBecameMainEvent({required this.windowId});

  @override
  final WindowId windowId;
}

/// Event emitted when a window resigns native main-window status.
///
/// Subscribe on the Window instance or on WindowManager. Only emitted on platforms where `Window::IsMainWindowSupported()` is true. Once transitions settle, `Window::IsMainWindow()` returns false.
///
/// **Note:** Platform availability:
/// - macOS: ✅ Fully supported - Emitted on `NSWindowDidResignMainNotification`.
/// - Windows: ❌ Not supported - Never emitted.
/// - Linux: ❌ Not supported - Never emitted.
/// - Android: ❌ Not supported - Never emitted.
/// - iOS: ❌ Not supported - Never emitted.
/// - OpenHarmony: ❌ Not supported - Never emitted.
final class WindowResignedMainEvent extends WindowEvent {
  /// Creates a [WindowResignedMainEvent].
  const WindowResignedMainEvent({required this.windowId});

  @override
  final WindowId windowId;
}

/// Event emitted when the user invokes the system paste shortcut (Cmd+V on macOS, Ctrl+V on Windows and Linux) while this window is focused and keyboard focus is not inside an editable text input.
///
/// Allows application layers to handle pasting clipboard images or structured payloads when no text editor has focus. Subscribe on the Window instance via Window::AddListener&lt;WindowPasteRequestedEvent&gt;().
///
/// **Note:** Platform availability:
/// - macOS: ✅ Fully supported - Emitted on Cmd+V key-down when this window is key and firstResponder is not an active text input (`NSText` / editable `NSTextField`).
/// - Windows: ✅ Fully supported - Emitted on Ctrl+V `WM_KEYDOWN` when keyboard focus is not inside an `EDIT` / `RichEdit` control.
/// - Linux: ✅ Fully supported - Emitted on Ctrl+V key-press when window focus is not inside a `GtkEditable` or `GtkTextView`.
/// - Android: ❌ Not applicable - Never emitted.
/// - iOS: ❌ Not applicable - Never emitted.
/// - OpenHarmony: ❌ Not applicable - Never emitted.
final class WindowPasteRequestedEvent extends WindowEvent {
  /// Creates a [WindowPasteRequestedEvent].
  const WindowPasteRequestedEvent({required this.windowId});

  @override
  final WindowId windowId;
}

/// Cross-platform window abstraction class.
///
/// This class provides a unified interface for creating and managing windows across different operating systems. It encapsulates all window-related functionality including size, position, visibility, focus, and appearance.
///
/// The Window class uses the PIMPL idiom to hide platform-specific implementation details and provide a clean, consistent API across all supported platforms.
///
/// **Note:** OpenHarmony: the ArkTS host must attach its WindowStage or existing windows through platform/ohos/ohos_window.h. The host owns creation, content and Ability lifecycle. Geometry is in logical units, converted with the current display density. Asynchronous native operations take effect later; getters read the actual native state. Unsupported device or window operations leave that state unchanged. GetTitle() and policy getters without an SDK query remember only successful nativeapi changes.
///
/// **Note:** This class is not thread-safe. All window operations should be performed on the main UI thread.
class Window extends NativeHandle {
  /// Adopts a handle returned by the C API and releases it when this
  /// object becomes unreachable.
  Window.fromHandle(int nativeHandle)
    : super.fromHandle(nativeHandle, c.native_window_free);

  /// Wraps a handle owned elsewhere; releasing it stays the owner's job.
  Window.borrowed(super.nativeHandle) : super.borrowed();

  /// Default constructor creates a new window with default settings.
  ///
  /// Creates a new window with platform-default size, position, and properties. The window is initially hidden and must be explicitly shown. The window is automatically registered in the WindowRegistry.
  ///
  /// Returns `null` if the native side failed.
  ///
  /// **Note:** OpenHarmony: creation is asynchronous and belongs to WindowStage. Use the platform host's CreateSubWindow completion instead. This constructor leaves an unattached, invalid wrapper on OpenHarmony.
  static Window? create() {
    final handle = c.native_window_create();
    if (handle == 0) return null;
    return Window.fromHandle(handle);
  }

  /// Wraps an existing platform-specific native window handle.
  ///
  /// Creates a Window wrapper around an already-existing native window rather than creating a new OS window. Wrapping reuses the WindowId already attached to the native window (or allocates and attaches one on first wrap), so the resulting wrapper compares equal by ID to windows returned by WindowManager.
  ///
  /// Accepted handle types by platform:
  /// - macOS: `NSWindow*`
  /// - Windows: `HWND`
  /// - Linux: `GtkWindow*` (`GtkWidget*`); GTK 3 and GTK 4 also accept the toplevel `GdkWindow*` / `GdkSurface*` of a `GtkWindow`. A bare X11 `Window` XID or a `wl_surface*` cannot be wrapped: the Linux backend is a `GtkWindow` wrapper, and an integer XID would not survive GTK's pointer type checks. On GTK 4 a surface without a `GtkWindow` owner yields an invalid window (GetNativeObject() returns nullptr).
  /// - iOS: `UIWindow*`
  /// - Android: `ANativeWindow*`
  /// - OpenHarmony: borrowed opaque token returned by an attached Window's GetNativeObject(), not an `OHNativeWindow` surface or a `napi_value`
  ///
  /// - `nativeWindow`: Pointer to an existing platform-specific window handle.
  ///
  /// Returns `null` if the native side failed.
  ///
  /// **Note:** Ownership and lifecycle: The caller or host (for example, a Flutter runner or window controller) retains ownership of the underlying native window. Destroying or disposing the wrapper releases only the wrapper handle, its event listeners, and per-wrapper hooks (on macOS, dropping the wrapper's retain on the `NSWindow`); it does not close or destroy the native window. Call Close() to request closing it.
  static Window? createWithNativeWindow(ffi.Pointer<ffi.Void> nativeWindow) {
    final handle = c.native_window_create_with_native_window(nativeWindow);
    if (handle == 0) return null;
    return Window.fromHandle(handle);
  }

  /// Whether cancellable close requests are supported on this platform.
  ///
  /// Returns: True on desktop platforms and an initialized OpenHarmony host. OpenHarmony accepts requests only for attached child windows; Ability-owned main windows cannot be destroyed with Close().
  static bool isCloseSupported() {
    return c.native_window_is_close_supported();
  }

  /// Requests closing this native window, subject to confirmation.
  ///
  /// Emits WindowCloseRequestedEvent on this window's subscribed wrappers. A listener may cancel, or keep an owned EventDecision while awaiting work. All approvals continue the host's original close handling on the UI thread; a host can still refuse. Repeated calls share the pending request. Native destruction invalidates its decisions, even if a handle still exists. Close requests are object-level events, not WindowManager notifications.
  ///
  /// Returns: True if the request was submitted (not proof the window closed), false for unsupported platforms, immediate invalidity or dispatch failure.
  ///
  /// **Note:** May queue a lifetime-guarded request to the target UI loop. Successful submission does not prove native validity; it is rechecked on UI. Host close handling may also exit the app.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Supported - Continues performClose and the host delegate.
  /// - Windows: ✅ Supported - Continues the host WM_CLOSE handler.
  /// - Linux: ✅ Supported - Continues GTK delete-event handling, X11 or Wayland.
  /// - Android: ❌ Unsupported - Returns false.
  /// - iOS: ❌ Unsupported - Returns false.
  /// - OpenHarmony: ⚠️ Close() accepts attached child windows only; main windows return false. Public SDK title-button closes on attached main/child windows also emit this object's cancellable/deferred request. Approval resumes the original SDK close; nativeapi does not terminate the Ability itself.
  bool close() {
    return c.native_window_close(nativeHandle);
  }

  /// Gets the unique identifier for this window.
  ///
  /// Returns: WindowId The unique identifier assigned to this window
  WindowId get id {
    return c.native_window_get_id(nativeHandle);
  }

  /// Gets the native window-server number for platform interoperability.
  ///
  /// This number is assigned by the OS and can change with the native window's lifetime. Continue using GetId() for nativeapi lookups and events. Native pointers/handles are exposed through GetNativeObject().
  ///
  /// Returns: The native number, or 0 when unsupported. On macOS -1 indicates that AppKit has not assigned a window-server number.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ NSWindow windowNumber (CGWindowID when assigned).
  /// - Windows: ❌ Returns 0; use GetNativeObject() for the HWND.
  /// - Linux: ❌ Returns 0.
  /// - Android: ❌ Returns 0.
  /// - iOS: ❌ Returns 0.
  /// - OpenHarmony: ❌ Returns 0.
  WindowNumber get nativeNumber {
    return c.native_window_get_native_number(nativeHandle);
  }

  /// Gets the view filling the window's content area.
  ///
  /// Created on first call and cached: the same instance is returned for the life of the window. It wraps the window's existing content view (a Flutter or GPUI view when a host framework owns the window), so subviews added to it sit on top of that content. Its frame follows the content area; View::SetFrame() on it is ignored.
  ///
  /// On OpenHarmony, the host attaches a native ContentSlot first. The root fills that slot, is cached across slot reattachment and leaves surrounding ArkTS content alone. Without a slot this method returns nullptr.
  ///
  /// Returns: The root view, or nullptr when View::IsSupported() is false or the native window is gone.
  View? get contentView {
    final handle = c.native_window_get_content_view(nativeHandle);
    if (handle == 0) return null;
    return View.fromHandle(handle);
  }

  /// Captures a bitmap snapshot of this window's currently rendered content area.
  ///
  /// Renders the window's content area directly into an independent SDR `Image` without prompting for OS screen-recording permission and without capturing overlapping external windows.
  ///
  /// Returns `nullptr` when the window is closed or destroyed, its content area is empty (zero width or height), capture fails, or the platform does not support direct window content snapshots.
  ///
  /// Returns: A shared pointer to the captured content Image, or nullptr if capture failed, the window/content area is invalid or empty, or the platform is unsupported.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported - Renders `NSWindow.contentView` via AppKit `bitmapImageRepForCachingDisplayInRect:` / `cacheDisplayInRect:toBitmapImageRep:` (laying out the subtree if needed), falling back to CoreAnimation `CALayer renderInContext:` at the window's backing scale factor. Works for both on-screen and offscreen windows without Screen Recording permission.
  /// - Windows: ✅ Fully supported - Captures the client area via `PrintWindow` (`PW_CLIENTONLY | PW_RENDERFULLCONTENT`, falling back to `PW_CLIENTONLY`) into a top-down 32-bit BGRA DIB section at the window's physical client dimensions for both classic Win32 and WinUI 3 windows.
  /// - Linux: ✅ Fully supported - On GTK 4 renders the window's content widget via `GtkWidgetPaintable` + `GskCairoRenderer` at `gtk_widget_get_scale_factor`; on GTK 3 draws the content widget via `gtk_widget_draw` onto a Cairo ARGB32 surface.
  /// - Android: ❌ Not applicable - Always returns nullptr.
  /// - iOS: ❌ Not applicable - Always returns nullptr.
  /// - OpenHarmony: ❌ Not applicable - Always returns nullptr.
  Image? captureContentImage() {
    final handle = c.native_window_capture_content_image(nativeHandle);
    if (handle == 0) return null;
    return Image.fromHandle(handle);
  }

  /// Brings the window to the front and gives it keyboard focus.
  ///
  /// Makes this window the active window and brings it to the foreground, restoring it first when minimized. Does nothing while IsFocusable() is false. The window that had the focus before is remembered for Blur(); so is it by Show(). The request is asynchronous on every platform: check IsFocused() after the platform reports the change (WindowFocusedEvent).
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Supported - Activates the application unless IsNonActivating(). macOS 14+ activation is cooperative, so the system can still decline it.
  /// - Windows: ⚠️ Best effort - When the foreground lock refuses the request it is retried with the foreground thread's input state attached; the system may still only flash the taskbar button.
  /// - Linux: ⚠️ Best effort - Presents with the current event or X server time; the window manager or compositor (Wayland: activation tokens) decides.
  /// - Android: ❌ Not applicable - Focus follows the Activity lifecycle
  /// - iOS: ⚠️ Partial - Makes the window the key window
  /// - OpenHarmony: ⚠️ Attached main/child windows only; asynchronous focus transfer within the application.
  void focus() {
    c.native_window_focus(nativeHandle);
  }

  /// Removes keyboard focus from the window and returns it to where it was before.
  ///
  /// The window stays visible and in place. The focus goes to the window that had it before the last Focus() or Show() of this window, if that one can still take it: another window of this application, or another application (the launcher case: hide a search bar and type into the previous app again). Otherwise the platform picks the next window. Does nothing when the window does not have the focus.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Supported - Another app is activated after yielding activation to it; with no target, the app this one last took the focus from.
  /// - Windows: ✅ Supported - Without a usable target, the next window down the Z order gets the foreground.
  /// - Linux: ⚠️ Partial - X11 asks the window manager to activate the previous window, else the next one down its stacking order. Wayland can only return focus to another window of this application; otherwise the window is lowered and the compositor decides.
  /// - Android: ❌ Not applicable - Focus follows the Activity lifecycle
  /// - iOS: ⚠️ Partial - Resigns the key window
  /// - OpenHarmony: ⚠️ Returns focus to a visible attached window of the same application.
  void blur() {
    c.native_window_blur(nativeHandle);
  }

  /// Checks whether this window currently has keyboard input focus.
  ///
  /// This is a strictly read-only query that never activates the application or steals focus. Focus is modeled across four distinct concepts:
  /// - Application activation: `Application::IsActive()`
  /// - Window focus: `Window::IsFocused()` / `WindowManager::GetFocused()`
  /// - Native key / main window roles (where natively defined): `Window::IsKeyWindow()`, `Window::IsMainWindow()`
  /// - Child control focus inside a window: `View::IsFocused()`
  ///
  /// Once native focus transitions settle, `IsFocused()` agrees with `WindowFocusedEvent` and `WindowBlurredEvent`.
  ///
  /// Returns: true if this window currently receives keyboard input focus; false if unfocused, closed, or unavailable.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported - Maps to `NSWindow.isKeyWindow` (false when closed). A non-activating panel can be focused/key while `Application::IsActive()` is false and another document window remains the main window (`IsMainWindow()`).
  /// - Windows: ✅ Fully supported - True when this top-level HWND is the foreground window and thread keyboard focus resides on it or one of its descendants (for both Classic Win32 and WinUI 3 windows).
  /// - Linux: ✅ Fully supported - Maps to `gtk_window_is_active()` (GTK 3/4).
  /// - Android: ⚠️ Partial - True when the wrapped Activity window currently has window focus (`hasWindowFocus()`).
  /// - iOS: ✅ Fully supported - Maps to `UIWindow.isKeyWindow`.
  /// - OpenHarmony: ✅ Supported - True when the attached native window reports focused state from the host SDK.
  bool get isFocused {
    return c.native_window_is_focused(nativeHandle);
  }

  /// Checks whether this window is natively the application's key window.
  ///
  /// A key window is the native window receiving keyboard input on platforms that explicitly define a key-window role (AppKit `NSWindow.isKeyWindow` on macOS and UIKit `UIWindow.isKeyWindow` on iOS). On platforms without an independent key-window concept, this method does not fabricate or alias `IsFocused()`: check `IsKeyWindowSupported()` and use `IsFocused()` / `WindowManager::GetFocused()` instead.
  ///
  /// This is a strictly read-only query that never activates the application or steals focus. Once transitions settle on supported platforms, it agrees with `WindowBecameKeyEvent` and `WindowResignedKeyEvent`.
  ///
  /// Returns: true if the platform supports key windows and this window is currently the native key window; false otherwise (including on all platforms where `IsKeyWindowSupported()` is false).
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported - Reads `NSWindow.isKeyWindow` (false when closed).
  /// - Windows: ❌ Not supported - No independent key-window concept; always returns false.
  /// - Linux: ❌ Not supported - No independent key-window concept; always returns false.
  /// - Android: ❌ Not supported - Always returns false.
  /// - iOS: ✅ Fully supported - Reads `UIWindow.isKeyWindow`.
  /// - OpenHarmony: ❌ Not supported - Always returns false.
  bool get isKeyWindow {
    return c.native_window_is_key_window(nativeHandle);
  }

  /// Checks whether this platform natively defines a key-window role.
  ///
  /// Returns: true on macOS and iOS; false on Windows, Linux, Android, and OpenHarmony.
  ///
  /// **See also:** IsKeyWindow() for semantics and event pairing.
  static bool isKeyWindowSupported() {
    return c.native_window_is_key_window_supported();
  }

  /// Checks whether this window is natively the application's main window.
  ///
  /// On macOS, AppKit distinguishes the **main window** (`NSWindow.isMainWindow`, the primary document/content window of the active application that drives main-menu commands) from the **key window** (`NSWindow.isKeyWindow`, which may temporarily be an auxiliary panel, inspector, or non-activating popup while the document window remains main). This is distinct from `Application::GetPrimaryWindow()` (a static application-configured window reference) and from `Window::IsFocused()`.
  ///
  /// On platforms without a native main-window role, this method does not fabricate or alias `IsFocused()` or `Application::GetPrimaryWindow()`: check `IsMainWindowSupported()` first.
  ///
  /// This is a strictly read-only query that never activates the application or steals focus. Once transitions settle on macOS, it agrees with `WindowBecameMainEvent` and `WindowResignedMainEvent`.
  ///
  /// Returns: true if the platform supports native main windows and this window is currently the native main window; false otherwise (including on all platforms where `IsMainWindowSupported()` is false).
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported - Reads `NSWindow.isMainWindow` (false when closed).
  /// - Windows: ❌ Not supported - No independent main-window concept; always returns false.
  /// - Linux: ❌ Not supported - No independent main-window concept; always returns false.
  /// - Android: ❌ Not supported - Always returns false.
  /// - iOS: ❌ Not supported - Always returns false.
  /// - OpenHarmony: ❌ Not supported - Always returns false.
  bool get isMainWindow {
    return c.native_window_is_main_window(nativeHandle);
  }

  /// Checks whether this platform natively defines a main-window role.
  ///
  /// Returns: true on macOS; false on Windows, Linux, Android, iOS, and OpenHarmony.
  ///
  /// **See also:** IsMainWindow() for semantics and event pairing.
  static bool isMainWindowSupported() {
    return c.native_window_is_main_window_supported();
  }

  /// Gets the modifier key bitmask for the current input event.
  ///
  /// Returns a bitmask of ModifierKey flags captured from the input event currently being dispatched (such as Shift, Ctrl, Alt, or Meta held at the moment of a click even if released before the handler completes), falling back to the live modifier state when no input event is active.
  ///
  /// Does not require global keyboard monitoring permissions.
  ///
  /// Returns: Bitmask of active ModifierKey flags (0 when none or unsupported)
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported - Reads `[NSApp currentEvent].modifierFlags`, falling back to `[NSEvent modifierFlags]`.
  /// - Windows: ✅ Fully supported - Reads `GetKeyState` for the current message queue state (Shift, Ctrl, Alt, Win, Caps Lock, Num Lock, Scroll Lock).
  /// - Linux: ✅ Fully supported - GTK 3 reads `gtk_get_current_event_state()` falling back to `GdkKeymap`; GTK 4 reads the default seat keyboard device.
  /// - Android: ❌ Not applicable - Always returns 0.
  /// - iOS: ❌ Not applicable - Always returns 0.
  /// - OpenHarmony: ❌ Not applicable - Always returns 0.
  int get currentModifiers {
    return c.native_window_get_current_modifiers(nativeHandle);
  }

  /// Checks if Caps Lock is currently active.
  ///
  /// Reads the live Caps Lock toggle state without requiring global keyboard monitoring permissions. Subscribe to WindowModifiersChangedEvent on this window to observe subsequent Caps Lock changes and focus-return refreshes.
  ///
  /// Returns: true if Caps Lock is currently on, false otherwise
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported - Reads `NSEventModifierFlagCapsLock` from `[NSEvent modifierFlags]`.
  /// - Windows: ✅ Fully supported - Reads the toggle bit of `GetKeyState(VK_CAPITAL)`.
  /// - Linux: ✅ Fully supported - Reads `gdk_device_get_caps_lock_state()` (GTK 4) or `gdk_keymap_get_caps_lock_state()` (GTK 3).
  /// - Android: ❌ Not applicable - Always returns false.
  /// - iOS: ❌ Not applicable - Always returns false.
  /// - OpenHarmony: ❌ Not applicable - Always returns false.
  bool get isCapsLockOn {
    return c.native_window_is_caps_lock_on(nativeHandle);
  }

  /// Saves a weak reference to the currently focused control within this window.
  ///
  /// Captures the native control or host editor (such as a SwiftUI TextField or TextEditor) that currently holds keyboard focus inside this window so it can be restored later with RestoreFocus(). Multiple snapshots may be saved for nested modal dialogs; each call returns a distinct WindowFocusId.
  ///
  /// The snapshot holds only a weak reference and never extends the lifetime of the control or the window.
  ///
  /// Returns: A non-zero WindowFocusId token, or 0 if the window is closed, has no focused child control, or the platform is unsupported
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported - Weakly captures `NSWindow.firstResponder` (unwrapping a shared field editor to its owning delegate view).
  /// - Windows: ✅ Fully supported - Captures the focused child `HWND` belonging to this window.
  /// - Linux: ✅ Fully supported - Weakly captures `gtk_window_get_focus()`.
  /// - Android: ❌ Not applicable - Always returns 0.
  /// - iOS: ❌ Not applicable - Always returns 0.
  /// - OpenHarmony: ❌ Not applicable - Always returns 0.
  WindowFocusId saveFocus() {
    return c.native_window_save_focus(nativeHandle);
  }

  /// Clears keyboard focus from the currently focused control within this window.
  ///
  /// Removes input focus from any active editor or control inside this window without blurring or hiding the window itself.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported - Resigns first responder via `makeFirstResponder:nil`.
  /// - Windows: ✅ Fully supported - Moves thread keyboard focus from a focused child control back to this top-level window (preserving `Window::IsFocused()` when focusable), or clears it if the window is non-focusable.
  /// - Linux: ✅ Fully supported - Calls `gtk_window_set_focus(window, nullptr)`.
  /// - Android: ❌ Not applicable - Always ignored.
  /// - iOS: ❌ Not applicable - Always ignored.
  /// - OpenHarmony: ❌ Not applicable - Always ignored.
  void clearFocus() {
    c.native_window_clear_focus(nativeHandle);
  }

  /// Restores keyboard focus to a previously saved control snapshot.
  ///
  /// Consumes the snapshot identified by `focus_id` and restores keyboard focus to the saved control if it is still alive, attached to this window, visible, and enabled. The snapshot entry is always removed regardless of whether restoration succeeds.
  ///
  /// - `focusId`: Token previously returned by SaveFocus().
  ///
  /// Returns: true if focus was restored to the saved control, false if `focus_id` is invalid or unknown, the window was closed, or the control was removed, hidden, disabled, or refused focus
  ///
  /// **See also:** SaveFocus() for platform availability.
  bool restoreFocus(WindowFocusId focusId) {
    return c.native_window_restore_focus(nativeHandle, focusId);
  }

  /// Discards a previously saved focus snapshot without restoring focus.
  ///
  /// - `focusId`: Token previously returned by SaveFocus().
  ///
  /// Returns: true if the snapshot existed and was removed, false otherwise
  ///
  /// **See also:** SaveFocus() for platform availability.
  bool discardSavedFocus(WindowFocusId focusId) {
    return c.native_window_discard_saved_focus(nativeHandle, focusId);
  }

  /// Checks if the window's currently focused text input has active IME composition.
  ///
  /// Inspects the native control or host editor that currently holds keyboard focus within this window and reports whether an input method editor (IME) has active uncommitted marked text. Call this synchronously inside a key or submit handler to distinguish confirming an IME candidate from submitting the editor's content.
  ///
  /// Returns false when the window has no focused text editor, when the focused control does not participate in IME composition, or after composition is committed or cancelled.
  ///
  /// Returns: true if the window's focused text input is currently composing, false otherwise
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported - Queries `hasMarkedText` on the window's `firstResponder` (or its active field editor) when it conforms to `NSTextInputClient`.
  /// - Windows: ✅ Fully supported - Queries `ImmGetCompositionStringW` (`GCS_COMPSTR`) on the focused child `HWND` belonging to this window.
  /// - Linux: ⚠️ Partial - GTK 3 compares the focused `GtkEntry` layout text against its committed text; GTK 4 returns false because arbitrary host widgets do not expose preedit state publicly.
  /// - Android: ❌ Not applicable - Always returns false.
  /// - iOS: ❌ Not applicable - Always returns false.
  /// - OpenHarmony: ❌ Not applicable - Always returns false.
  bool get isTextComposing {
    return c.native_window_is_text_composing(nativeHandle);
  }

  /// Shows the window and brings it to the front.
  ///
  /// Makes the window visible and typically gives it focus. If the window was minimized, it will be restored to its previous state.
  ///
  /// **Note:** OpenHarmony also restores the owning Ability's SDK application-hidden window group for an activating show. A non-activating show keeps the SDK's focusOnShow=false behavior; restoration from application hiding may require an explicit Application::Show().
  void show() {
    c.native_window_show(nativeHandle);
  }

  /// Shows the window without giving it focus.
  ///
  /// Makes the window visible but does not change the currently focused window. Useful for showing auxiliary windows or notifications.
  void showInactive() {
    c.native_window_show_inactive(nativeHandle);
  }

  /// Hides the window from view.
  ///
  /// Makes the window invisible but does not destroy it. The window can be shown again later with Show() or ShowInactive().
  void hide() {
    c.native_window_hide(nativeHandle);
  }

  /// Checks if the window is currently visible.
  ///
  /// Returns: true if the window is visible, false if hidden or minimized
  ///
  /// **Note:** OpenHarmony includes successful SDK application hiding for the owning stage's main window and registered descendants. The SDK's per-window showing flag alone remains true while the Ability's whole window group is hidden.
  bool get isVisible {
    return c.native_window_is_visible(nativeHandle);
  }

  /// Tells whether any part of the window can be seen.
  ///
  /// Unlike IsVisible(), which only says the window is shown, this accounts for minimizing, other workspaces and other windows on top of it. Useful to pause rendering or video nobody can see. WindowOcclusionChangedEvent reports changes.
  ///
  /// Returns: The current state, or WindowOcclusionState::Unknown where the platform cannot tell.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Supported - NSWindow.occlusionState, as the system computes it.
  /// - Windows: ⚠️ Approximated - Hidden, minimized and cloaked (another virtual desktop) windows are occluded; otherwise the window is occluded when the opaque windows above it in the Z order, clipped to the screens, cover it entirely. Click-through and translucent layered windows do not count as covering.
  /// - Linux: ⚠️ Partial - Hidden and minimized windows are occluded; whether other windows cover a shown one is not known, so it is Unknown (X11 visibility is meaningless under a compositing manager, and Wayland does not tell).
  /// - Android: ❌ Not applicable - Always Unknown
  /// - iOS: ❌ Not applicable - Always Unknown
  /// - OpenHarmony: ✅ Supported on an initialized Window.SessionManager host. Public SDK occlusionStateChanged (or windowVisibilityChange fallback) observations distinguish a visible portion from full occlusion. Before the first observation a shown window is Unknown; hidden windows are Occluded. Partial/absent occlusion both mean Visible. SDK rules for transparent, animated and masked windows apply; no screen-geometry approximation is used. Closed/foreign windows return Unknown. Workers marshal queries to UI.
  WindowOcclusionState get occlusionState {
    final raw = c.native_window_get_occlusion_state(nativeHandle);
    return WindowOcclusionState.fromValue(raw.value);
  }

  /// Whether GetOcclusionState() can report anything but Unknown here.
  ///
  /// **See also:** GetOcclusionState() for platform availability.
  static bool isOcclusionStateSupported() {
    return c.native_window_is_occlusion_state_supported();
  }

  /// Maximizes the window to fill the available screen space.
  ///
  /// Expands the window to occupy the maximum available area on the screen, typically excluding taskbars and docks. A window that is not shown yet stays hidden and appears maximized when it is shown, also when its host shows it as a restored window (a Flutter runner on its first frame); IsMaximized() already reports true, and Unmaximize() takes it back.
  void maximize() {
    c.native_window_maximize(nativeHandle);
  }

  /// Sets whether the window fills its monitor's work area vertically.
  ///
  /// Preserves horizontal position and width. Disabling restores the vertical position and height saved by the first successful enable. Native resizing away from that geometry ends this state. The state belongs to the native window and is shared by wrappers. This is not full maximization and emits ordinary move/resize events, not WindowMaximizedEvent.
  ///
  /// - `isMaximizedVertically`: true to stretch vertically, false to restore.
  ///
  /// Returns: true if applied; false if unsupported, invalid, minimized, fully maximized, full screen, docked, or rejected by the window system.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ❌ Not supported - Returns false
  /// - Windows: ✅ Supported - Uses the nearest monitor's work area
  /// - Linux: ❌ Not supported - Returns false
  /// - Android: ❌ Not applicable - Returns false
  /// - iOS: ❌ Not applicable - Returns false
  /// - OpenHarmony: ❌ Not supported - Returns false
  bool setMaximizedVertically(bool isMaximizedVertically) {
    return c.native_window_set_maximized_vertically(
      nativeHandle,
      isMaximizedVertically,
    );
  }

  /// Checks if this window is vertically maximized by this library.
  ///
  /// Returns: true while the applied geometry remains; false otherwise.
  ///
  /// **See also:** SetMaximizedVertically() for platform availability.
  bool get isMaximizedVertically {
    return c.native_window_is_maximized_vertically(nativeHandle);
  }

  /// Checks if vertical maximization is available on this platform.
  ///
  /// Returns: true on Windows, false elsewhere.
  static bool isVerticalMaximizeSupported() {
    return c.native_window_is_vertical_maximize_supported();
  }

  /// Docks the window as a desktop toolbar, reserving screen space.
  ///
  /// Uses the nearest monitor and the space left by other desktop toolbars. Repeated calls update the same reservation. Changes to other toolbars or display geometry reposition it. Undock() restores the original bounds; native destruction releases the reservation. All wrappers share the state. Successful changes emit WindowDockedEvent; Undock() emits WindowUndockedEvent. This is a desktop toolbar reservation, not Windows Snap Layouts.
  ///
  /// - `side`: Left or Right; None is invalid (use Undock()).
  /// - `width`: Desired outer width in logical pixels, finite and positive.
  ///
  /// Returns: true if registered and positioned; false if unsupported, invalid, minimized, maximized, full screen, too wide, or rejected by the shell.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ❌ Not supported - Returns false
  /// - Windows: ✅ Supported - Shell application desktop toolbar (appbar)
  /// - Linux: ❌ Not supported - Returns false
  /// - Android: ❌ Not applicable - Returns false
  /// - iOS: ❌ Not applicable - Returns false
  /// - OpenHarmony: ❌ Not supported - Returns false
  bool dock(WindowDockSide side, double width) {
    return c.native_window_dock(nativeHandle, side.raw, width);
  }

  /// Removes this window's desktop space reservation and restores its bounds.
  ///
  /// Returns: true if undocked or already undocked on a supported platform; false if unsupported, invalid, or the shell rejects removal.
  ///
  /// **See also:** Dock() for platform availability.
  bool undock() {
    return c.native_window_undock(nativeHandle);
  }

  /// Gets the screen edge this window reserves through Dock().
  ///
  /// Returns: The reserved edge, or None when undocked, unsupported or invalid.
  ///
  /// **See also:** Dock() for platform availability.
  WindowDockSide get dockSide {
    final raw = c.native_window_get_dock_side(nativeHandle);
    return WindowDockSide.fromValue(raw.value);
  }

  /// Checks if desktop toolbar docking is available on this platform.
  ///
  /// Returns: true on Windows with a running shell, false elsewhere.
  static bool isDockingSupported() {
    return c.native_window_is_docking_supported();
  }

  /// Restores the window from maximized state to its previous size.
  ///
  /// Returns the window to the size and position it had before being maximized.
  void unmaximize() {
    c.native_window_unmaximize(nativeHandle);
  }

  /// Checks if the window is currently maximized.
  ///
  /// Returns: true if the window is maximized, false otherwise
  bool get isMaximized {
    return c.native_window_is_maximized(nativeHandle);
  }

  /// Minimizes the window, hiding it from the desktop.
  ///
  /// Reduces the window to an icon in the taskbar or dock. The window remains open but is not visible on the desktop.
  void minimize() {
    c.native_window_minimize(nativeHandle);
  }

  /// Restores a minimized window: the opposite of Minimize().
  ///
  /// The window comes back in the state it was minimized from, maximized included. A window that is not minimized is left as it is; Unmaximize() is the opposite of Maximize().
  void restore() {
    c.native_window_restore(nativeHandle);
  }

  /// Checks if the window is currently minimized.
  ///
  /// Returns: true if the window is minimized, false otherwise
  bool get isMinimized {
    return c.native_window_is_minimized(nativeHandle);
  }

  /// Sets the window's fullscreen state.
  ///
  /// In fullscreen mode, the window occupies the entire screen with no window decorations (title bar, borders) visible. The change is reported by WindowEnteredFullScreenEvent and WindowExitedFullScreenEvent; on macOS and Linux it completes asynchronously, so IsFullScreen() may still return the old state right after this call.
  ///
  /// - `value`: true to enter fullscreen mode, false to exit
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Native fullscreen, completed asynchronously.
  /// - Windows: ✅ Borderless screen-sized window.
  /// - Linux: ⚠️ Window-manager controlled; completion is asynchronous.
  /// - Android: ❌ The current backend does not change fullscreen state.
  /// - iOS: ⚠️ Sets the root controller's modal presentation style; it does not present or dismiss the controller.
  /// - OpenHarmony: ⚠️ Supported freeform main/child windows use public SDK immersive maximize and recover, restoring a previous maximized state. The SDK may reject unsupported children or supported-mode restrictions. Outside a freeform workspace, content layout/system-bar requests retain their SDK restrictions. A phone child's SDK fullscreen flag can be true while its floating frame is unchanged. Calls submit asynchronously; queries and events report confirmed SDK state, not request submission.
  set isFullScreen(bool value) {
    c.native_window_set_full_screen(nativeHandle, value);
  }

  /// Checks if the window is currently in fullscreen mode.
  ///
  /// Returns: true if the window is fullscreen, false otherwise
  ///
  /// **See also:** SetFullScreen() for platform availability and confirmed-state semantics.
  bool get isFullScreen {
    return c.native_window_is_full_screen(nativeHandle);
  }

  /// Sets the window's position and size simultaneously.
  ///
  /// This method sets both the window's position and size in a single operation, which can be more efficient than separate calls to SetPosition() and SetSize().
  ///
  /// - `value`: Rectangle containing the desired position and size
  set bounds(Rectangle value) {
    final valuePointer = value.allocNative();
    c.native_window_set_bounds(nativeHandle, valuePointer.ref);
    Rectangle.freeNative(valuePointer);
  }

  /// Animates the window to the supplied outer bounds.
  ///
  /// Completion is asynchronous. Observe move/resize events or GetBounds() for the result. For an immediate fallback after false, call SetBounds().
  ///
  /// - `bounds`: Outer bounds in logical screen coordinates, with a top-left origin and finite positive width and height.
  ///
  /// Returns: true if the native animation was submitted; false if unsupported, invalid or full screen. False leaves the window unchanged.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Supported - Uses the NSWindow frame animator
  /// - Windows: ❌ Not supported - Returns false
  /// - Linux: ❌ Not supported - Returns false
  /// - Android: ❌ Not applicable - Returns false
  /// - iOS: ❌ Not applicable - Returns false
  /// - OpenHarmony: ❌ Not supported - Returns false
  bool animateBounds(Rectangle bounds) {
    final boundsPointer = bounds.allocNative();
    final result = c.native_window_animate_bounds(
      nativeHandle,
      boundsPointer.ref,
    );
    Rectangle.freeNative(boundsPointer);
    return result;
  }

  /// Checks if native window frame animations are available.
  ///
  /// Returns: true on macOS, false elsewhere.
  static bool isBoundsAnimationSupported() {
    return c.native_window_is_bounds_animation_supported();
  }

  /// Gets the window's current position and size.
  ///
  /// The returned rectangle includes the window frame and decorations.
  ///
  /// Returns: Rectangle containing the current position and size of the window
  Rectangle get bounds {
    final raw = c.native_window_get_bounds(nativeHandle);
    return Rectangle.fromNative(raw);
  }

  /// Sets the position and size of the window's content area.
  ///
  /// This method sets both the content area's position and size in a single operation, which can be more efficient than separate calls to SetPosition() and SetContentSize(). The content area excludes window decorations like title bar and borders.
  ///
  /// - `value`: Rectangle containing the desired position and size of the content area
  set contentBounds(Rectangle value) {
    final valuePointer = value.allocNative();
    c.native_window_set_content_bounds(nativeHandle, valuePointer.ref);
    Rectangle.freeNative(valuePointer);
  }

  /// Gets the position and size of the window's content area.
  ///
  /// The returned rectangle excludes window decorations and represents the drawable content area of the window.
  ///
  /// Returns: Rectangle containing the current position and size of the content area
  Rectangle get contentBounds {
    final raw = c.native_window_get_content_bounds(nativeHandle);
    return Rectangle.fromNative(raw);
  }

  /// Converts a point from content-area coordinates to screen coordinates.
  ///
  /// Accounts for the title bar, window borders, and the current display scale factor. Multi-monitor desktops may produce negative coordinates on displays positioned left of or above the primary display.
  ///
  /// - `clientPoint`: Point in logical points relative to the top-left corner of the window's content area (y downward, matching View coordinates).
  ///
  /// Returns: Point in virtual-desktop logical screen coordinates (primary display top-left origin, y downward), or {0, 0} if the native window is unavailable or destroyed.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported - Converts from content-area logical points and flips the AppKit screen y axis.
  /// - Windows: ✅ Fully supported - Scales by the window's Per-Monitor V2 DPI and maps through the unified logical desktop coordinate space.
  /// - Linux: ⚠️ Partial - X11 returns desktop logical coordinates including the content offset; Wayland cannot report global window position, so results are relative to the window origin.
  /// - Android: ⚠️ Partial - Returns client_point when attached (window origin is {0, 0}), or {0, 0} when unavailable.
  /// - iOS: ✅ Fully supported - Offsets by the UIWindow frame origin in logical points.
  /// - OpenHarmony: ✅ Fully supported - Offsets by the attached window's logical content origin.
  Point clientToScreen(Point clientPoint) {
    final clientPointPointer = clientPoint.allocNative();
    final raw = c.native_window_client_to_screen(
      nativeHandle,
      clientPointPointer.ref,
    );
    Point.freeNative(clientPointPointer);
    return Point.fromNative(raw);
  }

  /// Converts a point from screen coordinates to content-area coordinates.
  ///
  /// Inverse of ClientToScreen().
  ///
  /// - `screenPoint`: Point in virtual-desktop logical screen coordinates (primary display top-left origin, y downward).
  ///
  /// Returns: Point in logical points relative to the top-left corner of the window's content area (y downward), or {0, 0} if the native window is unavailable or destroyed.
  ///
  /// **See also:** ClientToScreen() for platform availability.
  Point screenToClient(Point screenPoint) {
    final screenPointPointer = screenPoint.allocNative();
    final raw = c.native_window_screen_to_client(
      nativeHandle,
      screenPointPointer.ref,
    );
    Point.freeNative(screenPointPointer);
    return Point.fromNative(raw);
  }

  /// Converts a rectangle from content-area coordinates to screen coordinates.
  ///
  /// - `clientRect`: Rectangle in logical points relative to the top-left corner of the window's content area (y downward, matching View coordinates).
  ///
  /// Returns: Rectangle in virtual-desktop logical screen coordinates (primary display top-left origin, y downward) with its origin converted via ClientToScreen() and its logical width and height preserved exactly (including fractional and negative coordinates). If the native window is unavailable or destroyed, the origin falls back to {0, 0} while preserving client_rect.width and client_rect.height.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported - Converts origin via ClientToScreen() and preserves logical width and height.
  /// - Windows: ✅ Fully supported - Converts origin via ClientToScreen() through the unified logical desktop coordinate space and preserves logical width and height.
  /// - Linux: ⚠️ Partial - X11 returns desktop logical coordinates including the content offset; Wayland cannot report global window position, so results are relative to the window origin.
  /// - Android: ⚠️ Partial - Preserves client_rect when attached (window origin is {0, 0}), or falls back to origin {0, 0} when unavailable.
  /// - iOS: ✅ Fully supported - Offsets origin by the UIWindow frame origin in logical points and preserves logical width and height.
  /// - OpenHarmony: ✅ Fully supported - Offsets origin by the attached window's logical content origin and preserves logical width and height.
  ///
  /// **See also:** ClientToScreen(), ScreenRectToClient()
  Rectangle clientRectToScreen(Rectangle clientRect) {
    final clientRectPointer = clientRect.allocNative();
    final raw = c.native_window_client_rect_to_screen(
      nativeHandle,
      clientRectPointer.ref,
    );
    Rectangle.freeNative(clientRectPointer);
    return Rectangle.fromNative(raw);
  }

  /// Converts a rectangle from screen coordinates to content-area coordinates.
  ///
  /// Inverse of ClientRectToScreen().
  ///
  /// - `screenRect`: Rectangle in virtual-desktop logical screen coordinates (primary display top-left origin, y downward).
  ///
  /// Returns: Rectangle in logical points relative to the top-left corner of the window's content area (y downward) with its origin converted via ScreenToClient() and its logical width and height preserved exactly (including fractional and negative coordinates). If the native window is unavailable or destroyed, the origin falls back to {0, 0} while preserving screen_rect.width and screen_rect.height.
  ///
  /// **See also:** ClientRectToScreen() for platform availability.
  Rectangle screenRectToClient(Rectangle screenRect) {
    final screenRectPointer = screenRect.allocNative();
    final raw = c.native_window_screen_rect_to_client(
      nativeHandle,
      screenRectPointer.ref,
    );
    Rectangle.freeNative(screenRectPointer);
    return Rectangle.fromNative(raw);
  }

  /// Gets the non-client frame insets around the window's content area.
  ///
  /// Reflects the current effective frame insets, including when the window is frameless or when content extends under the title bar.
  ///
  /// Returns: Top, right, bottom, and left distances in logical points from the outer window bounds (GetBounds()) to the content area (GetContentBounds()), including the title bar and system borders. Returns {0, 0, 0, 0} when frameless or when the native window is unavailable or destroyed.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported - Derived from the NSWindow frame and content rect (zero when frameless or IsContentUnderTitleBar() is true).
  /// - Windows: ✅ Fully supported - Derived from GetWindowRect(), GetClientRect(), and client origin scaled by the window's Per-Monitor V2 DPI.
  /// - Linux: ⚠️ Partial - Reports GTK client-side header bar / decoration insets or X11 frame extents once mapped; zero before mapping or when undecorated.
  /// - Android: ❌ Not applicable - Always returns {0, 0, 0, 0}.
  /// - iOS: ❌ Not applicable - Always returns {0, 0, 0, 0}.
  /// - OpenHarmony: ✅ Fully supported - Derived from the attached window's windowRect and drawableRect in logical points.
  EdgeInsets get frameInsets {
    final raw = c.native_window_get_frame_insets(nativeHandle);
    return EdgeInsets.fromNative(raw);
  }

  /// Gets the window's effective backing pixel scale factor.
  ///
  /// Returns the ratio of physical backing pixels to logical points for this window's current display (for example, `1.0` at 96 DPI / 100%, `1.25` at 125%, `1.5` at 150%, `1.75` at 175%, and `2.0` at 200% / Retina).
  ///
  /// This value is distinct from accessibility text scaling (SystemTypographySnapshot::text_scale_factor): `GetScaleFactor()` maps logical coordinates to physical backing pixels, whereas text scaling adjusts font sizes in logical points. Subscribe to WindowScaleFactorChangedEvent to observe cross-display or system DPI transitions.
  ///
  /// When nativeapi quantizes logical coordinates or rectangles to integer backing pixels, coordinates use consistent half-up rounding (`floor(logical * scale + 0.5 + 1e-8)`) across both positive and negative values, and rectangle boundaries snap each edge (`left = snap(x)`, `right = snap(x + width)`) so adjacent rectangles share exact physical boundaries without 1-pixel gaps or overlaps.
  ///
  /// Returns: A finite positive scale factor, or `1.0` if the native window is unavailable or destroyed.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported - Queries `NSWindow.backingScaleFactor` (falling back to the window's `NSScreen.backingScaleFactor`).
  /// - Windows: ✅ Fully supported - Queries Per-Monitor V2 DPI via `GetDpiForWindow` / `GetDpiForMonitor` divided by 96.0 (shared by both classic Win32 and WinUI 3 windows).
  /// - Linux: ✅ Fully supported - On GTK 4.12+ queries `gdk_surface_get_scale` for fractional Wayland/compositor scale factors when realized, falling back to `gtk_widget_get_scale_factor`; on GTK 3 queries `gtk_widget_get_scale_factor` / `gdk_window_get_scale_factor`.
  /// - Android: ✅ Fully supported - Queries `DisplayMetrics.density` for the attached activity window.
  /// - iOS: ✅ Fully supported - Queries `UIWindow.screen.scale` (falling back to `UIScreen.mainScreen.scale`).
  /// - OpenHarmony: ✅ Fully supported - Queries the attached window's display density scale factor.
  double get scaleFactor {
    return c.native_window_get_scale_factor(nativeHandle);
  }

  /// Sets the window's size with optional animation.
  ///
  /// Changes the window's outer size including frame and decorations. If animate is true, the resize will be smoothly animated on supported platforms.
  ///
  /// - `size`: The new size for the window
  /// - `animate`: Whether to animate the size change
  void setSize(Size size, bool animate) {
    final sizePointer = size.allocNative();
    c.native_window_set_size(nativeHandle, sizePointer.ref, animate);
    Size.freeNative(sizePointer);
  }

  /// Gets the window's current outer size.
  ///
  /// Returns: Size The current size of the window including frame and decorations
  Size get size {
    final raw = c.native_window_get_size(nativeHandle);
    return Size.fromNative(raw);
  }

  /// Sets the size of the window's content area.
  ///
  /// This sets the size of the drawable content area, excluding window decorations like title bar and borders. The actual window size will be larger to accommodate the frame.
  ///
  /// - `value`: The desired size of the content area
  set contentSize(Size value) {
    final valuePointer = value.allocNative();
    c.native_window_set_content_size(nativeHandle, valuePointer.ref);
    Size.freeNative(valuePointer);
  }

  /// Gets the size of the window's content area.
  ///
  /// Returns: Size The current size of the content area excluding decorations
  Size get contentSize {
    final raw = c.native_window_get_content_size(nativeHandle);
    return Size.fromNative(raw);
  }

  /// Sets the minimum size the window can be resized to.
  ///
  /// Prevents the user from resizing the window smaller than the specified size. This applies to the outer window size including decorations.
  ///
  /// - `value`: The minimum allowed size
  set minimumSize(Size value) {
    final valuePointer = value.allocNative();
    c.native_window_set_minimum_size(nativeHandle, valuePointer.ref);
    Size.freeNative(valuePointer);
  }

  /// Gets the current minimum size constraint.
  ///
  /// Returns: Size The minimum size the window can be resized to
  Size get minimumSize {
    final raw = c.native_window_get_minimum_size(nativeHandle);
    return Size.fromNative(raw);
  }

  /// Sets the maximum size the window can be resized to.
  ///
  /// Prevents the user from resizing the window larger than the specified size. This applies to the outer window size including decorations.
  ///
  /// - `value`: The maximum allowed size
  set maximumSize(Size value) {
    final valuePointer = value.allocNative();
    c.native_window_set_maximum_size(nativeHandle, valuePointer.ref);
    Size.freeNative(valuePointer);
  }

  /// Gets the current maximum size constraint.
  ///
  /// Returns: Size The maximum size the window can be resized to
  Size get maximumSize {
    final raw = c.native_window_get_maximum_size(nativeHandle);
    return Size.fromNative(raw);
  }

  /// Constrains user-driven resizing to a fixed width/height ratio.
  ///
  /// The ratio applies to the content area (the title bar and borders are not counted) while the user drags a window edge. It does not change the current size and is not enforced by SetSize(), SetContentSize() or SetBounds(). Minimum and maximum sizes still apply on top of the ratio.
  ///
  /// - `value`: Desired width divided by height, e.g. 16.0 / 9.0. Values of 0 or less remove the constraint.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported
  /// - Windows: ✅ Fully supported
  /// - Linux: ⚠️ Partial - Applied via GDK aspect geometry hints, which the window manager may honor loosely. GTK also applies them to programmatic resizes, so SetSize(), SetContentSize() and SetBounds() are adjusted to the ratio while one is set. With client-side decorations the content ratio can be off by a pixel after a resize.
  /// - Android: ❌ Not applicable - Always ignored
  /// - iOS: ❌ Not applicable - Always ignored
  /// - OpenHarmony: ⚠️ API 21+ uses a nonpersistent content-ratio constraint on supported main windows, effective during floating-window edge drags. SDK rejection leaves the last successful constraint unchanged. UI calls submit without blocking; workers wait for SDK completion. Nonfinite inputs are ignored. Programmatic resizing remains unconstrained. Clearing uses resetAspectRatio(), which also clears a saved SDK ratio.
  set aspectRatio(double value) {
    c.native_window_set_aspect_ratio(nativeHandle, value);
  }

  /// Gets the aspect ratio constraint set by SetAspectRatio().
  ///
  /// On OpenHarmony this is the last successfully applied nativeapi constraint, shared by aliases of the same live window. The SDK exposes no ratio getter; changes made directly by the ArkTS host are not reflected here.
  ///
  /// Returns: Width divided by height, or 0 when no constraint is set.
  double get aspectRatio {
    return c.native_window_get_aspect_ratio(nativeHandle);
  }

  /// Sets whether the window can be resized by the user.
  ///
  /// When disabled, the user cannot resize the window by dragging its edges or corners. Programmatic resizing via SetSize() is still possible.
  ///
  /// - `value`: true to allow resizing, false to disable
  set isResizable(bool value) {
    c.native_window_set_resizable(nativeHandle, value);
  }

  /// Checks if the window can be resized by the user.
  ///
  /// Returns: true if user can resize the window, false otherwise
  bool get isResizable {
    return c.native_window_is_resizable(nativeHandle);
  }

  /// Sets whether the window can be moved by the user.
  ///
  /// When disabled, the user cannot move the window by dragging its title bar. Programmatic positioning via SetPosition() is still possible.
  ///
  /// With TitleBarStyle::Hidden the system does not move the window on its own regardless; this setting is kept and applies again once the title bar is shown.
  ///
  /// - `value`: true to allow moving, false to disable
  set isMovable(bool value) {
    c.native_window_set_movable(nativeHandle, value);
  }

  /// Checks if the window can be moved by the user.
  ///
  /// Returns: true if user can move the window, false otherwise
  bool get isMovable {
    return c.native_window_is_movable(nativeHandle);
  }

  /// Sets whether the window can be minimized by the user.
  ///
  /// Controls the availability of minimize functionality in the window's title bar and system menu. Programmatic minimizing is still possible.
  ///
  /// - `value`: true to allow minimizing, false to disable
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Native caption policy
  /// - Windows: ✅ Native caption policy
  /// - Linux: ⚠️ GTK controls and window-manager policy hints
  /// - Android: ❌ Setter ignored
  /// - iOS: ❌ Setter ignored
  /// - OpenHarmony: ⚠️ Public SDK caption buttons on supported decorated windows. These are caption-only policies; other system gestures are unaffected. Independent policies survive collective button hiding and title-bar style changes; programmatic Minimize/Maximize remain available, while Close() retains its documented child-only restriction. SDK refusal preserves the last applied policies. Desktop main windows start with enabled policies; other window profiles return false until a button request succeeds. Native destruction returns false. There is no individual SDK getter; external button edits do not rewrite these independent policies.
  set isMinimizable(bool value) {
    c.native_window_set_minimizable(nativeHandle, value);
  }

  /// Checks if the window can be minimized by the user.
  ///
  /// Returns: true if user can minimize the window, false otherwise
  ///
  /// **See also:** SetMinimizable() for platform availability and policy semantics.
  bool get isMinimizable {
    return c.native_window_is_minimizable(nativeHandle);
  }

  /// Sets whether the window can be maximized by the user.
  ///
  /// Controls the availability of maximize functionality in the window's title bar and system menu. Programmatic maximizing is still possible.
  ///
  /// - `value`: true to allow maximizing, false to disable
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Independent zoom policy; does not change resizability or fullscreen. Native zoom actions obey it; explicit Maximize()/Unmaximize() remain available.
  /// - Windows: ✅ Native caption policy
  /// - Linux: ⚠️ GTK controls and window-manager policy hints
  /// - Android: ❌ Setter ignored
  /// - iOS: ❌ Setter ignored
  /// - OpenHarmony: ⚠️ Public SDK caption buttons on supported decorated windows. These are caption-only policies; native title-bar double-click still maximizes even when the maximize button is hidden. Independent policies survive collective button hiding and title-bar style changes; programmatic Minimize/Maximize remain available, while Close() retains its documented child-only restriction. SDK refusal preserves the last applied policies. Desktop main windows start with enabled policies; other window profiles return false until a button request succeeds. Native destruction returns false. There is no individual SDK getter; external button edits do not rewrite these independent policies.
  set isMaximizable(bool value) {
    c.native_window_set_maximizable(nativeHandle, value);
  }

  /// Checks if the window can be maximized by the user.
  ///
  /// Returns: true if user can maximize the window, false otherwise
  ///
  /// **See also:** SetMaximizable() for platform availability and policy semantics.
  bool get isMaximizable {
    return c.native_window_is_maximizable(nativeHandle);
  }

  /// Sets whether the window can enter fullscreen mode.
  ///
  /// Controls whether the window supports fullscreen mode. On some platforms, this affects the availability of fullscreen controls in the UI.
  ///
  /// - `value`: true to allow fullscreen, false to disable
  ///
  /// **Note:** Platform availability:
  /// - macOS: ❌ The current setter is not implemented.
  /// - Windows: ❌ Setter ignored; live native windows can enter borderless fullscreen.
  /// - Linux: ❌ The current setter is not implemented.
  /// - Android: ❌ Setter ignored.
  /// - iOS: ❌ Setter ignored.
  /// - OpenHarmony: ⚠️ Changes the public supported-mode mask (Window API 26+, or the primary WindowStage API 15+ fallback). The SDK couples fullscreen and nonimmersive maximize, so disabling this mode blocks both. Other mode bits are preserved. Main windows start from the attached Ability's declared modes; a floating child can establish its floating baseline. Hosts must publish known higher-priority StartOptions/direct-SDK overrides through the OHOS host seam, since there is no public live mask getter. Requests that would leave an invalid/empty mode set are ignored. UI requests are queued asynchronously; workers wait for their own SDK completion. SDK refusal preserves the preceding policy, and destruction cancels pending requests. This policy does not control phone content-layout/system-bar flags.
  set isFullScreenable(bool value) {
    c.native_window_set_full_screenable(nativeHandle, value);
  }

  /// Checks if the window supports fullscreen mode.
  ///
  /// Returns: true if fullscreen is supported, false otherwise
  ///
  /// **See also:** SetFullScreenable() for platform policy semantics. On OpenHarmony the getter reports a host-published/successfully applied mask or the declared primary baseline; an unknown child baseline and destroyed windows return false. Unreported host SDK changes are not reflected.
  bool get isFullScreenable {
    return c.native_window_is_full_screenable(nativeHandle);
  }

  /// Sets whether the window can be closed by the user.
  ///
  /// When disabled, the close button in the title bar is hidden or disabled. The window can still be closed programmatically.
  ///
  /// - `value`: true to allow closing, false to disable
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Native caption policy
  /// - Windows: ✅ Native caption policy
  /// - Linux: ⚠️ GTK controls and window-manager policy hints
  /// - Android: ❌ Setter ignored
  /// - iOS: ❌ Setter ignored
  /// - OpenHarmony: ⚠️ Public SDK caption buttons on supported decorated windows. These are caption-only policies; other system gestures are unaffected. Independent policies survive collective button hiding and title-bar style changes; programmatic Minimize/Maximize remain available, while Close() retains its documented child-only restriction. SDK refusal preserves the last applied policies. Desktop main windows start with enabled policies; other window profiles return false until a button request succeeds. Native destruction returns false. There is no individual SDK getter; external button edits do not rewrite these independent policies.
  set isClosable(bool value) {
    c.native_window_set_closable(nativeHandle, value);
  }

  /// Checks if the window can be closed by the user.
  ///
  /// Returns: true if user can close the window, false otherwise
  ///
  /// **See also:** SetClosable() for platform availability and policy semantics.
  bool get isClosable {
    return c.native_window_is_closable(nativeHandle);
  }

  /// Sets the visibility of window control buttons.
  ///
  /// Controls the visibility of window control buttons (minimize, maximize, close) in the title bar. When hidden, the buttons are not visible but the window can still be controlled programmatically. Independent minimize, maximize and close policies survive hiding/showing the group. Changing the title-bar style resets group visibility to the style's default. A hidden title bar on Windows or Linux cannot display native buttons; restore Normal first.
  ///
  /// - `value`: true to show window control buttons, false to hide them
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported - Hides/shows the traffic light buttons (red, yellow, green)
  /// - Windows: ✅ Native caption styles. The close policy disables SC_CLOSE independently, preserving minimize/maximize buttons.
  /// - Linux: ⚠️ GTK standard header controls; X11 server-side decoration hints depend on the window manager. Application-drawn buttons are unaffected.
  /// - Android: ❌ Not applicable - Mobile apps don't have window control buttons
  /// - iOS: ❌ Not applicable - Mobile apps don't have window control buttons
  /// - OpenHarmony: ⚠️ Uses public SDK title-button visibility on supported decorated windows (normally a freeform main window). Unsupported phone/child requests are ignored. The getter reads the live SDK button-area size, so an externally configured nonempty subset also counts as visible. Layout updates and full-screen hover behavior are managed by the system.
  set isWindowControlButtonsVisible(bool value) {
    c.native_window_set_window_control_buttons_visible(nativeHandle, value);
  }

  /// Checks if the window control buttons are visible.
  ///
  /// Returns: true if window control buttons are visible, false if hidden
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported - Returns actual visibility state
  /// - Windows: ✅ Reads native caption styles; false with a hidden title bar, in fullscreen or after native destruction.
  /// - Linux: ⚠️ Reads the GTK header control-group flag; for server-side decorations reads the requested policy. False with a hidden title bar, in fullscreen or after native destruction.
  /// - Android: ❌ Not applicable - Always returns false
  /// - iOS: ❌ Not applicable - Always returns false
  /// - OpenHarmony: ⚠️ Reads the live SDK title-button area, including controls explicitly shown over a hidden title bar. False for unavailable/closed windows, empty areas or SDK errors.
  ///
  /// **See also:** SetWindowControlButtonsVisible() for details.
  bool get isWindowControlButtonsVisible {
    return c.native_window_is_window_control_buttons_visible(nativeHandle);
  }

  /// Sets whether the window stays on top of other windows.
  ///
  /// When enabled, the window will remain visible above other windows even when it doesn't have focus.
  ///
  /// - `value`: true to keep on top, false for normal behavior
  set isAlwaysOnTop(bool value) {
    c.native_window_set_always_on_top(nativeHandle, value);
  }

  /// Checks if the window is set to always stay on top.
  ///
  /// Returns: true if window stays on top, false otherwise
  bool get isAlwaysOnTop {
    return c.native_window_is_always_on_top(nativeHandle);
  }

  /// Sets the stacking level of the window relative to system chrome.
  ///
  /// Higher levels keep the window above the menu bar, Dock, or taskbar. On macOS, levels at or above WindowLevel::Status also allow SetBounds() to span the full display without being constrained below the menu bar. Setting Floating, Status, or ScreenSaver implies always-on-top; setting Normal clears it.
  ///
  /// - `level`: The desired stacking level
  ///
  /// Returns: true if the level was applied, false if unsupported or invalid
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported - Maps to NSWindow levels (Normal, Floating, Status, ScreenSaver) and skips AppKit frame clamping at Status and above.
  /// - Windows: ✅ Supported - Normal uses HWND_NOTOPMOST; Floating, Status and ScreenSaver use HWND_TOPMOST (a borderless topmost window covers the taskbar).
  /// - Linux: ⚠️ Supported on X11 via _NET_WM_STATE_ABOVE; compositor-dependent on Wayland.
  /// - Android: ❌ Not applicable - Always returns false
  /// - iOS: ❌ Not applicable - Always returns false
  /// - OpenHarmony: ❌ Not applicable - Always returns false
  bool setLevel(WindowLevel level) {
    return c.native_window_set_level(nativeHandle, level.raw);
  }

  /// Gets the current stacking level of the window.
  ///
  /// Returns: The current WindowLevel, or WindowLevel::Normal when unavailable.
  ///
  /// **See also:** SetLevel() for platform availability.
  WindowLevel get level {
    final raw = c.native_window_get_level(nativeHandle);
    return WindowLevel.fromValue(raw.value);
  }

  /// Sets whether the window stays beneath all other normal windows.
  ///
  /// When enabled the window stays behind every other application window, even while it has focus, but remains above the desktop. Use this for desktop widgets or wallpaper-like windows. Enabling this clears any SetAlwaysOnTop() setting and vice versa.
  ///
  /// - `value`: true to keep the window at the bottom of the stacking order, false for normal behavior
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported - The window level is lowered below the normal window level.
  /// - Windows: ✅ Fully supported - The window is pinned to the bottom of the Z order and stays there when activated.
  /// - Linux: ✅ Fully supported - Uses the _NET_WM_STATE_BELOW hint; honored by most window managers.
  /// - Android: ❌ Not applicable - Always ignored
  /// - iOS: ❌ Not applicable - Always ignored
  /// - OpenHarmony: ❌ Not applicable - Always ignored
  set isAlwaysOnBottom(bool value) {
    c.native_window_set_always_on_bottom(nativeHandle, value);
  }

  /// Checks if the window is set to always stay at the bottom.
  ///
  /// Returns: true if the window stays beneath other windows, false otherwise
  bool get isAlwaysOnBottom {
    return c.native_window_is_always_on_bottom(nativeHandle);
  }

  /// Sets the window this window belongs to, making it a child window.
  ///
  /// A child window always stays above its parent and is hidden while the parent is minimized. Tool palettes, floating toolbars and inspectors are child windows. The relationship does not keep either window alive, and a window has at most one parent.
  ///
  /// What else follows from the relationship is decided by the platform, see below. For behaviour that must be the same everywhere — a child that follows its parent — listen to the parent's WindowMovedEvent and WindowResizedEvent; closing the children before their parent avoids the difference in what closing the parent does to them.
  ///
  /// - `parent`: The new parent window, or nullptr to make this window independent again
  ///
  /// Returns: false if the relationship was not established: parent is this window or one of its descendants, either native window is gone, or the platform has no child windows
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported - The child also moves with its parent. A hidden child is attached when it is shown, because AppKit shows a window that is attached to a visible parent.
  /// - Windows: ⚠️ Owned window - Stays above its parent and is hidden with it, but does not move with it, and is destroyed when its parent is.
  /// - Linux: ⚠️ Transient window - Stays above its parent; does not move with it, and minimizing with the parent is up to the window manager. On Wayland nothing an application does can make it follow: a client neither places its toplevels nor learns where they are.
  /// - Android: ❌ Not applicable - Always ignored, returns false
  /// - iOS: ❌ Not applicable - Always ignored, returns false
  /// - OpenHarmony: ⚠️ API 19+ public SDK reparenting for attached application subwindows and parents in the same UI environment, subject to device/freeform window support. nullptr, main-window receivers and overlapping requests are rejected. UI callers receive submission status; workers wait for SDK completion.
  bool setParentWindow(Window? parent) {
    return c.native_window_set_parent_window(
      nativeHandle,
      parent?.nativeHandle ?? 0,
    );
  }

  /// Gets the window this window belongs to.
  ///
  /// Read from the native window, so it also reports a parent the embedding framework has set. On OpenHarmony only attached parents can be returned; API 19+ reads the live SDK relationship, while older SDKs use the creation relationship. SDK query failure returns nullptr.
  ///
  /// Returns: The parent window, or nullptr if this window has none
  ///
  /// **See also:** SetParentWindow() for platform availability.
  Window? get parentWindow {
    final handle = c.native_window_get_parent_window(nativeHandle);
    if (handle == 0) return null;
    return Window.fromHandle(handle);
  }

  /// Sets whether showing or focusing the window activates the application.
  ///
  /// A non-activating window can be shown and clicked without activating its application. On macOS it can also receive keyboard input. The previously active application keeps its activation state, and hiding the window does not bring the application's other windows forward. Use this for floating helper windows (quick-input palettes, pop-up translators, pickers) that should sit above a foreign app while the user keeps working in it.
  ///
  /// The window level is not changed by this call; combine it with SetAlwaysOnTop() to keep the window above other applications' windows.
  ///
  /// - `value`: true to make the window non-activating, false for normal behavior
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported - The window becomes a non-activating NSPanel that can become key but never main.
  /// - Windows: ✅ Supported - Uses WS_EX_NOACTIVATE and declines mouse activation; Show() and Focus() do not take keyboard focus while this flag is set.
  /// - Linux: ⚠️ Window-manager dependent - Sets GTK/GDK accept-focus and focus-on-map hints; Show() and Focus() do not request activation. X11 window managers normally honor these hints; Wayland compositors may ignore them.
  /// - Android: ❌ Not applicable - Always ignored
  /// - iOS: ❌ Not applicable - Always ignored
  /// - OpenHarmony: ✅ Show and Focus honor the non-activating policy for attached windows.
  set isNonActivating(bool value) {
    c.native_window_set_non_activating(nativeHandle, value);
  }

  /// Checks if the window is non-activating.
  ///
  /// Returns: true if the non-activating policy is enabled, false otherwise. See SetNonActivating() for window-manager restrictions.
  ///
  /// **See also:** SetNonActivating() for platform availability.
  bool get isNonActivating {
    return c.native_window_is_non_activating(nativeHandle);
  }

  /// Enables or disables automatic light-dismiss detection for this window.
  ///
  /// When enabled and the window is visible, clicking outside the window (and outside any owned child popup windows descending from it) or pressing the Escape key emits WindowDismissRequestedEvent on this window. The policy does not automatically hide or close the window, allowing the listener to hide, animate out, or tear down a nested popup stack. The policy belongs to the native window and is shared across wrappers.
  ///
  /// - `isLightDismiss`: true to monitor for outside clicks and Escape key presses, false to disable light-dismiss monitoring.
  ///
  /// Returns: true if the policy was applied; false if unsupported or the native window is unavailable or destroyed.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported - Installs local event monitors for outside mouse-down events and Escape key presses while visible; clicks inside owned child windows do not dismiss their ancestor.
  /// - Windows: ✅ Fully supported - Detects Escape key presses, outside clicks, and deactivation not targeting an owned descendant window.
  /// - Linux: ⚠️ Partial - Detects Escape key presses and focus loss / outside clicks not targeting an owned transient descendant (Wayland compositors may limit global outside-click visibility to focus loss).
  /// - Android: ❌ Not applicable - Always returns false.
  /// - iOS: ❌ Not applicable - Always returns false.
  /// - OpenHarmony: ❌ Not supported - Always returns false.
  bool setLightDismiss(bool isLightDismiss) {
    return c.native_window_set_light_dismiss(nativeHandle, isLightDismiss);
  }

  /// Checks if light-dismiss detection is enabled for this window.
  ///
  /// Returns: true if light-dismiss is enabled on the native window, false otherwise.
  ///
  /// **See also:** SetLightDismiss() for platform availability.
  bool get isLightDismiss {
    return c.native_window_is_light_dismiss(nativeHandle);
  }

  /// Turns this window into an owned popup of `parent`.
  ///
  /// Applies the PopupWindowOptions preset through the corresponding setters: parent, frameless, non-activating, hidden from the taskbar, light dismiss, shadow and stacking level. When the parent later closes, the popup is closed as well, so a popup never outlives its owner; the cascade runs after the parent's WindowClosedEvent and requests Close() on the popup, which still honours its own close listeners.
  ///
  /// Call it before Show(). Calling it again replaces the preset and the owner; pass `parent` as nullptr to make the window a plain window again (the options are still applied, the cascade is removed).
  ///
  /// - `parent`: The owning window, or nullptr to detach.
  /// - `options`: The preset to apply.
  ///
  /// Returns: false if a non-null parent could not be established (see SetParentWindow()); the other settings are then still applied.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported - Child window of the parent; closes with it.
  /// - Windows: ✅ Fully supported - Owned window; closes with its owner.
  /// - Linux: ⚠️ Transient window - Owned by the window manager's transient hint; closes with its parent through the WindowClosedEvent cascade.
  /// - Android: ❌ Not applicable - The setters are ignored and SetParentWindow() returns false; no cascade.
  /// - iOS: ❌ Not applicable - The setters are ignored and SetParentWindow() returns false; no cascade.
  /// - OpenHarmony: ⚠️ Only attached application subwindows - See SetParentWindow(); the cascade applies when a parent was established.
  bool setPopupWindow(Window? parent, PopupWindowOptions options) {
    final optionsPointer = options.allocNative();
    final result = c.native_window_set_popup_window(
      nativeHandle,
      parent?.nativeHandle ?? 0,
      optionsPointer.ref,
    );
    PopupWindowOptions.freeNative(optionsPointer);
    return result;
  }

  /// Checks if this window was configured as an owned popup with SetPopupWindow().
  bool get isPopupWindow {
    return c.native_window_is_popup_window(nativeHandle);
  }

  /// Returns the preset last applied by SetPopupWindow(); default-constructed if none.
  PopupWindowOptions get popupWindowOptions {
    final raw = c.native_window_get_popup_window_options(nativeHandle);
    return PopupWindowOptions.fromNative(raw);
  }

  /// Sets the window's position on the screen.
  ///
  /// Coordinates are relative to the screen's origin (typically top-left).
  ///
  /// - `value`: The new position for the window's top-left corner
  set position(Point value) {
    final valuePointer = value.allocNative();
    c.native_window_set_position(nativeHandle, valuePointer.ref);
    Point.freeNative(valuePointer);
  }

  /// Gets the window's current position on the screen.
  ///
  /// Returns: Point The position of the window's top-left corner
  Point get position {
    final raw = c.native_window_get_position(nativeHandle);
    return Point.fromNative(raw);
  }

  /// Checks whether top-level windows can be positioned at arbitrary global screen coordinates via SetPosition() / SetBounds().
  ///
  /// On Linux Wayland sessions, the display protocol does not allow regular top-level windows to choose their own global screen coordinates; callers can check this capability to fall back to anchored or in-window UI without importing platform-specific toolkit headers.
  ///
  /// Returns: true if programmatic global top-level window positioning is supported in the current display session; false otherwise.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported - Returns true
  /// - Windows: ✅ Fully supported - Returns true
  /// - Linux: ⚠️ Session-dependent - Returns true on X11/XWayland, false on native Wayland
  /// - Android: ❌ Not applicable - Returns false
  /// - iOS: ❌ Not applicable - Returns false
  /// - OpenHarmony: ❌ Not applicable - Returns false
  static bool isPositioningSupported() {
    return c.native_window_is_positioning_supported();
  }

  /// Centers the window on the screen.
  ///
  /// Moves the window to the center of the primary display. The window will be positioned so that its center point aligns with the center of the screen.
  void center() {
    c.native_window_center(nativeHandle);
  }

  /// Centers the window within the work area of the active display.
  ///
  /// Resolves the display containing the current mouse cursor via DisplayManager::GetDisplayAtCursor() (falling back to the primary display) and positions this window centered inside that display's work area.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported
  /// - Windows: ✅ Fully supported
  /// - Linux: ✅ Fully supported
  /// - Android: ❌ Not applicable - No-op
  /// - iOS: ❌ Not applicable - No-op
  /// - OpenHarmony: ✅ Supported on desktop displays
  void centerOnActiveDisplay() {
    c.native_window_center_on_active_display(nativeHandle);
  }

  /// Sets the text displayed in the window's title bar.
  ///
  /// - `value`: The new title text for the window
  set title(String value) {
    final valueNative = value.toNativeUtf8().cast<ffi.Char>();
    c.native_window_set_title(nativeHandle, valueNative);
    pkg_ffi.calloc.free(valueNative);
  }

  /// Gets the current title text of the window.
  ///
  /// Returns: std::string The current title displayed in the title bar
  String? get title {
    final resultPointer = c.native_window_get_title(nativeHandle);
    return NativeFfi.consumeCString(resultPointer);
  }

  /// Customize caption and caption-button colors. Windows WinUI3 backend only. Operates on the existing window; does not replace the host's content. Returns false when unsupported or the native window has been destroyed.
  bool setTitleBarColors(Color background, Color foreground) {
    final backgroundPointer = background.allocNative();
    final foregroundPointer = foreground.allocNative();
    final result = c.native_window_set_title_bar_colors(
      nativeHandle,
      backgroundPointer.ref,
      foregroundPointer.ref,
    );
    Color.freeNative(backgroundPointer);
    Color.freeNative(foregroundPointer);
    return result;
  }

  /// Resets custom caption and caption-button colors to the system defaults. Windows WinUI3 backend only. Returns false when unsupported or the native window has been destroyed.
  bool resetTitleBarColors() {
    return c.native_window_reset_title_bar_colors(nativeHandle);
  }

  /// Removes the native title bar and frame around the content.
  ///
  /// Enabling this mode also selects Hidden title-bar style and hides native caption buttons. Unlike Hidden alone, it gives the entire frame area to the content. Shadows and independent button policies are preserved. Disabling restores Normal title-bar style. Explicitly setting either title-bar style exits frameless mode; shapes remain independent.
  ///
  /// - `isFrameless`: true for a frameless window, false for a normal frame
  ///
  /// Returns: true when accepted (including an unchanged policy); false for an unsupported backend, invalid native window or native refusal.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Hides the native title-bar container with full-size content.
  /// - Windows: ✅ Full client frame with resize hit testing and core shadows.
  /// - Linux: ⚠️ Removes GTK decorations; server-side hints depend on the WM.
  /// - Android: ❌ No-op.
  /// - iOS: ❌ No-op.
  /// - OpenHarmony: ❌ No distinct frameless policy; no-op.
  bool setFrameless(bool isFrameless) {
    return c.native_window_set_frameless(nativeHandle, isFrameless);
  }

  /// Gets the explicit frameless policy set through SetFrameless().
  ///
  /// This does not infer the policy from host-side decoration or shape changes.
  ///
  /// Returns: true when frameless mode is requested, false otherwise
  ///
  /// **See also:** SetFrameless() for platform availability and reset semantics.
  bool get isFrameless {
    return c.native_window_is_frameless(nativeHandle);
  }

  /// Sets the style of the window's title bar.
  ///
  /// TitleBarStyle::Hidden leaves the window without a title bar and without window control buttons; the application draws its own chrome and moves the window with StartDragging(). It also resets the button visibility to what the style implies, so a SetWindowControlButtonsVisible() that is meant to override that goes after this call.
  ///
  /// - `value`: The desired title bar style
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported
  /// - Windows: ✅ Fully supported
  /// - Linux: ✅ Fully supported - Hides the window's header bar
  /// - Android: ❌ Not applicable - Always ignored
  /// - iOS: ❌ Not applicable - Always ignored
  /// - OpenHarmony: ⚠️ Changes native decorations where the device and window type support them.
  set titleBarStyle(TitleBarStyle value) {
    c.native_window_set_title_bar_style(nativeHandle, value.raw);
  }

  /// Gets the current title bar style of the window.
  ///
  /// Returns: TitleBarStyle The current title bar style
  ///
  /// **See also:** SetTitleBarStyle() for platform availability.
  TitleBarStyle get titleBarStyle {
    final raw = c.native_window_get_title_bar_style(nativeHandle);
    return TitleBarStyle.fromValue(raw.value);
  }

  /// Sets the preferred style of the compositor's window corners.
  ///
  /// This leaves the title bar, border, shadow and content geometry in place. It is a preference, not a guarantee of a particular radius: Windows does not round maximized or snapped windows, and may ignore rounding for a custom region, per-pixel transparency or a frame it does not draw.
  ///
  /// - `preference`: The desired corner style; Default restores system policy.
  ///
  /// Returns: true if the native compositor accepted the preference; false if unsupported, invalid, or the native window no longer exists. A failed call leaves the previous preference unchanged.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Supported - Configures the window content view's layer corner radius with continuous corner curve (`kCACornerCurveContinuous`) and masks-to-bounds (Default resets to system corners, DoNotRound sets 0, RoundSmall sets 6 pt, Round sets 10 pt) and invalidates the window shadow.
  /// - Windows: ✅ Supported on Windows 11 build 22000 and later - DWM corner preference
  /// - Linux: ❌ Not supported - Always returns false
  /// - Android: ❌ Not applicable - Always returns false
  /// - iOS: ❌ Not applicable - Always returns false
  /// - OpenHarmony: ⚠️ Child windows use public SDK corner radii: square 0, RoundSmall 4 vp and Round 8 vp. Default restores the radius read before this library's first request; it does not re-enter changing system policy. Main windows and invalid/dead wrappers return false. UI calls report submission; workers wait for SDK success. The shared preference record changes only on successful completion. An overlapping request returns false.
  bool setCornerPreference(WindowCornerPreference preference) {
    return c.native_window_set_corner_preference(nativeHandle, preference.raw);
  }

  /// Gets the last corner preference successfully applied by this library.
  ///
  /// This reads the library's successful preference record on the native window, not a live radius or changes made directly through another native API.
  ///
  /// Returns: The shared native window's preference, or Default when unset, unsupported or the native window no longer exists.
  ///
  /// **See also:** SetCornerPreference() for platform availability.
  WindowCornerPreference get cornerPreference {
    final raw = c.native_window_get_corner_preference(nativeHandle);
    return WindowCornerPreference.fromValue(raw.value);
  }

  /// Checks if this platform supports window corner preferences.
  ///
  /// Returns: true on macOS, supported Windows versions, or an initialized OpenHarmony Window.SessionManager host; false elsewhere.
  ///
  /// **See also:** SetCornerPreference() for platform availability.
  static bool isCornerPreferenceSupported() {
    return c.native_window_is_corner_preference_supported();
  }

  /// Sets an explicit corner radius for the window in logical points.
  ///
  /// Pass `0.0` to remove explicit corner rounding. Negative or non-finite values are rejected and return `false`.
  ///
  /// - `radius`: Corner radius in logical points (&gt;= 0.0).
  ///
  /// Returns: true if the corner radius was applied; false if unsupported, the native window no longer exists, or `radius` is negative or non-finite.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported - Applies layer corner radius with continuous corner curve and masks-to-bounds on the window's content view and invalidates the window shadow.
  /// - Windows: ❌ Not supported - Always returns false; use SetCornerPreference().
  /// - Linux: ❌ Not supported - Always returns false.
  /// - Android: ❌ Not applicable - Always returns false.
  /// - iOS: ❌ Not applicable - Always returns false.
  /// - OpenHarmony: ❌ Not supported - Always returns false; use SetCornerPreference().
  bool setCornerRadius(double radius) {
    return c.native_window_set_corner_radius(nativeHandle, radius);
  }

  /// Gets the explicit corner radius applied to this window in logical points.
  ///
  /// Returns: Corner radius in logical points, or 0.0 when unset or unsupported.
  ///
  /// **See also:** SetCornerRadius() for platform availability.
  double get cornerRadius {
    return c.native_window_get_corner_radius(nativeHandle);
  }

  /// Checks whether this window currently has an attached modal sheet.
  ///
  /// Useful for floating or non-activating panels to avoid auto-hiding on blur while a file dialog or modal sheet is attached to the window.
  ///
  /// Returns: true if an attached sheet is currently open on this window; false otherwise or on unsupported platforms.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported - Reads `NSWindow.attachedSheet != nil`.
  /// - Windows: ❌ Not applicable - Always returns false.
  /// - Linux: ❌ Not applicable - Always returns false.
  /// - Android: ❌ Not applicable - Always returns false.
  /// - iOS: ❌ Not applicable - Always returns false.
  /// - OpenHarmony: ❌ Not applicable - Always returns false.
  bool get hasAttachedSheet {
    return c.native_window_has_attached_sheet(nativeHandle);
  }

  /// Sets the accessibility title exposed for this window to assistive technologies and UI automation tools.
  ///
  /// - `value`: The accessibility title string (UTF-8).
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported - Calls `NSWindow.setAccessibilityTitle:`.
  /// - Windows: ⚠️ Stored only - Recorded for GetAccessibilityTitle(); Win32 windows expose their window title to UI Automation.
  /// - Linux: ✅ Supported - Updates GTK 4 `GTK_ACCESSIBLE_PROPERTY_LABEL` or GTK 3 `atk_object_set_name`.
  /// - Android: ❌ Not applicable - Always ignored.
  /// - iOS: ❌ Not applicable - Always ignored.
  /// - OpenHarmony: ❌ Not applicable - Always ignored.
  set accessibilityTitle(String value) {
    final valueNative = value.toNativeUtf8().cast<ffi.Char>();
    c.native_window_set_accessibility_title(nativeHandle, valueNative);
    pkg_ffi.calloc.free(valueNative);
  }

  /// Gets the accessibility title of this window.
  ///
  /// Returns: The accessibility title, or an empty string when unset or unsupported.
  ///
  /// **See also:** SetAccessibilityTitle() for platform availability.
  String? get accessibilityTitle {
    final resultPointer = c.native_window_get_accessibility_title(nativeHandle);
    return NativeFfi.consumeCString(resultPointer);
  }

  /// Sets the accessibility identifier of the window's standard close button.
  ///
  /// - `value`: The accessibility identifier string (UTF-8).
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported - Sets `accessibilityIdentifier` on `[NSWindow standardWindowButton:NSWindowCloseButton]`.
  /// - Windows: ❌ Not applicable - Always ignored.
  /// - Linux: ❌ Not applicable - Always ignored.
  /// - Android: ❌ Not applicable - Always ignored.
  /// - iOS: ❌ Not applicable - Always ignored.
  /// - OpenHarmony: ❌ Not applicable - Always ignored.
  set closeButtonAccessibilityIdentifier(String value) {
    final valueNative = value.toNativeUtf8().cast<ffi.Char>();
    c.native_window_set_close_button_accessibility_identifier(
      nativeHandle,
      valueNative,
    );
    pkg_ffi.calloc.free(valueNative);
  }

  /// Gets the accessibility identifier of the window's standard close button.
  ///
  /// Returns: The close button accessibility identifier, or an empty string when unset or unsupported.
  ///
  /// **See also:** SetCloseButtonAccessibilityIdentifier() for platform availability.
  String? get closeButtonAccessibilityIdentifier {
    final resultPointer = c
        .native_window_get_close_button_accessibility_identifier(nativeHandle);
    return NativeFfi.consumeCString(resultPointer);
  }

  /// Lets the content area take in the title bar, which becomes a transparent overlay above it.
  ///
  /// The title bar keeps its window control buttons and its height, but stops drawing a background of its own, and the content reaches the top edge of the window behind it. Use it for a window whose background - a colour or a visual effect - should run unbroken to the top edge while the system buttons stay. An application that wants no buttons and no title bar at all wants TitleBarStyle::Hidden instead.
  ///
  /// The window's frame (position and outer size) is kept; the content area grows or shrinks by the title bar instead. With TitleBarStyle::Hidden the flag is recorded but changes nothing, the content already covering the window.
  ///
  /// - `isContentUnderTitleBar`: true to take the title bar into the content area, false to give it back
  ///
  /// Returns: true if the window is now in that state, false where the platform cannot do it; the window is then left as it was
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported - NSWindowStyleMaskFullSizeContentView with a transparent title bar; the traffic lights stay over the content.
  /// - Windows: ❌ Not supported - Always returns false. The client area can be given the caption band, but the caption buttons DWM draws there stop hit-testing (they answer HTCLIENT), so they would have to be drawn and hit-tested by hand. Use TitleBarStyle::Hidden and draw the chrome.
  /// - Linux: ❌ Not supported - Always returns false. A GTK header bar is a sibling above the content, not an overlay over it.
  /// - Android: ❌ Not applicable - Always returns false
  /// - iOS: ❌ Not applicable - Always returns false
  /// - OpenHarmony: ⚠️ Uses public immersive content layout, including phone system-bar insets. UI calls report asynchronous submission; workers wait for SDK completion and confirm the actual layout flag. SDK no-op success is false on a worker when the live flag does not match the request. A pending layout request, invalid/destroyed window or SDK invocation failure returns false. Observe IsContentUnderTitleBar() for the actual layout; this does not change the native window mode or frame. On the tested API 26 computer, floating-main requests leave the live layout flag unchanged; child flags can change while the decorated content inset remains. This is not a transparent native-caption overlay. Native destruction cancels pending requests, and late completions do not publish fullscreen events.
  bool setContentUnderTitleBar(bool isContentUnderTitleBar) {
    return c.native_window_set_content_under_title_bar(
      nativeHandle,
      isContentUnderTitleBar,
    );
  }

  /// Tells whether the content area has taken in the title bar.
  ///
  /// Returns: true if the title bar is an overlay above the content; false where there are no such title bars
  ///
  /// **See also:** SetContentUnderTitleBar() for platform availability.
  bool get isContentUnderTitleBar {
    return c.native_window_is_content_under_title_bar(nativeHandle);
  }

  /// Tells whether SetContentUnderTitleBar() can do anything here.
  ///
  /// Returns: true if this platform has a title bar the content can take in
  ///
  /// **See also:** SetContentUnderTitleBar() for platform availability.
  static bool isContentUnderTitleBarSupported() {
    return c.native_window_is_content_under_title_bar_supported();
  }

  /// Sets the native window's screen capture protection policy.
  ///
  /// This is a capture API policy, not a security boundary. Capture software may ignore it. IsContentProtected() reads the policy, not whether a particular screen recorder honours it. Other wrappers of this window share the policy.
  ///
  /// - `isContentProtected`: true to request protection, false to remove it
  ///
  /// Returns: true if the native policy was applied; false when unsupported, the window is invalid, or the operating system rejects the request.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ⚠️ Sets NSWindowSharingNone, or NSWindowSharingReadOnly when disabled. Recent ScreenCaptureKit capture ignores this legacy sharing policy.
  /// - Windows: ✅ Uses WDA_EXCLUDEFROMCAPTURE on Windows 10 version 2004 and later; older systems use WDA_MONITOR (blank content). Requires DWM composition and a top-level window belonging to this process.
  /// - Linux: ❌ Not supported - Always returns false
  /// - Android: ❌ Not supported - Always returns false
  /// - iOS: ❌ Not supported - Always returns false
  /// - OpenHarmony: ⚠️ Native privacy mode requires ohos.permission.PRIVACY_WINDOW; false on denial.
  bool setContentProtection(bool isContentProtected) {
    return c.native_window_set_content_protection(
      nativeHandle,
      isContentProtected,
    );
  }

  /// Checks if the native window's capture protection policy is enabled.
  ///
  /// Returns: true if enabled; false when unset, unsupported, or unavailable.
  ///
  /// **See also:** SetContentProtection() for platform availability and capture limitations.
  bool get isContentProtected {
    return c.native_window_is_content_protected(nativeHandle);
  }

  /// Checks if this platform exposes a native capture protection policy.
  ///
  /// Returns: true on macOS, or Windows with DWM composition enabled; false elsewhere. A supported platform may still reject a particular window.
  ///
  /// **See also:** SetContentProtection() for capture limitations.
  static bool isContentProtectionSupported() {
    return c.native_window_is_content_protection_supported();
  }

  /// Sets whether the window displays a shadow.
  ///
  /// Controls the drop shadow effect around the window. On some platforms, this may affect window compositing and visual effects.
  ///
  /// - `value`: true to show shadow, false to hide it
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported - Drops the shadow of any window
  /// - Windows: ⚠️ Hidden-title-bar windows keep the desktop compositor's shadow, or use a core-managed click-through shadow once a custom shadow or a shape is applied. Without a shadow a hidden-title-bar window has no frame; its content stays in place. System-decorated windows retain the desktop compositor's restrictions.
  /// - Linux: ⚠️ Hidden-title-bar GtkWindows use a core-rendered shadow with an internal non-interactive margin; content coordinates and sizes exclude it. SetInputShape() supplies its contour, or nullptr restores a rectangle. Native X11 visual regions still clip the shadow; use independent input shaping and transparent renderer clipping for a soft exterior shadow. Decorated GTK windows use their theme shadow; server-side X11 decorations remain controlled by the window manager.
  /// - Android: ❌ Not applicable - Always ignored
  /// - iOS: ❌ Not applicable - Always ignored
  /// - OpenHarmony: ⚠️ Child windows use public setWindowShadowRadius: zero disables, 18 logical pixels enables. Main windows use the permission-gated setWindowShadowEnabled SDK, requiring the normal system_grant permission ohos.permission.SET_WINDOW_TRANSPARENT on PCs/tablets; rejection preserves the last applied record. HasShadow reports this library's last successful request (false until configured); the SDK has no public getter for existing shadow state. Native color/offset/blur defaults remain system-controlled.
  set hasShadow(bool value) {
    c.native_window_set_has_shadow(nativeHandle, value);
  }

  /// Checks if the window currently displays a shadow.
  ///
  /// Returns: true if shadow is enabled, false otherwise
  ///
  /// **See also:** SetHasShadow() for platform availability.
  bool get hasShadow {
    return c.native_window_has_shadow(nativeHandle);
  }

  /// Applies a copied custom shadow, or restores the default with nullptr.
  ///
  /// SetHasShadow() remains the visibility switch and preserves this configuration. Custom shadows are rendered by core and do not receive pointer input. Content dimensions and shape coordinates exclude the shadow's internal margin.
  ///
  /// Returns: False if the window or its decoration mode does not support custom shadows.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Hidden-title-bar windows; core draws a non-interactive child window
  /// - Windows: ✅ Hidden-title-bar windows; core draws a layered helper window
  /// - Linux: ✅ Hidden-title-bar GtkWindows; core draws in the same surface
  /// - Android: ❌ Unsupported, returns false
  /// - iOS: ❌ Unsupported, returns false
  /// - OpenHarmony: ⚠️ Attached hidden-title-bar windows with the optional NativeWindowShadowHost Stage companion and a registered transparent surface page. Core rasterizes the clipped contour on a worker; a private public-SDK helper is non-focusable and passes all pointer input through. UI calls report submission; workers wait for SDK completion. Overlapping configuration changes return false; visibility changes are serialized. Main-window native shadow suppression also needs SET_WINDOW_TRANSPARENT on supported devices.
  bool setCustomShadow(WindowShadow? shadow) {
    return c.native_window_set_custom_shadow(
      nativeHandle,
      shadow?.nativeHandle ?? 0,
    );
  }

  /// Returns an independent copy of the custom shadow, or nullptr for default.
  WindowShadow? get customShadow {
    final handle = c.native_window_get_custom_shadow(nativeHandle);
    if (handle == 0) return null;
    return WindowShadow.fromHandle(handle);
  }

  /// Sets the window's opacity (transparency level).
  ///
  /// Controls the transparency of the entire window including its content. Values outside the 0.0-1.0 range will be clamped to valid values.
  ///
  /// - `value`: Opacity value between 0.0 (fully transparent) and 1.0 (fully opaque)
  set opacity(double value) {
    c.native_window_set_opacity(nativeHandle, value);
  }

  /// Gets the window's current opacity level.
  ///
  /// Returns: float Current opacity value between 0.0 and 1.0
  double get opacity {
    return c.native_window_get_opacity(nativeHandle);
  }

  /// Replaces the window's background with a translucent material.
  ///
  /// While an effect is active it stands in for the background color: the color set with SetBackgroundColor() is kept but not shown, and comes back with VisualEffect::None. The material only shows where the window's content leaves the background unpainted. A Flutter view is made to do so for as long as the effect is active; what Flutter itself paints on top (an opaque Scaffold, for one) is the application's to make transparent.
  ///
  /// - `effect`: The material to use, or VisualEffect::None to remove it
  ///
  /// Returns: true if the effect is now in force, false if the platform or this version of it does not have it; the previous effect then stays
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported - An NSVisualEffectView behind the content view, blending with what is behind the window. It stays active while the window is in the background.
  /// - Windows: ⚠️ Depends on the version - Blur needs Windows 10, Acrylic Windows 10 1803, Mica and MicaAlt Windows 11 22H2. Windows 11 22H2 draws every effect as a system backdrop, which covers the title bar as well; before that they are blur-behind kinds, which reach the client area only and make the window lag while it is dragged. A system backdrop falls back to a solid color while the window is inactive; that is the system's doing.
  /// - Linux: ❌ Not supported - Always returns false. Blur behind a window is up to the compositor there, and GNOME has none.
  /// - Android: ❌ Not applicable - Always returns false
  /// - iOS: ❌ Not applicable - Always returns false
  /// - OpenHarmony: ❌ Not applicable - Always returns false
  bool setVisualEffect(VisualEffect effect) {
    return c.native_window_set_visual_effect(nativeHandle, effect.raw);
  }

  /// Gets the visual effect that is in force on the window.
  ///
  /// This is the last effect SetVisualEffect() returned true for. It belongs to the native window, not to this object.
  ///
  /// Returns: VisualEffect The active effect; VisualEffect::None where there are no visual effects
  ///
  /// **See also:** SetVisualEffect() for platform availability.
  VisualEffect get visualEffect {
    final raw = c.native_window_get_visual_effect(nativeHandle);
    return VisualEffect.fromValue(raw.value);
  }

  /// Tells whether SetVisualEffect() can apply an effect here.
  ///
  /// - `effect`: The effect to ask about
  ///
  /// Returns: true if this platform, in the version that is running, has the effect. VisualEffect::None is supported everywhere.
  ///
  /// **See also:** SetVisualEffect() for platform availability.
  static bool isVisualEffectSupported(VisualEffect effect) {
    return c.native_window_is_visual_effect_supported(effect.raw);
  }

  /// Sets or clears a per-window light or dark appearance override.
  ///
  /// Overrides take precedence in the following order:
  /// 1. Per-window override (Window::SetBrightness() set to Light or Dark)
  /// 2. Application-level override (Application::SetBrightness() set to Light or Dark)
  /// 3. Operating system appearance (when both window and application are Brightness::System)
  ///
  /// Passing Brightness::System clears any per-window override so the window resumes following the application-level override or the operating system appearance, including subsequent system theme changes.
  ///
  /// - `brightness`: Brightness::Light or Brightness::Dark to force that appearance on this window, or Brightness::System to clear the per-window override.
  ///
  /// Returns: true if the appearance override was applied or cleared; false if per-window brightness is unsupported, the window is invalid or closed, or the window is an OS status-bar host window (IsStatusBarWindow() == true).
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported - Sets NSWindow.appearance (Aqua, DarkAqua, or nil to inherit); rejects NSStatusBarWindow hosts
  /// - Windows: ✅ Fully supported - Applies DWMWA_USE_IMMERSIVE_DARK_MODE per HWND and preserves overrides across Application::SetBrightness() and system theme changes
  /// - Linux: ⚠️ Partial - Records per-window override and toggles nativeapi-brightness-dark / nativeapi-brightness-light CSS classes on the GTK window; compositor chrome may still follow desktop theme
  /// - Android: ❌ Not applicable - Always returns false
  /// - iOS: ❌ Not applicable - Always returns false
  /// - OpenHarmony: ❌ Not applicable - Always returns false
  bool setBrightness(Brightness brightness) {
    return c.native_window_set_brightness(nativeHandle, brightness.raw);
  }

  /// Gets this window's per-window light or dark appearance override.
  ///
  /// Returns: Brightness::Light or Brightness::Dark when a per-window override is active, or Brightness::System when inheriting from the application and system appearance (or when the window is invalid/closed).
  ///
  /// **See also:** SetBrightness() for platform availability.
  Brightness get brightness {
    final raw = c.native_window_get_brightness(nativeHandle);
    return Brightness.fromValue(raw.value);
  }

  /// Checks whether per-window light/dark appearance overrides are supported on this platform.
  ///
  /// Returns: true if SetBrightness() is supported on the current platform; false otherwise.
  ///
  /// **See also:** SetBrightness() for platform availability.
  static bool isBrightnessSupported() {
    return c.native_window_is_brightness_supported();
  }

  /// Checks if this window is an OS-managed status-bar host window.
  ///
  /// On macOS, menu-bar status items (tray icons) are backed by internal NSStatusBarWindow instances that appear in WindowManager::GetAll(). Callers batch-applying window themes or policies can check this predicate to skip status-bar hosts so menu-bar icons keep following the system appearance.
  ///
  /// Returns: true if this window backs an OS status-bar item; false otherwise.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported - Returns true for AppKit NSStatusBarWindow instances
  /// - Windows: ❌ Not applicable - Tray icons do not appear as top-level windows; always returns false
  /// - Linux: ❌ Not applicable - Status items do not appear as top-level windows; always returns false
  /// - Android: ❌ Not applicable - Always returns false
  /// - iOS: ❌ Not applicable - Always returns false
  /// - OpenHarmony: ❌ Not applicable - Always returns false
  bool get isStatusBarWindow {
    return c.native_window_is_status_bar_window(nativeHandle);
  }

  /// Sets a polygonal visible region, or restores the rectangle with nullptr.
  ///
  /// Hide the title bar before applying a shape. Points are copied when applied; editing the builder does not change the window. Reapply after resizing or a display scale change. A shape does not change the window's rectangular bounds. The caller supplies its own drag and close controls. Clear before restoring decorations. On macOS use a transparent background and no visual effect; transparent pixels participate in AppKit's normal alpha-based hit testing.
  ///
  /// - `shape`: Polygon in content-local logical pixels; at least three vertices.
  ///
  /// Returns: False if unsupported, invalid, or the native operation fails.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ⚠️ Content-layer mask; requires a transparent background and hidden title bar
  /// - Windows: ✅ Native window region clips rendering and mouse input; the window drops its frame, keeping its content in place
  /// - Linux: ⚠️ GDK visual and input regions, only on backends supporting both (X11)
  /// - Android: ❌ Unsupported, returns false
  /// - iOS: ❌ Unsupported, returns false
  /// - OpenHarmony: ⚠️ API 24+ child-window compositor mask with hidden decorations. Maximum 16 Mi physical pixels with the API 26 alpha-mask method, or 1 Mi with the API 24/25 nested-array method; each dimension is at most 16384 pixels. Main windows are rejected. UI calls report submission; worker calls wait for SDK completion. IsShaped() records the last successful library request; external SDK mask changes are not tracked. A failed request keeps that state. Clearing a window with no SDK mask may fail. Wait for the new rectangle after resizing before reapplying; a resize promise alone may precede it.
  bool setShape(WindowShape? shape) {
    return c.native_window_set_shape(nativeHandle, shape?.nativeHandle ?? 0);
  }

  /// Checks if a window shape is active. @see SetShape() for availability.
  bool get isShaped {
    return c.native_window_is_shaped(nativeHandle);
  }

  /// Checks if the current platform/backend supports SetShape().
  static bool isShapeSupported() {
    return c.native_window_is_shape_supported();
  }

  /// Sets a polygonal pointer/touch input region without clipping drawing.
  ///
  /// Hide the title bar first. Points are copied; reapply after resizing or display scale changes. Outside the region, pointer/touch events go to windows beneath. Keyboard focus is unchanged. The renderer must paint outside the polygon transparent when using this to implement a shaped window on Wayland. On Linux, SetShape() also replaces this input region; clearing either API restores default input handling. SetInputShape() never clips content drawing; when the core-managed shadow is enabled, it also updates the shadow contour. The internal shadow margin remains non-interactive even after clearing.
  ///
  /// - `shape`: Polygon in content-local logical pixels, with at least three vertices; nullptr restores the default input region.
  ///
  /// Returns: False if unsupported, invalid, or the native window is unavailable.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ❌ Unsupported, returns false; use SetShape() for a content mask
  /// - Windows: ❌ Unsupported, returns false; use SetShape() for a native region
  /// - Linux: ✅ GDK input regions, including X11 and Wayland
  /// - Android: ❌ Unsupported, returns false
  /// - iOS: ❌ Unsupported, returns false
  /// - OpenHarmony: ❌ Unsupported for ordinary applications without restricted SET_WINDOW_TOUCH_AREAS permission (system_basic, PCs/API 26+). The SDK accepts at most ten rectangles, not a general independent polygon mask.
  bool setInputShape(WindowShape? shape) {
    return c.native_window_set_input_shape(
      nativeHandle,
      shape?.nativeHandle ?? 0,
    );
  }

  /// Checks if an explicit input polygon was applied through this API or SetShape().
  ///
  /// Returns: False if no polygon is active, unsupported, or the window is unavailable.
  ///
  /// **See also:** SetInputShape() for platform availability.
  bool get isInputShaped {
    return c.native_window_is_input_shaped(nativeHandle);
  }

  /// Checks if the current platform/backend supports SetInputShape().
  static bool isInputShapeSupported() {
    return c.native_window_is_input_shape_supported();
  }

  /// Sets the background color of the window.
  ///
  /// Sets a solid color for the window background. This color will be visible if the window content does not fully cover the window area. While a visual effect is active the color is kept but not shown, see SetVisualEffect().
  ///
  /// - `value`: The background color to apply
  ///
  /// **Note:** Platform behavior may vary:
  /// - Windows: Sets the window background brush color. A color with alpha is drawn by the desktop compositor instead, behind whatever the window and its children leave transparent, which makes the window see-through (a Flutter view clears to transparent, so it needs nothing else).
  /// - macOS: Sets the window backgroundColor property. A color with alpha also makes the window non-opaque, so that it really is see-through, and is handed to a content view controller that paints a backing of its own (a Flutter view is opaque black otherwise).
  /// - Linux: Sets the window background color via GTK CSS, and hands the color to a Flutter view in the window, which paints an opaque black backing of its own otherwise. A color with alpha is see-through where the desktop composites windows (always on Wayland).
  set backgroundColor(Color value) {
    final valuePointer = value.allocNative();
    c.native_window_set_background_color(nativeHandle, valuePointer.ref);
    Color.freeNative(valuePointer);
  }

  /// Gets the current background color of the window.
  ///
  /// Returns: Color The current background color
  Color get backgroundColor {
    final raw = c.native_window_get_background_color(nativeHandle);
    return Color.fromNative(raw);
  }

  /// Sets whether the window appears on all virtual desktops/workspaces.
  ///
  /// When enabled, the window will be visible regardless of which virtual desktop or workspace the user switches to. Platform support may vary.
  ///
  /// - `value`: true to appear on all workspaces, false for current only
  set isVisibleOnAllWorkspaces(bool value) {
    c.native_window_set_visible_on_all_workspaces(nativeHandle, value);
  }

  /// Checks if the window appears on all workspaces.
  ///
  /// Returns: true if visible on all workspaces, false if only on current workspace
  bool get isVisibleOnAllWorkspaces {
    return c.native_window_is_visible_on_all_workspaces(nativeHandle);
  }

  /// Sets whether this window may join another window's full-screen space.
  ///
  /// Independent of SetVisibleOnAllWorkspaces() and this window's own full-screen state. Both setters preserve unrelated native collection-behavior flags. On macOS, conflicting flags in the same collection-behavior group are displaced while enabled and restored when disabled by any wrapper.
  ///
  /// - `isVisibleOnFullScreen`: true to allow joining, false to disable.
  ///
  /// Returns: true if applied; false if unsupported or the window is invalid.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Supported - NSWindowCollectionBehaviorFullScreenAuxiliary
  /// - Windows: ❌ Not supported - Returns false
  /// - Linux: ❌ Not supported - Returns false
  /// - Android: ❌ Not applicable - Returns false
  /// - iOS: ❌ Not applicable - Returns false
  /// - OpenHarmony: ❌ Not supported - Returns false
  bool setVisibleOnFullScreen(bool isVisibleOnFullScreen) {
    return c.native_window_set_visible_on_full_screen(
      nativeHandle,
      isVisibleOnFullScreen,
    );
  }

  /// Checks if this window may join full-screen spaces.
  ///
  /// Returns: true if enabled; false if unset, unsupported or invalid.
  ///
  /// **See also:** SetVisibleOnFullScreen() for platform availability.
  bool get isVisibleOnFullScreen {
    return c.native_window_is_visible_on_full_screen(nativeHandle);
  }

  /// Checks if joining full-screen spaces is available.
  ///
  /// Returns: true on macOS, false elsewhere.
  static bool isVisibleOnFullScreenSupported() {
    return c.native_window_is_visible_on_full_screen_supported();
  }

  /// Grabs the keyboard exclusively for this window until released or hidden.
  ///
  /// Grabs only the keyboard, leaving pointer input unchanged. The native window owns the grab; wrappers share it. Hiding or destroying the native surface releases it. UngrabKeyboard() never releases another window's grab.
  ///
  /// Returns: true if acquired or already held by this window; false if unsupported, not viewable, invalid, or another client/window holds a grab.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ❌ Not supported - Returns false
  /// - Windows: ❌ Not supported - Returns false
  /// - Linux: ⚠️ X11 only - Uses the GDK seat keyboard grab; Wayland returns false
  /// - Android: ❌ Not applicable - Returns false
  /// - iOS: ❌ Not applicable - Returns false
  /// - OpenHarmony: ❌ Not supported - Returns false
  bool grabKeyboard() {
    return c.native_window_grab_keyboard(nativeHandle);
  }

  /// Releases the keyboard grab belonging to this native window.
  ///
  /// Returns: true if released or already released on a supported platform; false if unsupported or invalid.
  ///
  /// **See also:** GrabKeyboard() for platform availability.
  bool ungrabKeyboard() {
    return c.native_window_ungrab_keyboard(nativeHandle);
  }

  /// Checks if this native window still holds its keyboard grab.
  ///
  /// Returns: true if held; false if released, hidden, destroyed or unsupported.
  ///
  /// **See also:** GrabKeyboard() for platform availability.
  bool get isKeyboardGrabbed {
    return c.native_window_is_keyboard_grabbed(nativeHandle);
  }

  /// Checks if the current display supports exclusive keyboard grabs.
  ///
  /// Returns: true on Linux X11, false on Wayland and other platforms.
  static bool isKeyboardGrabSupported() {
    return c.native_window_is_keyboard_grab_supported();
  }

  /// Sets whether the window is listed in the taskbar.
  ///
  /// A window hidden from the taskbar keeps its own appearance and behavior; only the shell's list of open windows drops it. Useful for overlays, tool palettes and windows an app shows from its tray icon. The window stays reachable through Alt+Tab on the platforms noted below.
  ///
  /// - `value`: true to list the window, false to hide it from the taskbar
  ///
  /// **Note:** Platform availability:
  /// - macOS: ⚠️ Window menu only - The Dock lists applications, not windows, so the window is only dropped from the application's Window menu
  /// - Windows: ✅ Fully supported - Adds or removes the window's taskbar button
  /// - Linux: ✅ Fully supported - Sets the window manager's skip-taskbar hint
  /// - Android: ❌ Not applicable - Always ignored
  /// - iOS: ❌ Not applicable - Always ignored
  /// - OpenHarmony: ❌ Not applicable - Always ignored
  set isVisibleInTaskbar(bool value) {
    c.native_window_set_visible_in_taskbar(nativeHandle, value);
  }

  /// Checks if the window is listed in the taskbar.
  ///
  /// Returns: true if the window has a taskbar entry, false if it is hidden from it
  ///
  /// **See also:** SetVisibleInTaskbar() for platform availability.
  bool get isVisibleInTaskbar {
    return c.native_window_is_visible_in_taskbar(nativeHandle);
  }

  /// Gets the taskbar controller for this window.
  ///
  /// Created on first call and cached: the same instance is returned for the life of this Window wrapper. Native taskbar state belongs to the native window and is shared across all wrappers referring to it.
  ///
  /// Returns: The window's taskbar controller, or nullptr if the native window is no longer valid.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ⚠️ Returns a controller whose operations are no-ops and return false; see WindowTaskbar::IsSupported() and Application::SetProgressBar().
  /// - Windows: ✅ Fully supported - ITaskbarList3 and FlashWindowEx.
  /// - Linux: ⚠️ Returns a controller whose operations are no-ops and return false; see WindowTaskbar::IsSupported() and Application::SetProgressBar().
  /// - Android: ❌ Not applicable - operations return false.
  /// - iOS: ❌ Not applicable - operations return false.
  /// - OpenHarmony: ❌ Not applicable - operations return false.
  WindowTaskbar? get taskbar {
    final handle = c.native_window_get_taskbar(nativeHandle);
    if (handle == 0) return null;
    return WindowTaskbar.fromHandle(handle);
  }

  /// Sets whether the window ignores mouse input events.
  ///
  /// When enabled, mouse events (clicks, hovers, etc.) pass through the window to whatever is behind it. Useful for overlay or heads-up display windows. Movement forwarding lets content detect hover over interactive regions and turn pass-through off. Forwarded movement is sampled on the UI event loop; it does not forward button or wheel events or activate the window. Disabling pass-through also disables forwarding. The policy belongs to the native window and is shared by wrappers, including after a wrapper is freed.
  ///
  /// - `isIgnoreMouseEvents`: true to ignore mouse events, false to receive them
  /// - `forward`: true to keep delivering mouse movement to this window's content while clicks and scrolling pass through. Ignored when disabling pass-through.
  ///
  /// Returns: true if the policy was applied; false for an invalid window, an unsupported forward request, or native failure. Failure preserves the policy.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Pass-through and movement forwarding
  /// - Windows: ✅ Pass-through and movement forwarding to child content HWNDs
  /// - Linux: ✅ Input-region pass-through; movement forwarding on X11 only. Wayland cannot report global pointer movement outside the input region. Disabling pass-through restores the latest explicit input shape.
  /// - Android, iOS: ❌ Always returns false
  /// - OpenHarmony: ✅ Native touchability; forwarding is unsupported and returns false without changing the window.
  bool setIgnoreMouseEvents(bool isIgnoreMouseEvents, bool forward) {
    return c.native_window_set_ignore_mouse_events(
      nativeHandle,
      isIgnoreMouseEvents,
      forward,
    );
  }

  /// Checks if the window ignores mouse events.
  ///
  /// Returns: true if mouse events are ignored, false if they are received
  bool get isIgnoreMouseEvents {
    return c.native_window_is_ignore_mouse_events(nativeHandle);
  }

  /// Checks whether mouse movement is currently forwarded while ignoring input.
  bool get isMouseMoveForwardingEnabled {
    return c.native_window_is_mouse_move_forwarding_enabled(nativeHandle);
  }

  /// Checks whether the active platform can forward movement during pass-through.
  ///
  /// Returns: true on macOS, Windows and X11; false on Wayland and mobile platforms.
  static bool isMouseMoveForwardingSupported() {
    return c.native_window_is_mouse_move_forwarding_supported();
  }

  /// Sets whether the window can receive keyboard focus.
  ///
  /// When disabled, the window cannot receive keyboard focus and will not respond to keyboard input. Useful for utility or informational windows.
  ///
  /// On Windows and Linux, SetNonActivating(true) also suppresses keyboard focus. Turning it off restores the last SetFocusable() policy. Focus() does nothing while focus is suppressed, and Show() shows the window without activating it.
  ///
  /// - `value`: true to allow focus, false to prevent it
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported - Overrides the window's ability to become key
  /// - Windows: ✅ Supported - Declines mouse activation without disabling clicks
  /// - Linux: ⚠️ Window-manager dependent - Sets GTK/GDK focus hints; Wayland compositors may ignore them
  /// - Android: ❌ Not applicable - Focus is managed by the system
  /// - iOS: ❌ Not applicable - Focus is managed by the system
  /// - OpenHarmony: ✅ Updates native window focusability for attached windows.
  set isFocusable(bool value) {
    c.native_window_set_focusable(nativeHandle, value);
  }

  /// Checks if the window can receive keyboard focus.
  ///
  /// Returns: true if the effective native focus policy permits focus, false otherwise. On Linux this reports the GTK/GDK hint; the window manager may ignore it.
  bool get isFocusable {
    return c.native_window_is_focusable(nativeHandle);
  }

  /// Shows the native window menu at a content-relative position.
  ///
  /// Use this from a secondary click in a custom title bar: on Windows from the button's release, as a native title bar does, and on Linux from its press (see below). Windows runs a nested native menu loop until selection or cancellation, which takes the mouse messages meanwhile: called from the press, the release goes to the menu and the content never sees it (Flutter then ignores the next secondary click). Selected items are delivered as system window commands. Linux asks the window manager to show its own menu. Its contents and actions remain the manager's choice.
  ///
  /// - `position`: Logical pixels from the top-left of the content area. The operating system may reposition the menu to fit the display.
  ///
  /// Returns: true if the menu was displayed or the window manager accepted the request, including cancellation; false if unsupported or rejected.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ❌ No equivalent - Always returns false
  /// - Windows: ✅ Native system menu with current restore/move/size/minimize/ maximize states. Requires a visible top-level window with a system menu.
  /// - Linux: ⚠️ X11 requires the _GTK_SHOW_WINDOW_MENU window-manager hint; Wayland requires an active pointer button press in this window, and the compositor may ignore the request. No GTK fallback menu is substituted.
  /// - Android: ❌ Not applicable - Always returns false
  /// - iOS: ❌ Not applicable - Always returns false
  /// - OpenHarmony: ❌ Not applicable - Always returns false
  bool showSystemMenu(Point position) {
    final positionPointer = position.allocNative();
    final result = c.native_window_show_system_menu(
      nativeHandle,
      positionPointer.ref,
    );
    Point.freeNative(positionPointer);
    return result;
  }

  /// Checks if the active platform can request a native window menu.
  ///
  /// Returns: true on Windows, supported X11 managers, or Wayland; false elsewhere. A particular window or input gesture may still be rejected.
  ///
  /// **See also:** ShowSystemMenu() for platform availability.
  static bool isSystemMenuSupported() {
    return c.native_window_is_system_menu_supported();
  }

  /// Tells the window where the app draws its own maximize button.
  ///
  /// A hidden title bar takes the system's caption buttons with it, and on Windows 11 the snap layouts that open when the pointer rests on the maximize button. Report the rectangle of the app's own button and the window answers the system's hit test there as its maximize button, so resting on it opens the snap layouts again. The button keeps receiving the pointer: moves, presses and releases over it are passed on to the content, so it still draws its hover and pressed states and handles the click (maximize or restore) itself.
  ///
  /// Update it whenever the button moves or changes size; an empty rectangle removes it. The window's resize borders still win where they overlap.
  ///
  /// - `bounds`: The button, in logical coordinates relative to the content area's top-left corner (the space ShowSystemMenu() uses).
  ///
  /// Returns: true if the platform uses it; false where unsupported, or for a rectangle that is not finite.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ❌ Not applicable - Always returns false; the zoom button has no snap layouts to bring back.
  /// - Windows: ✅ Supported - Snap layouts on Windows 11; Windows 10 shows the maximize tooltip only. Not with NATIVEAPI_ENABLE_WINUI3.
  /// - Linux: ❌ Not applicable - Always returns false
  /// - Android: ❌ Not applicable - Always returns false
  /// - iOS: ❌ Not applicable - Always returns false
  /// - OpenHarmony: ❌ Not applicable - Always returns false
  bool setMaximizeButtonBounds(Rectangle bounds) {
    final boundsPointer = bounds.allocNative();
    final result = c.native_window_set_maximize_button_bounds(
      nativeHandle,
      boundsPointer.ref,
    );
    Rectangle.freeNative(boundsPointer);
    return result;
  }

  /// The rectangle last given to SetMaximizeButtonBounds().
  ///
  /// Returns: It, or an empty rectangle when none is set or it is unsupported.
  ///
  /// **See also:** SetMaximizeButtonBounds() for platform availability.
  Rectangle get maximizeButtonBounds {
    final raw = c.native_window_get_maximize_button_bounds(nativeHandle);
    return Rectangle.fromNative(raw);
  }

  /// Whether SetMaximizeButtonBounds() can take effect here.
  ///
  /// **See also:** SetMaximizeButtonBounds() for platform availability.
  static bool isMaximizeButtonBoundsSupported() {
    return c.native_window_is_maximize_button_bounds_supported();
  }

  /// Performs the double-click action for a custom title bar.
  ///
  /// Call from your custom title bar's double-click handler. Hidden title bars leave hit testing to the application. On macOS, empty backgrounds within the original title-bar band also invoke this action automatically; controls and custom mouse handlers and host window event dispatchers are excluded. The macOS preference is read on each call, so changes take effect immediately. A successful request does not guarantee the window manager applies it.
  ///
  /// Full-screen and minimized windows reject state changes. Disabled maximize or minimize controls reject their corresponding action.
  ///
  /// Returns: true if an action was requested, or the macOS preference explicitly disables it; false if unsupported, unavailable or rejected.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Uses the user's AppleActionOnDoubleClick preference: Maximize (or unset) zooms, Minimize miniaturizes, None deliberately does nothing. Legacy Zoom is also accepted. Fill requests the OS native Fill action when available; this currently requires a runtime-checked private AppKit action. Unsupported or unknown actions return false.
  /// - Windows: ✅ Toggles maximize/restore using the native system command.
  /// - Linux: ⚠️ Requests maximize/unmaximize; the window manager may ignore it.
  /// - Android: ❌ Not applicable - Always returns false
  /// - iOS: ❌ Not applicable - Always returns false
  /// - OpenHarmony: ⚠️ Public SDK maximize in floating mode; recover in maximized or split-screen mode. A live API 22+ free-window query must confirm support; only older SDKs without that query use a 2in1 fallback. An applied disabled maximize caption policy rejects this action; missing individual caption-button support does not disable otherwise valid SDK actions. Fullscreen, minimized, unknown, destroyed and pending windows reject requests. UI callers report SDK promise submission without blocking; workers wait for its result. The SDK may reject an unsupported window asynchronously after a UI caller returns. Hosts forward their custom title-bar gesture explicitly; the native system gesture is unchanged.
  bool performTitleBarDoubleClick() {
    return c.native_window_perform_title_bar_double_click(nativeHandle);
  }

  /// Initiates a user drag operation for moving the window.
  ///
  /// Allows the user to drag the window by clicking and dragging anywhere within the window's content area, not just the title bar. This is commonly used for frameless windows or custom title bars.
  ///
  /// Call it from a mouse-down handler: the window then moves as if the user had grabbed its title bar, and the move ends when the button is released.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported - Hands the drag to the window server.
  /// - Windows: ✅ Fully supported - Hands the drag to the system frame.
  /// - Linux: ✅ Fully supported - Starts a window-manager move drag (X11 and Wayland).
  /// - Android: ❌ Not applicable - Always ignored
  /// - iOS: ❌ Not applicable - Always ignored
  /// - OpenHarmony: ⚠️ Calls public startMoving from an active ArkTS onTouch down or move handler. Supports child/floating windows and freeform main windows; full-screen phone main windows are rejected by the SDK.
  void startDragging() {
    c.native_window_start_dragging(nativeHandle);
  }

  /// Initiates a user resize operation from the given edge or corner.
  ///
  /// Call this from a mouse-down handler in a custom resize grip: the window then resizes as if the user had grabbed the native frame at the given edge, and the operation ends when the mouse button is released. Minimum and maximum sizes and any aspect ratio constraint are respected. This is intended for frameless windows or custom chrome.
  ///
  /// - `edge`: The window edge or corner that follows the mouse
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported - Tracks the mouse until the button is released.
  /// - Windows: ✅ Fully supported - Hands the drag to the system frame.
  /// - Linux: ✅ Fully supported - Starts a window-manager resize drag.
  /// - Android: ❌ Not applicable - Always ignored
  /// - iOS: ❌ Not applicable - Always ignored
  /// - OpenHarmony: ❌ Not applicable - Always ignored
  void startResizing(ResizeEdge edge) {
    c.native_window_start_resizing(nativeHandle, edge.raw);
  }

  /// Gets the window's system safe-area insets in logical points.
  ///
  /// Reports the unobscured margins needed to avoid system bars, display cutouts (notches and camera holes), and bottom navigation/gesture indicators. Subscribe to WindowSafeAreaInsetsChangedEvent to observe updates.
  ///
  /// Returns: Safe-area insets (top, right, bottom, left) in logical points, or all zeros when the window is invalid or has no safe-area insets.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ⚠️ Partial - Returns `NSScreen.safeAreaInsets` in full screen (e.g. notch top inset) on macOS 12+, otherwise all zeros.
  /// - Windows: ❌ Not applicable - Always returns `{0, 0, 0, 0}`.
  /// - Linux: ❌ Not applicable - Always returns `{0, 0, 0, 0}`.
  /// - Android: ✅ Fully supported - Queries `WindowInsets` (`systemBars | displayCutout`) converted to logical dp using display density.
  /// - iOS: ✅ Fully supported - Reads `UIWindow.safeAreaInsets` in logical points.
  /// - OpenHarmony: ✅ Fully supported - Merges `getWindowAvoidArea` (`TYPE_SYSTEM`, `TYPE_CUTOUT`, and `TYPE_NAVIGATION_INDICATOR`) converted to logical vp.
  EdgeInsets get safeAreaInsets {
    final raw = c.native_window_get_safe_area_insets(nativeHandle);
    return EdgeInsets.fromNative(raw);
  }

  /// Gets the window's on-screen software keyboard occlusion insets in logical points.
  ///
  /// Subscribe to WindowSafeAreaInsetsChangedEvent to observe keyboard show, resize, and hide transitions in real time.
  ///
  /// Returns: Keyboard occlusion insets (top, right, bottom, left) in logical points, or all zeros when the software keyboard is hidden or unsupported.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ❌ Not applicable - Always returns `{0, 0, 0, 0}`.
  /// - Windows: ❌ Not applicable - Always returns `{0, 0, 0, 0}`.
  /// - Linux: ❌ Not applicable - Always returns `{0, 0, 0, 0}`.
  /// - Android: ✅ Fully supported - Queries `WindowInsets` IME insets converted to logical dp.
  /// - iOS: ✅ Fully supported - Computes the bottom intersection of the keyboard frame from `UIKeyboardWillChangeFrameNotification` with this window.
  /// - OpenHarmony: ✅ Fully supported - Reads `getWindowAvoidArea(TYPE_KEYBOARD)` and `keyboardHeightChange` converted to logical vp.
  EdgeInsets get keyboardInsets {
    final raw = c.native_window_get_keyboard_insets(nativeHandle);
    return EdgeInsets.fromNative(raw);
  }

  /// Enables or disables immersive edge-to-edge layout behind system bars.
  ///
  /// When enabled, window content extends behind the status bar and bottom navigation/gesture bar; pair with GetSafeAreaInsets() to pad interactive controls appropriately.
  ///
  /// - `isEdgeToEdge`: true to draw edge-to-edge behind system bars, false to restore system-managed bar fitting.
  ///
  /// Returns: true if the request was applied or submitted, false if unsupported or the native window is unavailable.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ❌ Not applicable - Always returns false.
  /// - Windows: ❌ Not applicable - Always returns false.
  /// - Linux: ❌ Not applicable - Always returns false.
  /// - Android: ✅ Fully supported - Calls `Window.setDecorFitsSystemWindows` (API 30+) or legacy layout flags with transparent system bars.
  /// - iOS: ⚠️ Partial - iOS windows are edge-to-edge by default; updates root view controller extended layout and status bar appearance.
  /// - OpenHarmony: ✅ Fully supported - Calls `setWindowLayoutFullScreen(is_edge_to_edge)`.
  bool setEdgeToEdge(bool isEdgeToEdge) {
    return c.native_window_set_edge_to_edge(nativeHandle, isEdgeToEdge);
  }

  /// Checks if edge-to-edge layout is currently enabled for this window.
  ///
  /// Returns: true if edge-to-edge layout is active, false otherwise.
  ///
  /// **See also:** SetEdgeToEdge() for platform availability.
  bool get isEdgeToEdge {
    return c.native_window_is_edge_to_edge(nativeHandle);
  }

  /// Sets the preferred foreground content brightness of system bars over this window.
  ///
  /// `Brightness::Light` requests light status/navigation bar text and icons (for dark window backgrounds); `Brightness::Dark` requests dark text and icons (for light backgrounds); `Brightness::System` follows the system theme.
  ///
  /// - `brightness`: Desired system bar content brightness.
  ///
  /// Returns: true if applied or submitted, false if unsupported, invalid, or the native window is unavailable.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ❌ Not applicable - Always returns false.
  /// - Windows: ❌ Not applicable - Always returns false.
  /// - Linux: ❌ Not applicable - Always returns false.
  /// - Android: ✅ Fully supported - Uses `WindowInsetsController.setSystemBarsAppearance` (API 30+) or legacy `SYSTEM_UI_FLAG_LIGHT_STATUS_BAR` / `LIGHT_NAVIGATION_BAR`.
  /// - iOS: ⚠️ Partial - Records preferred `UIStatusBarStyle` and calls `setNeedsStatusBarAppearanceUpdate` on the root view controller.
  /// - OpenHarmony: ✅ Fully supported - Calls `setWindowSystemBarProperties` with matching `statusBarContentColor` and `navigationBarContentColor`.
  bool setSystemBarContentBrightness(Brightness brightness) {
    return c.native_window_set_system_bar_content_brightness(
      nativeHandle,
      brightness.raw,
    );
  }

  /// Gets the preferred system bar content brightness for this window.
  ///
  /// Returns: The active system bar content brightness, or `Brightness::System` when unset or unsupported.
  ///
  /// **See also:** SetSystemBarContentBrightness() for platform availability.
  Brightness get systemBarContentBrightness {
    final raw = c.native_window_get_system_bar_content_brightness(nativeHandle);
    return Brightness.fromValue(raw.value);
  }

  /// Sets whether this window prevents the display from idling to sleep while visible.
  ///
  /// Uses permission-free window-scoped keep-awake mechanisms. Hiding, closing, or destroying the window automatically releases its keep-awake hold so the system resumes normal display sleep timing with no leaked wake locks.
  ///
  /// - `isKeepScreenOn`: true to keep the display awake while this window is visible, false to release this window's hold.
  ///
  /// Returns: true if applied or submitted, false if unsupported, unavailable, or rejected by the platform.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported - Reference-counted `IOPMAssertionCreateWithName` (`kIOPMAssertionTypePreventUserIdleDisplaySleep`) across visible windows.
  /// - Windows: ✅ Fully supported - Reference-counted `SetThreadExecutionState` (`ES_CONTINUOUS | ES_DISPLAY_REQUIRED`) across visible windows.
  /// - Linux: ✅ Fully supported - Uses `gtk_application_inhibit(GTK_APPLICATION_INHIBIT_IDLE)` and releases the inhibit cookie on hide or window destruction.
  /// - Android: ✅ Fully supported - Sets or clears `WindowManager.LayoutParams.FLAG_KEEP_SCREEN_ON` (zero permissions).
  /// - iOS: ✅ Fully supported - Reference-counted `UIApplication.sharedApplication.idleTimerDisabled` across visible windows.
  /// - OpenHarmony: ✅ Fully supported - Calls `setWindowKeepScreenOn` (zero permissions).
  bool setKeepScreenOn(bool isKeepScreenOn) {
    return c.native_window_set_keep_screen_on(nativeHandle, isKeepScreenOn);
  }

  /// Checks if this window currently requests keeping the display awake.
  ///
  /// Returns: true if keep-screen-on is enabled for this window, false otherwise.
  ///
  /// **See also:** SetKeepScreenOn() for platform availability.
  bool get isKeepScreenOn {
    return c.native_window_is_keep_screen_on(nativeHandle);
  }

  /// Sets the preferred orientation policy for this window.
  ///
  /// - `orientation`: Desired orientation policy.
  ///
  /// Returns: true if applied or submitted, false if unsupported, invalid, or the native window is unavailable.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ❌ Not applicable - Always returns false.
  /// - Windows: ❌ Not applicable - Always returns false.
  /// - Linux: ❌ Not applicable - Always returns false.
  /// - Android: ✅ Fully supported - Maps to `Activity.setRequestedOrientation` (`ActivityInfo.SCREEN_ORIENTATION_*`).
  /// - iOS: ✅ Fully supported - Uses `UIWindowScene.requestGeometryUpdateWithPreferences:` (iOS 16+) and updates supported interface orientations.
  /// - OpenHarmony: ✅ Fully supported - Calls `setPreferredOrientation`.
  bool setPreferredOrientation(WindowOrientation orientation) {
    return c.native_window_set_preferred_orientation(
      nativeHandle,
      orientation.raw,
    );
  }

  /// Gets the preferred orientation policy for this window.
  ///
  /// Returns: The active orientation policy, or `WindowOrientation::Unspecified` when unset or unsupported.
  ///
  /// **See also:** SetPreferredOrientation() for platform availability.
  WindowOrientation get preferredOrientation {
    final raw = c.native_window_get_preferred_orientation(nativeHandle);
    return WindowOrientation.fromValue(raw.value);
  }

  /// Overrides window screen backlight luminance in `[0.0, 1.0]`.
  ///
  /// Values less than `0.0` restore system automatic brightness. Non-finite values (`NaN` / `Inf`) are rejected and return `false`. Values greater than `1.0` are clamped to `1.0`.
  ///
  /// - `luminance`: Desired backlight luminance in `[0.0, 1.0]`, or a negative value (such as `-1.0`) to restore system auto-brightness.
  ///
  /// Returns: true if applied or submitted, false if unsupported, non-finite, or the native window is unavailable.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ❌ Not applicable - Always returns false.
  /// - Windows: ❌ Not applicable - Always returns false.
  /// - Linux: ❌ Not applicable - Always returns false.
  /// - Android: ✅ Fully supported - Sets `WindowManager.LayoutParams.screenBrightness` (`-1.0f` restores system auto-brightness).
  /// - iOS: ✅ Fully supported - Sets `UIScreen.brightness` and restores saved system luminance when given a negative value.
  /// - OpenHarmony: ✅ Fully supported - Calls `setWindowBrightness` (`-1` restores system brightness).
  bool setScreenLuminance(double luminance) {
    return c.native_window_set_screen_luminance(nativeHandle, luminance);
  }

  /// Returns active window luminance override in `[0.0, 1.0]`, or current system luminance / `-1.0` if unavailable.
  ///
  /// Returns: Luminance in `[0.0, 1.0]`, or `-1.0` when unavailable or unsupported.
  ///
  /// **See also:** SetScreenLuminance() for platform availability.
  double get screenLuminance {
    return c.native_window_get_screen_luminance(nativeHandle);
  }

  /// Platform-specific native object behind this handle.
  ffi.Pointer<ffi.Void> get nativeObject =>
      c.native_window_get_native_object(nativeHandle);

  /// Registers [callback] for every `WindowEvent` this `Window` emits.
  ///
  /// Delivered on the registering isolate, including events from native UI threads.
  /// The callback may return a Future; borrowed handles stay valid until it completes.
  /// Events queued before removal are skipped if their callback has not started.
  ListenerId addListener(FutureOr<void> Function(WindowEvent) callback) {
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
                  : WindowEvent.fromNative(
                      event.cast<c.native_window_event_t>().ref,
                    ),
              callback,
            ),
          );
        });
    return c.native_window_add_listener_async(
      nativeHandle,
      callable.nativeFunction.cast(),
      NativeCallbacks.userData(callable),
      NativeCallbacks.release,
    );
  }

  /// Unregisters a listener. Returns false if unknown.
  bool removeListener(ListenerId listenerId) =>
      c.native_window_remove_listener(nativeHandle, listenerId);
}
