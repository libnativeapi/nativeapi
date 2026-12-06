// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

// ignore_for_file: unused_import, unnecessary_import

import 'dart:async';

import 'display.dart';
import 'foundation/geometry.dart';
import 'support.dart';
import 'unsupported.dart';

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
/// - Android: ❌ Native display event monitoring is not implemented
/// - iOS: ❌ Native display event monitoring is not implemented
/// - OpenHarmony: ✅ Addition/removal, configuration and work-area notifications through public SDK listeners while subscribed. Delivery requires an active main-thread dispatcher. Removing the last subscriber invalidates queued work.
class DisplayManager {
  const DisplayManager._();

  /// The shared instance backed by the native singleton.
  static const DisplayManager instance = DisplayManager._();

  /// Get all connected displays
  ///
  /// Returns: Vector of shared pointers to all connected displays. The vector may be empty if no displays are detected. Repeated calls return the same Display instances for displays that stayed connected.
  List<Display> getAll() => unsupported();

  /// Get the primary display
  ///
  /// The primary display is typically the main screen where the desktop environment displays its primary interface elements.
  ///
  /// Returns: Shared pointer to the primary display, or nullptr if no display is available.
  Display? getPrimary() => unsupported();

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
  Point getCursorPosition() => unsupported();

  /// Registers [callback] for every `DisplayEvent` this `DisplayManager` emits.
  ListenerId addListener(FutureOr<void> Function(DisplayEvent) callback) =>
      unsupported();

  /// Unregisters a listener. Returns false if unknown.
  bool removeListener(ListenerId listenerId) => unsupported();
}
