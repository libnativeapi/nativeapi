// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

// ignore_for_file: unused_import, unnecessary_import

import 'dart:ffi' as ffi;

import 'package:cnativeapi/cnativeapi.dart' as c;
import 'package:ffi/ffi.dart' as pkg_ffi;

import 'shared_types.dart';
import 'callbacks.dart';

/// Read-only metadata about the running application.
///
/// AppInfo exposes what the platform packaging system records about the current process. Values are constant for the lifetime of the process; a getter whose value the platform cannot provide returns an empty string.
///
/// Platform sources:
/// - macOS / iOS: the main bundle's Info.plist
/// - Windows: the executable's version resource; the MSIX package identity when the app is packaged
/// - Linux: the executable path (there is no standard metadata source)
/// - Android: package name inferred from the process name
/// - OpenHarmony: current bundle through the initialized ArkTS UI environment; the localized name uses the attached UIAbilityContext resource manager. Calls from workers marshal to that UI environment.
///
/// Typical usage:
///
/// ```cpp
/// auto& info = nativeapi::AppInfo::GetInstance();
/// std::string version = info.GetVersion();  // e.g. "1.2.3"
/// ```
class AppInfo {
  const AppInfo._();

  /// The shared instance backed by the native singleton.
  static const AppInfo instance = AppInfo._();

  /// Get the user-visible application name.
  ///
  /// Returns: The application name, or "" if unavailable.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ CFBundleDisplayName, then CFBundleName, then the process name
  /// - Windows: ✅ ProductName, then FileDescription, then the executable name
  /// - Linux: ✅ GLib application name, falling back to the executable name
  /// - Android: ❌ Returns an empty string
  /// - iOS: ✅ CFBundleDisplayName, then CFBundleName, then the process name
  /// - OpenHarmony: ⚠️ Application label from the attached UIAbilityContext
  String? getName() {
    final resultPointer = c.native_app_info_get_name();
    return NativeFfi.consumeCString(resultPointer);
  }

  /// Get the stable application identifier.
  ///
  /// Returns: The identifier, or "" if unavailable.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Bundle identifier
  /// - Windows: ⚠️ MSIX package family name, empty for unpackaged apps
  /// - Linux: ❌ Returns an empty string
  /// - Android: ⚠️ Process name up to the first colon, usually the package name
  /// - iOS: ✅ Bundle identifier
  /// - OpenHarmony: ⚠️ Bundle name from the initialized ArkTS environment
  String? getIdentifier() {
    final resultPointer = c.native_app_info_get_identifier();
    return NativeFfi.consumeCString(resultPointer);
  }

  /// Get the user-visible version string, e.g. "1.2.3".
  ///
  /// Returns: The version, or "" if unavailable.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ CFBundleShortVersionString
  /// - Windows: ✅ ProductVersion string, then FileVersion string, then the first three components of the fixed product version
  /// - Linux: ❌ Returns an empty string
  /// - Android: ❌ Returns an empty string
  /// - iOS: ✅ CFBundleShortVersionString
  /// - OpenHarmony: ⚠️ Bundle versionName from the initialized ArkTS environment
  String? getVersion() {
    final resultPointer = c.native_app_info_get_version();
    return NativeFfi.consumeCString(resultPointer);
  }

  /// Get the build number string, e.g. "42".
  ///
  /// Returns: The build number, or "" if unavailable.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ CFBundleVersion
  /// - Windows: ✅ Fourth component of the fixed file version
  /// - Linux: ❌ Returns an empty string
  /// - Android: ❌ Returns an empty string
  /// - iOS: ✅ CFBundleVersion
  /// - OpenHarmony: ⚠️ Bundle versionCode as decimal text from the initialized ArkTS environment
  String? getBuildNumber() {
    final resultPointer = c.native_app_info_get_build_number();
    return NativeFfi.consumeCString(resultPointer);
  }
}
