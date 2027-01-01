// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

// ignore_for_file: unused_import, unnecessary_import

import 'dart:async' hide Timer;
import 'dart:ffi' as ffi;

import 'package:cnativeapi/cnativeapi.dart' as c;
import 'package:ffi/ffi.dart' as pkg_ffi;

import 'display.dart';
import 'foundation/geometry.dart';

import 'shared_types.dart';
import 'callbacks.dart';
import 'support.dart';

/// DisplayManager is a singleton that manages all displays on the system.
///
/// This class provides functionality to:
/// - Query all connected displays
/// - Get primary display information
/// - Monitor display changes (addition/removal)
/// - Get cursor position across displays
///
/// Display is an identity object: the manager keeps one live Display instance per connected physical display and returns the same std::shared_ptr on every query, so a display's DisplayId stays stable for as long as it remains connected.
///
/// Thread Safety: This class is not thread-safe. External synchronization is required if accessed from multiple threads.
///
/// Example usage:
///
/// ```cpp
/// DisplayManager& manager = DisplayManager::GetInstance();
/// std::vector<std::shared_ptr<Display>> displays = manager.GetAll();
/// std::shared_ptr<Display> primary = manager.GetPrimary();
/// ```
///
/// **Note:** Platform availability (display event monitoring):
/// - macOS: ⚠️ Display addition/removal notifications
/// - Windows: ❌ Native display event monitoring is not implemented
/// - Linux: ❌ Native display event monitoring is not implemented
/// - Android: ✅ Addition/removal and configuration/rotation changes via DisplayManager.DisplayListener
/// - iOS: ✅ Addition/removal and mode changes via UIScreen notifications
/// - OpenHarmony: ✅ Addition/removal, configuration and work-area notifications through public SDK listeners while subscribed. Delivery requires an active main-thread dispatcher. Removing the last subscriber invalidates queued work.
class DisplayManager {
  const DisplayManager._();

  /// The shared instance backed by the native singleton.
  static const DisplayManager instance = DisplayManager._();

  /// Get all connected displays
  ///
  /// Returns: Vector of shared pointers to all connected displays. The vector may be empty if no displays are detected. Repeated calls return the same Display instances for displays that stayed connected.
  List<Display> getAll() {
    final list = c.native_display_manager_get_all();
    final items = <Display>[];
    if (list.displays != ffi.nullptr) {
      for (var i = 0; i < list.count; i++) {
        final handle = list.displays[i];
        if (handle != 0) items.add(Display.fromHandle(handle));
      }
    }
    final listPointer = pkg_ffi.calloc<c.native_display_list_t>();
    listPointer.ref = list;
    // The handles now belong to `items`; free just the array.
    c.native_display_list_release(listPointer);
    pkg_ffi.calloc.free(listPointer);
    return items;
  }

  /// Get the primary display
  ///
  /// The primary display is typically the main screen where the desktop environment displays its primary interface elements.
  ///
  /// Returns: Shared pointer to the primary display, or nullptr if no display is available.
  Display? getPrimary() {
    final handle = c.native_display_manager_get_primary();
    if (handle == 0) return null;
    return Display.fromHandle(handle);
  }

  /// Get the current cursor position in screen coordinates
  ///
  /// The coordinates are relative to the top-left corner of the primary display, with positive X extending right and positive Y extending down.
  ///
  /// Returns: Point containing the current cursor coordinates (x, y)
  ///
  /// **Note:** The position is captured at the time of the function call
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Live logical desktop coordinates
  /// - Windows: ✅ Live logical desktop coordinates
  /// - Linux: ✅ Live desktop coordinates from the active GDK pointer
  /// - Android: ❌ Returns (0, 0)
  /// - iOS: ❌ Returns (0, 0)
  /// - OpenHarmony: ⚠️ Requires a pointer and SDK query authorization (normally a focused application). Returns logical coordinates, or (0, 0) on SDK refusal, unavailable display geometry or no pointer. Secondary-display desktop origins require API 26; older releases support the primary only.
  Point getCursorPosition() {
    final raw = c.native_display_manager_get_cursor_position();
    return Point.fromNative(raw);
  }

  /// Returns the display whose bounds contain the given screen-coordinate point.
  ///
  /// Coordinates use the shared logical desktop space (origin at the primary display's top-left, positive X right, positive Y down).
  ///
  /// - `point`: Screen-coordinate point to hit-test
  ///
  /// Returns: Shared pointer to the matching Display, or nullptr if no display contains `point`
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported
  /// - Windows: ✅ Fully supported
  /// - Linux: ✅ Fully supported
  /// - Android: ⚠️ Primary display bounds only
  /// - iOS: ⚠️ Primary display bounds only
  /// - OpenHarmony: ✅ Supported across connected displays
  Display? getDisplayContaining(Point point) {
    final pointPointer = point.allocNative();
    final handle = c.native_display_manager_get_display_containing(
      pointPointer.ref,
    );
    Point.freeNative(pointPointer);
    if (handle == 0) return null;
    return Display.fromHandle(handle);
  }

  /// Returns the display currently containing the mouse cursor.
  ///
  /// Queries GetCursorPosition() and returns the containing display, falling back to GetPrimary() if the cursor falls outside all reported display bounds (or nullptr if no displays are available).
  ///
  /// Returns: Shared pointer to the active display under the cursor, or nullptr if no display is available
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported
  /// - Windows: ✅ Fully supported
  /// - Linux: ✅ Fully supported
  /// - Android: ⚠️ Falls back to primary display
  /// - iOS: ⚠️ Falls back to primary display
  /// - OpenHarmony: ✅ Uses cursor position when authorized, else falls back to primary
  Display? getDisplayAtCursor() {
    final handle = c.native_display_manager_get_display_at_cursor();
    if (handle == 0) return null;
    return Display.fromHandle(handle);
  }

  /// Registers [callback] for every `DisplayEvent` this `DisplayManager` emits.
  ///
  /// Delivered on the registering isolate, including events from native UI threads.
  /// The callback may return a Future; borrowed handles stay valid until it completes.
  /// Events queued before removal are skipped if their callback has not started.
  ListenerId addListener(FutureOr<void> Function(DisplayEvent) callback) {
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
                  : DisplayEvent.fromNative(
                      event.cast<c.native_display_event_t>().ref,
                    ),
              callback,
            ),
          );
        });
    return c.native_display_manager_add_listener_async(
      callable.nativeFunction.cast(),
      NativeCallbacks.userData(callable),
      NativeCallbacks.release,
    );
  }

  /// Unregisters a listener. Returns false if unknown.
  bool removeListener(ListenerId listenerId) =>
      c.native_display_manager_remove_listener(listenerId);
}
