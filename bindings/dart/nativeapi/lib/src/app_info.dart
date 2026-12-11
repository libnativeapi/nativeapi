// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

// ignore_for_file: unused_import, unnecessary_import

import 'dart:ffi' as ffi;

import 'package:cnativeapi/cnativeapi.dart' as c;
import 'package:ffi/ffi.dart' as pkg_ffi;

/// Read-only metadata about the running application.
///
/// AppInfo exposes what the platform packaging system records about the current process. Values are constant for the lifetime of the process; a getter whose value the platform cannot provide returns an empty string.
///
/// Platform sources:
/// - macOS / iOS: the main bundle's Info.plist
/// - Windows: the executable's version resource; the MSIX package identity when the app is packaged
/// - Linux: the executable path (there is no standard metadata source)
/// - Android: not available from this native layer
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
  /// - macOS / iOS: CFBundleDisplayName, falling back to CFBundleName, then the process name
  /// - Windows: version resource ProductName, falling back to FileDescription, then the executable file name
  /// - Linux: the executable file name
  ///
  /// Returns: The application name, or "" if unavailable.
  String? getName() {
    final resultPointer = c.native_app_info_get_name();
    if (resultPointer == ffi.nullptr) return null;
    final result = resultPointer.cast<pkg_ffi.Utf8>().toDartString();
    c.free_c_str(resultPointer);
    return result;
  }

  /// Get the stable application identifier.
  ///
  /// The reverse-DNS style identifier the platform knows the app by (what package_info_plus calls the package name):
  /// - macOS / iOS: the bundle identifier, e.g. "com.example.myapp"
  /// - Windows: the MSIX package family name; "" for unpackaged apps
  /// - Linux: "" (no standard identifier source)
  /// - OpenHarmony: the installed bundle name
  ///
  /// Returns: The identifier, or "" if unavailable.
  String? getIdentifier() {
    final resultPointer = c.native_app_info_get_identifier();
    if (resultPointer == ffi.nullptr) return null;
    final result = resultPointer.cast<pkg_ffi.Utf8>().toDartString();
    c.free_c_str(resultPointer);
    return result;
  }

  /// Get the user-visible version string, e.g. "1.2.3".
  ///
  /// - macOS / iOS: CFBundleShortVersionString
  /// - Windows: version resource ProductVersion
  /// - OpenHarmony: bundle versionName
  ///
  /// Returns: The version, or "" if unavailable.
  String? getVersion() {
    final resultPointer = c.native_app_info_get_version();
    if (resultPointer == ffi.nullptr) return null;
    final result = resultPointer.cast<pkg_ffi.Utf8>().toDartString();
    c.free_c_str(resultPointer);
    return result;
  }

  /// Get the build number string, e.g. "42".
  ///
  /// - macOS / iOS: CFBundleVersion
  /// - Windows: the fourth component of the fixed file version
  /// - OpenHarmony: bundle versionCode as decimal text
  ///
  /// Returns: The build number, or "" if unavailable.
  String? getBuildNumber() {
    final resultPointer = c.native_app_info_get_build_number();
    if (resultPointer == ffi.nullptr) return null;
    final result = resultPointer.cast<pkg_ffi.Utf8>().toDartString();
    c.free_c_str(resultPointer);
    return result;
  }
}
