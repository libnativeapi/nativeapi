// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

// ignore_for_file: unused_import, unnecessary_import

import 'dart:ffi' as ffi;

import 'package:cnativeapi/cnativeapi.dart' as c;
import 'package:ffi/ffi.dart' as pkg_ffi;

/// A singleton class that manages system accessibility features
///
/// The AccessibilityManager provides a centralized interface for managing accessibility functionality across the system. It follows the singleton pattern to ensure only one instance exists throughout the application lifecycle, providing consistent state management for accessibility features.
///
/// Key responsibilities:
/// - Enable/disable system accessibility features
/// - Query accessibility state
/// - Provide thread-safe access to accessibility functionality
///
/// Usage example:
///
/// ```cpp
/// AccessibilityManager& manager = AccessibilityManager::GetInstance();
/// manager.Enable();
/// bool enabled = manager.IsEnabled();
/// ```
///
/// **Note:** Platform availability:
/// - macOS: ✅ Requests and queries this process's Accessibility trust.
/// - Windows: ⚠️ Enable is a no-op; IsEnabled currently reports true.
/// - Linux: ⚠️ Initializes GTK; queries AT-SPI/environment/Orca heuristics.
/// - Android: ❌ Legacy local flag only; does not enable a system service.
/// - iOS: ❌ Legacy local flag only; does not enable a system service.
/// - OpenHarmony: ⚠️ Queries enabled system accessibility extensions; Enable is unavailable to normal applications and is a no-op.
class AccessibilityManager {
  const AccessibilityManager._();

  /// The shared instance backed by the native singleton.
  static const AccessibilityManager instance = AccessibilityManager._();

  /// Enables system accessibility features
  ///
  /// Activates accessibility functionality across the system. This method should be called to make accessibility features available to users. The operation is idempotent - calling it multiple times has the same effect as calling it once.
  ///
  /// **Note:** This operation may require system permissions depending on the platform implementation.
  ///
  /// **Note:** On OpenHarmony this is a no-op: enabling an accessibility extension requires a system-only API and WRITE_ACCESSIBILITY_CONFIG. Calling this method does not change the state reported by IsEnabled().
  void enable() {
    c.native_accessibility_manager_enable();
  }

  /// Checks if accessibility features are currently enabled
  ///
  /// This method provides a quick way to query the current state of accessibility features without modifying the system state.
  ///
  /// Returns: true if accessibility is enabled, false otherwise
  ///
  /// **Note:** On OpenHarmony this queries whether any accessibility extension is enabled in the system, through isOpenAccessibilitySync. It requires the initialized ArkTS UI environment; worker calls marshal to that environment. Before initialization or if the SDK query fails, it returns false. This is distinct from screen-reader, touch-guide or application trust status.
  bool isEnabled() {
    return c.native_accessibility_manager_is_enabled();
  }
}
