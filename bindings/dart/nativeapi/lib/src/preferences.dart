// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

// ignore_for_file: unused_import, unnecessary_import

import 'dart:ffi' as ffi;

import 'package:cnativeapi/cnativeapi.dart' as c;
import 'package:ffi/ffi.dart' as pkg_ffi;

import 'shared_types.dart';
import 'callbacks.dart';

/// General-purpose key-value storage for application preferences.
///
/// Similar to Web Storage's localStorage, this provides persistent storage for non-sensitive application data. Data is stored in plain text.
///
/// ```cpp
/// if (nativeapi::Preferences::IsSupported()) {
///   nativeapi::Preferences prefs("settings");
///   prefs.Set("theme", "dark");
///   auto theme = prefs.GetOptional("theme");
/// }
/// ```
///
/// **Note:** Platform availability:
/// - macOS: ✅ Fully supported - NSUserDefaults suite per scope
/// - Windows: ✅ Fully supported - Registry (HKEY_CURRENT_USER)
/// - Linux: ✅ Fully supported - Configuration files (XDG Base Directory)
/// - Android: ✅ Fully supported - SharedPreferences (requires Android runtime initialization)
/// - iOS: ✅ Fully supported - NSUserDefaults (prefixed in standardUserDefaults; scopes starting with "group." use initWithSuiteName: for App Group sharing)
/// - OpenHarmony: ✅ Fully supported - NDK Preferences in the application sandbox (API 23+); writes, removals and clearing flush before returning. Instances with the same exact scope share a synchronized SDK store until the final nativeapi owner closes. SDK key/value/filename limits apply; embedded NUL keys/values are rejected.
///
/// **Warning:** Do not store sensitive data (passwords, tokens) here. Use SecureStorage for sensitive data.
class Preferences extends NativeHandle {
  /// Adopts a handle returned by the C API and releases it when this
  /// object becomes unreachable.
  Preferences.fromHandle(int nativeHandle)
    : super.fromHandle(nativeHandle, c.native_preferences_free);

  /// Wraps a handle owned elsewhere; releasing it stays the owner's job.
  Preferences.borrowed(super.nativeHandle) : super.borrowed();

  /// Create preferences storage with default scope.
  ///
  /// Uses the fixed scope "default" on every platform.
  ///
  /// Returns `null` if the native side failed.
  static Preferences? create() {
    final handle = c.native_preferences_create();
    if (handle == 0) return null;
    return Preferences.fromHandle(handle);
  }

  /// Create preferences storage with custom scope.
  ///
  /// - `scope`: Scope for isolating preferences
  ///
  /// Returns `null` if the native side failed.
  static Preferences? createWithScope(String scope) {
    final scopeNative = scope.toNativeUtf8().cast<ffi.Char>();
    final handle = c.native_preferences_create_with_scope(scopeNative);
    pkg_ffi.calloc.free(scopeNative);
    if (handle == 0) return null;
    return Preferences.fromHandle(handle);
  }

  /// Checks whether persistent preferences storage is supported on the current platform.
  ///
  /// Returns: true if preferences storage is available; false when the platform backend is unavailable (for example on WASI, or on Android before the Android runtime is initialized).
  static bool isSupported() {
    return c.native_preferences_is_supported();
  }

  /// Set a key-value pair.
  ///
  /// - `key`: The key to set
  /// - `value`: The value to store
  ///
  /// Returns: true if successful, false otherwise
  bool set(String key, String value) {
    final keyNative = key.toNativeUtf8().cast<ffi.Char>();
    final valueNative = value.toNativeUtf8().cast<ffi.Char>();
    final result = c.native_preferences_set(
      nativeHandle,
      keyNative,
      valueNative,
    );
    pkg_ffi.calloc.free(keyNative);
    pkg_ffi.calloc.free(valueNative);
    return result;
  }

  /// Get the value for a given key.
  ///
  /// - `key`: The key to retrieve
  /// - `defaultValue`: Default value if key doesn't exist
  ///
  /// Returns: The stored value or default_value if not found
  String? get(String key, String defaultValue) {
    final keyNative = key.toNativeUtf8().cast<ffi.Char>();
    final defaultValueNative = defaultValue.toNativeUtf8().cast<ffi.Char>();
    final resultPointer = c.native_preferences_get(
      nativeHandle,
      keyNative,
      defaultValueNative,
    );
    pkg_ffi.calloc.free(keyNative);
    pkg_ffi.calloc.free(defaultValueNative);
    return NativeFfi.consumeCString(resultPointer);
  }

  /// Returns the stored UTF-8 value for `key`, or std::nullopt when `key` does not exist.
  ///
  /// Unlike Get(), this distinguishes a missing key (std::nullopt) from a key stored with an empty string value ("").
  ///
  /// - `key`: The key to retrieve
  ///
  /// Returns: The stored UTF-8 value if `key` exists, or std::nullopt if absent or unreadable
  String? getOptional(String key) {
    final keyNative = key.toNativeUtf8().cast<ffi.Char>();
    final resultPointer = c.native_preferences_get_optional(
      nativeHandle,
      keyNative,
    );
    pkg_ffi.calloc.free(keyNative);
    return NativeFfi.consumeCString(resultPointer);
  }

  /// Remove a key-value pair.
  ///
  /// - `key`: The key to remove
  ///
  /// Returns: true if successful, false if key doesn't exist
  bool remove(String key) {
    final keyNative = key.toNativeUtf8().cast<ffi.Char>();
    final result = c.native_preferences_remove(nativeHandle, keyNative);
    pkg_ffi.calloc.free(keyNative);
    return result;
  }

  /// Clear all key-value pairs.
  ///
  /// Returns: true if successful, false otherwise
  bool clear() {
    return c.native_preferences_clear(nativeHandle);
  }

  /// Check if a key exists.
  ///
  /// - `key`: The key to check
  ///
  /// Returns: true if key exists, false otherwise
  bool contains(String key) {
    final keyNative = key.toNativeUtf8().cast<ffi.Char>();
    final result = c.native_preferences_contains(nativeHandle, keyNative);
    pkg_ffi.calloc.free(keyNative);
    return result;
  }

  /// Get all keys.
  ///
  /// Returns: Vector of all keys in storage
  List<String> get keys {
    final list = c.native_preferences_get_keys(nativeHandle);
    return NativeFfi.consumeStringList(list);
  }

  /// Get the number of stored items.
  ///
  /// Returns: Number of key-value pairs
  int get size {
    return c.native_preferences_get_size(nativeHandle);
  }

  /// Get all key-value pairs.
  ///
  /// Returns: Map of all key-value pairs
  Map<String, String> get all {
    final raw = c.native_preferences_get_all(nativeHandle);
    return NativeFfi.consumeStringMap(raw);
  }

  /// Get the scope.
  ///
  /// Returns: The scope used for this preferences instance
  String? get scope {
    final resultPointer = c.native_preferences_get_scope(nativeHandle);
    return NativeFfi.consumeCString(resultPointer);
  }
}
