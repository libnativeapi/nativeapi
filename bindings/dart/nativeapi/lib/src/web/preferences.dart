// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

// ignore_for_file: unused_import, unnecessary_import

import 'unsupported.dart';

/// General-purpose key-value storage for application preferences.
///
/// Similar to Web Storage's localStorage, this provides persistent storage for non-sensitive application data. Data is stored in plain text.
///
/// **Note:** Platform availability:
/// - macOS: ✅ NSUserDefaults
/// - Windows: ✅ Registry (HKEY_CURRENT_USER) or INI files
/// - Linux: ✅ Configuration files (XDG Base Directory)
/// - Android: ❌ Not implemented - Mutations fail and getters return defaults
/// - iOS: ❌ Not implemented - Mutations fail and getters return defaults
/// - OHOS: NDK Preferences in the application sandbox (API 23+); writes, removals and clearing flush before returning. Instances with the same exact scope share a synchronized SDK store until the final nativeapi owner closes. SDK key/value/filename limits apply; embedded NUL keys/values are rejected.
///
/// **Warning:** Do not store sensitive data (passwords, tokens) here. Use SecureStorage for sensitive data.
class Preferences {
  /// Adopts a handle returned by the C API and releases it when this
  /// object becomes unreachable.
  Preferences.fromHandle(this.nativeHandle);

  /// Wraps a handle owned elsewhere; releasing it stays the owner's job.
  Preferences.borrowed(this.nativeHandle);

  /// The underlying handle-table entry.
  final int nativeHandle;

  /// Releases the handle now instead of at collection.
  void dispose() => unsupported();

  /// Create preferences storage with default scope.
  ///
  /// Uses the fixed scope "default" on every platform.
  ///
  /// Returns `null` if the native side failed.
  static Preferences? create() => unsupported();

  /// Create preferences storage with custom scope.
  ///
  /// - `scope`: Scope for isolating preferences
  ///
  /// Returns `null` if the native side failed.
  static Preferences? createWithScope(String scope) => unsupported();

  /// Set a key-value pair.
  ///
  /// - `key`: The key to set
  /// - `value`: The value to store
  ///
  /// Returns: true if successful, false otherwise
  bool set(String key, String value) => unsupported();

  /// Get the value for a given key.
  ///
  /// - `key`: The key to retrieve
  /// - `defaultValue`: Default value if key doesn't exist
  ///
  /// Returns: The stored value or default_value if not found
  String? get(String key, String defaultValue) => unsupported();

  /// Remove a key-value pair.
  ///
  /// - `key`: The key to remove
  ///
  /// Returns: true if successful, false if key doesn't exist
  bool remove(String key) => unsupported();

  /// Clear all key-value pairs.
  ///
  /// Returns: true if successful, false otherwise
  bool clear() => unsupported();

  /// Check if a key exists.
  ///
  /// - `key`: The key to check
  ///
  /// Returns: true if key exists, false otherwise
  bool contains(String key) => unsupported();

  /// Get all keys.
  ///
  /// Returns: Vector of all keys in storage
  List<String> get keys => unsupported();

  /// Get the number of stored items.
  ///
  /// Returns: Number of key-value pairs
  int get size => unsupported();

  /// Get all key-value pairs.
  ///
  /// Returns: Map of all key-value pairs
  Map<String, String> get all => unsupported();

  /// Get the scope.
  ///
  /// Returns: The scope used for this preferences instance
  String? get scope => unsupported();
}
