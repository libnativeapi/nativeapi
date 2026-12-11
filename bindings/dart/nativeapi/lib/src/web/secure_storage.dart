// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

// ignore_for_file: unused_import, unnecessary_import

import 'unsupported.dart';

/// Secure storage for sensitive data like passwords and tokens.
///
/// Similar to Web Storage's encrypted storage, this provides secure persistent storage for sensitive application data. Data is encrypted at rest.
///
/// **Note:** Platform availability:
/// - macOS: ❌ Not implemented
/// - Windows: ❌ Not implemented
/// - Linux: ❌ Not implemented
/// - Android: ❌ Not implemented
/// - iOS: ❌ Not implemented
/// - OpenHarmony: ✅ Public ASSET encrypted storage, isolated by application and scope. Available after the device's first unlock. Assets are removed on app uninstall. Values are at most 1023 bytes; an internal format byte encodes empty strings. The namespaced scope/key alias must fit the native 256-byte limit. Scope/key embedded NUL is rejected. Scope/key metadata is not encrypted; values are. Invalid inputs fail before replacing existing assets. SDK failures return false, defaults or empty collections; plaintext storage is never used.
class SecureStorage {
  /// Adopts a handle returned by the C API and releases it when this
  /// object becomes unreachable.
  SecureStorage.fromHandle(this.nativeHandle);

  /// Wraps a handle owned elsewhere; releasing it stays the owner's job.
  SecureStorage.borrowed(this.nativeHandle);

  /// The underlying handle-table entry.
  final int nativeHandle;

  /// Releases the handle now instead of at collection.
  void dispose() => unsupported();

  /// Create secure storage with default scope.
  ///
  /// Uses application name as scope identifier if available.
  ///
  /// Returns `null` if the native side failed.
  static SecureStorage? create() => unsupported();

  /// Create secure storage with custom scope.
  ///
  /// - `scope`: Scope/application identifier for keychain/credential manager
  ///
  /// Returns `null` if the native side failed.
  static SecureStorage? createWithScope(String scope) => unsupported();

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
  /// Returns: The scope identifier used for this secure storage instance
  String? get scope => unsupported();

  /// Check if secure storage is available on this platform.
  ///
  /// Returns: true if platform supports secure storage, false otherwise
  static bool isAvailable() => unsupported();
}
