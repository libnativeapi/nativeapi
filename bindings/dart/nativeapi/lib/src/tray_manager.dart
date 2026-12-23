// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

// ignore_for_file: unused_import, unnecessary_import

import 'dart:ffi' as ffi;

import 'package:cnativeapi/cnativeapi.dart' as c;
import 'package:ffi/ffi.dart' as pkg_ffi;

import 'tray_icon.dart';

import 'shared_types.dart';
import 'callbacks.dart';

/// TrayManager is a singleton class that provides system tray functionality.
///
/// This class provides centralized access to system tray capabilities and manages existing tray icons. It ensures that there's only one instance of the tray manager throughout the application lifetime and provides thread-safe operations for accessing tray icons.
///
/// **Note:** This class is implemented as a singleton to ensure consistent access to system tray resources across the entire application.
///
/// **Note:** TrayIcon instances should be created directly using std::make_shared&lt;TrayIcon&gt;() rather than through this manager.
class TrayManager {
  const TrayManager._();

  /// The shared instance backed by the native singleton.
  static const TrayManager instance = TrayManager._();

  /// Check if the system tray is supported on the current platform.
  ///
  /// Some platforms or desktop environments may not support system tray functionality. This method allows checking for availability before attempting to create tray icons.
  ///
  /// On HarmonyOS this requires the attached UIAbilityContext and the public HMS StatusBarManager system capability. It reports service availability, while registration can still be refused by the SDK. Phone profiles return false. Get/GetAll enumerate this library's live tray identities, including hidden ones; they do not enumerate another application's system icons.
  ///
  /// Returns: true if system tray is supported, false otherwise
  bool isSupported() {
    return c.native_tray_manager_is_supported();
  }

  /// Get a tray icon by its unique ID.
  ///
  /// Retrieves a previously created tray icon using its assigned ID.
  ///
  /// - `id`: The unique identifier of the tray icon
  ///
  /// Returns: Shared pointer to the TrayIcon if found, nullptr otherwise
  ///
  /// **Thread safety:** This method is thread-safe
  TrayIcon? get(TrayIconId id) {
    final handle = c.native_tray_manager_get(id);
    if (handle == 0) return null;
    return TrayIcon.fromHandle(handle);
  }

  /// Get all managed tray icons.
  ///
  /// Returns a vector containing all currently active tray icons managed by this TrayManager instance.
  ///
  /// Returns: Vector of shared pointers to all active TrayIcon instances
  ///
  /// **Thread safety:** This method is thread-safe
  List<TrayIcon> getAll() {
    final list = c.native_tray_manager_get_all();
    final items = <TrayIcon>[];
    if (list.tray_icons != ffi.nullptr) {
      for (var i = 0; i < list.count; i++) {
        final handle = list.tray_icons[i];
        if (handle != 0) items.add(TrayIcon.fromHandle(handle));
      }
    }
    final listPointer = pkg_ffi.calloc<c.native_tray_icon_list_t>();
    listPointer.ref = list;
    // The handles now belong to `items`; free just the array.
    c.native_tray_icon_list_release(listPointer);
    pkg_ffi.calloc.free(listPointer);
    return items;
  }
}
