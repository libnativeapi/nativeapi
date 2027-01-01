// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

// ignore_for_file: unused_import, unnecessary_import

import 'dart:async' hide Timer;
import 'dart:ffi' as ffi;

import 'package:cnativeapi/cnativeapi.dart' as c;
import 'package:ffi/ffi.dart' as pkg_ffi;

import 'foundation/geometry.dart';
import 'window.dart';

import 'shared_types.dart';
import 'callbacks.dart';
import 'support.dart';

/// WindowManager is a singleton that manages all windows in the application
///
/// The WindowManager provides a centralized interface for creating, managing, and monitoring windows across the entire application. It follows the singleton pattern to ensure there's only one instance managing all windows, and provides event notifications for various window state changes.
///
/// Key features:
/// - Singleton pattern ensures single point of window management
/// - Event-driven architecture for window state notifications
/// - Cross-platform window creation and management
/// - Thread-safe access to the singleton instance
/// - Automatic cleanup of resources on destruction
///
/// **Note:** OpenHarmony manages only windows attached by its ArkTS host. GetCurrent() prefers the focused attached window, falling back to the main window. Native destruction removes the window from enumeration and lookup.
///
/// **Note:** This class is thread-safe for singleton access, but individual operations may require additional synchronization depending on the platform implementation.
class WindowManager {
  const WindowManager._();

  /// The shared instance backed by the native singleton.
  static const WindowManager instance = WindowManager._();

  /// Get a window by its unique ID
  ///
  /// Retrieves a window instance from the internal registry using its ID. This method is useful for accessing windows when you have their ID from events or other sources.
  ///
  /// ```cpp
  /// WindowId window_id = some_event.GetWindowId();
  /// auto window = WindowManager::GetInstance().Get(window_id);
  /// if (window) {
  ///     window->Show();
  /// }
  /// ```
  ///
  /// - `id`: The unique identifier of the window to retrieve
  ///
  /// Returns: Shared pointer to the Window instance, or nullptr if window not found
  Window? get(WindowId id) {
    final handle = c.native_window_manager_get(id);
    if (handle == 0) return null;
    return Window.fromHandle(handle);
  }

  /// Get all managed windows
  ///
  /// Returns a vector containing all currently managed window instances. The returned vector is a snapshot of the current state and modifications to it won't affect the internal window registry.
  ///
  /// ```cpp
  /// auto all_windows = WindowManager::GetInstance().GetAll();
  /// for (auto& window : all_windows) {
  ///     window->Hide();  // Hide all windows
  /// }
  /// ```
  ///
  /// Returns: Vector of shared pointers to all Window instances
  List<Window> getAll() {
    final list = c.native_window_manager_get_all();
    final items = <Window>[];
    if (list.windows != ffi.nullptr) {
      for (var i = 0; i < list.count; i++) {
        final handle = list.windows[i];
        if (handle != 0) items.add(Window.fromHandle(handle));
      }
    }
    final listPointer = pkg_ffi.calloc<c.native_window_list_t>();
    listPointer.ref = list;
    // The handles now belong to `items`; free just the array.
    c.native_window_list_release(listPointer);
    pkg_ffi.calloc.free(listPointer);
    return items;
  }

  /// Get the currently active/focused window of this application
  ///
  /// Selects the application's active/focused window when one exists, and on desktop platforms falls back to another application window when the app is unfocused or before the first window is shown.
  ///
  /// Platform selection rules:
  /// - macOS: Returns the application's main `NSWindow`, falling back to the first window in `NSApplication.windows` when no window is main (such as when the app is unfocused). Returns nullptr if the app has no windows.
  /// - Windows: Prefers the thread's active window, then the process's foreground root window, then the last focused window tracked by this process; otherwise falls back to the first visible and then first hidden top-level application window (ignoring tool and no-activate windows). Returns nullptr if no matching top-level window exists.
  /// - Linux (GTK3/GTK4): Prefers the active top-level `GtkWindow`, falling back to the first visible and then first hidden realized top-level window. Returns nullptr if no GDK display or realized top-level window exists.
  /// - iOS: Returns the first focused (key) window in the registry, or nullptr when no window is focused.
  /// - Android: Returns the first registered window, or nullptr if none is registered.
  /// - OpenHarmony: Prefers the focused attached window, falling back to the main window, or nullptr if no window is attached.
  ///
  /// In multi-window applications, the returned window changes as focus moves and may fall back to an arbitrary window when unfocused. Obtain and pass a specific Window handle explicitly when targeting a known window.
  ///
  /// ```cpp
  /// auto current = WindowManager::GetInstance().GetCurrent();
  /// if (current) {
  ///     std::cout << "Active window: " << current->GetTitle() << std::endl;
  /// }
  /// ```
  ///
  /// Returns: Shared pointer to the selected Window instance, or nullptr if no eligible window is available
  Window? getCurrent() {
    final handle = c.native_window_manager_get_current();
    if (handle == 0) return null;
    return Window.fromHandle(handle);
  }

  /// Gets the window of this application that currently holds keyboard focus.
  ///
  /// Unlike GetCurrent(), this query never falls back to an unfocused, last-active, or primary window: it returns `nullptr` whenever no window of this application currently has keyboard focus (`Window::IsFocused() == true`). This query is strictly read-only and never activates the application or steals focus.
  ///
  /// Returns: Shared pointer to the currently focused Window, or `nullptr` if no window of this application is focused.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported - Returns the non-closed AppKit `keyWindow`, or `nullptr` when no window of this app is key.
  /// - Windows: ✅ Fully supported - Returns this process's foreground top-level window when it holds focus (for both Classic Win32 and WinUI 3 windows), or `nullptr` otherwise.
  /// - Linux: ✅ Fully supported - Returns the top-level `GtkWindow` reporting `gtk_window_is_active()`, or `nullptr` when none is active.
  /// - Android: ⚠️ Partial - Returns the registered window reporting `IsFocused() == true`, or `nullptr`.
  /// - iOS: ✅ Fully supported - Returns the key `UIWindow` (`isKeyWindow == YES`), or `nullptr` when none is key.
  /// - OpenHarmony: ✅ Supported - Returns the focused attached window, or `nullptr` (without falling back to the primary window).
  Window? getFocused() {
    final handle = c.native_window_manager_get_focused();
    if (handle == 0) return null;
    return Window.fromHandle(handle);
  }

  /// Gets the application's native key window on platforms that define one.
  ///
  /// On platforms where `Window::IsKeyWindowSupported()` is false, this method always returns `nullptr` rather than aliasing `GetFocused()` or `GetCurrent()`. This query is strictly read-only and never activates the application or steals focus.
  ///
  /// Returns: Shared pointer to the native key Window, or `nullptr` when no window is key or when key windows are unsupported on this platform.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported - Returns the non-closed AppKit `keyWindow`, or `nullptr`.
  /// - Windows: ❌ Not supported - Always returns `nullptr`.
  /// - Linux: ❌ Not supported - Always returns `nullptr`.
  /// - Android: ❌ Not supported - Always returns `nullptr`.
  /// - iOS: ✅ Fully supported - Returns the key `UIWindow` (`isKeyWindow == YES`), or `nullptr`.
  /// - OpenHarmony: ❌ Not supported - Always returns `nullptr`.
  Window? getKeyWindow() {
    final handle = c.native_window_manager_get_key_window();
    if (handle == 0) return null;
    return Window.fromHandle(handle);
  }

  /// Gets the application's native main window on platforms that define one.
  ///
  /// On macOS, returns the AppKit `mainWindow` (which remains the document window even while a floating/non-activating panel holds key focus). Distinct from `Application::GetPrimaryWindow()` and `GetFocused()`. On platforms where `Window::IsMainWindowSupported()` is false, always returns `nullptr` rather than fabricating a fallback. This query is strictly read-only and never activates the application or steals focus.
  ///
  /// Returns: Shared pointer to the native main Window, or `nullptr` when no window is main or when main windows are unsupported on this platform.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported - Returns the non-closed AppKit `mainWindow`, or `nullptr`.
  /// - Windows: ❌ Not supported - Always returns `nullptr`.
  /// - Linux: ❌ Not supported - Always returns `nullptr`.
  /// - Android: ❌ Not supported - Always returns `nullptr`.
  /// - iOS: ❌ Not supported - Always returns `nullptr`.
  /// - OpenHarmony: ❌ Not supported - Always returns `nullptr`.
  Window? getMainWindow() {
    final handle = c.native_window_manager_get_main_window();
    if (handle == 0) return null;
    return Window.fromHandle(handle);
  }

  /// Get this application's topmost window at a screen point
  ///
  /// Hit-tests the window stack from front to back and returns the first visible window that contains `point`. If the frontmost window there belongs to another application, the point is considered covered and nullptr is returned. This is the query a drag-and-drop or tear-off gesture needs to find the window under the cursor, typically with the window being dragged excluded.
  ///
  /// ```cpp
  /// auto session_window = session.GetWindowId();
  /// auto target = WindowManager::GetInstance().GetWindowAtPoint(cursor, session_window);
  /// if (target && target->GetId() == main_window_id) {
  ///     // highlight the drop zone
  /// }
  /// ```
  ///
  /// - `point`: Screen coordinates, as returned by Window::GetPosition().
  /// - `excludedWindowId`: A window to look through, such as the window being dragged; pass 0 to exclude nothing.
  ///
  /// Returns: The window, or nullptr if no window of this application is frontmost at `point`.
  ///
  /// **Note:** On Wayland other applications' windows are not visible to the process, and the stacking order of this application's own windows is approximated with the focused window first. OHOS sees only attached process windows. Workers wait for the public SDK's current visible-window stack. UI callers submit a nonblocking refresh and use the last completed stack; before the first successful result, observed show/focus order is used. SDK failure retains the last completed order (or that initial fallback). Other applications are not tested. Unattached SDK windows are not in this host's lookup registry.
  Window? getWindowAtPoint(Point point, WindowId excludedWindowId) {
    final pointPointer = point.allocNative();
    final handle = c.native_window_manager_get_window_at_point(
      pointPointer.ref,
      excludedWindowId,
    );
    Point.freeNative(pointPointer);
    if (handle == 0) return null;
    return Window.fromHandle(handle);
  }

  /// Sets or clears the hook invoked before a native window is shown.
  ///
  /// - `hook`: Callback receiving the target WindowId, or std::nullopt to clear.
  void setWillShowHook(void Function(int)? hook) {
    final hookCallable = hook == null
        ? null
        : ffi.NativeCallable<
            ffi.Void Function(ffi.UnsignedInt, ffi.Pointer<ffi.Void>)
          >.listener((int arg0, ffi.Pointer<ffi.Void> _) {
            hook(arg0);
          });
    c.native_window_manager_set_will_show_hook(
      hookCallable?.nativeFunction.cast() ?? ffi.nullptr,
      NativeCallbacks.userData(hookCallable),
      NativeCallbacks.release,
    );
  }

  /// Sets or clears the hook invoked before a native window is hidden.
  ///
  /// - `hook`: Callback receiving the target WindowId, or std::nullopt to clear.
  void setWillHideHook(void Function(int)? hook) {
    final hookCallable = hook == null
        ? null
        : ffi.NativeCallable<
            ffi.Void Function(ffi.UnsignedInt, ffi.Pointer<ffi.Void>)
          >.listener((int arg0, ffi.Pointer<ffi.Void> _) {
            hook(arg0);
          });
    c.native_window_manager_set_will_hide_hook(
      hookCallable?.nativeFunction.cast() ?? ffi.nullptr,
      NativeCallbacks.userData(hookCallable),
      NativeCallbacks.release,
    );
  }

  /// Checks whether a will-show hook is currently registered.
  ///
  /// Returns: true if a will-show hook is set, false otherwise.
  bool hasWillShowHook() {
    return c.native_window_manager_has_will_show_hook();
  }

  /// Checks whether a will-hide hook is currently registered.
  ///
  /// Returns: true if a will-hide hook is set, false otherwise.
  bool hasWillHideHook() {
    return c.native_window_manager_has_will_hide_hook();
  }

  /// Invokes the registered will-show hook for a window, if any.
  ///
  /// Called by the platform layer before the native show operation runs.
  ///
  /// - `id`: The WindowId of the window about to be shown.
  void handleWillShow(WindowId id) {
    c.native_window_manager_handle_will_show(id);
  }

  /// Invokes the registered will-hide hook for a window, if any.
  ///
  /// Called by the platform layer before the native hide operation runs.
  ///
  /// - `id`: The WindowId of the window about to be hidden.
  void handleWillHide(WindowId id) {
    c.native_window_manager_handle_will_hide(id);
  }

  /// Calls the platform's original show implementation for a window, bypassing swizzled hook paths.
  ///
  /// - `id`: The WindowId of the window to show.
  ///
  /// Returns: true if successfully invoked, false on unsupported platforms or failure.
  bool callOriginalShow(WindowId id) {
    return c.native_window_manager_call_original_show(id);
  }

  /// Calls the platform's original hide implementation for a window, bypassing swizzled hook paths.
  ///
  /// - `id`: The WindowId of the window to hide.
  ///
  /// Returns: true if successfully invoked, false on unsupported platforms or failure.
  bool callOriginalHide(WindowId id) {
    return c.native_window_manager_call_original_hide(id);
  }

  /// Registers [callback] for every `WindowEvent` this `WindowManager` emits.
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
    return c.native_window_manager_add_listener_async(
      callable.nativeFunction.cast(),
      NativeCallbacks.userData(callable),
      NativeCallbacks.release,
    );
  }

  /// Unregisters a listener. Returns false if unknown.
  bool removeListener(ListenerId listenerId) =>
      c.native_window_manager_remove_listener(listenerId);
}
