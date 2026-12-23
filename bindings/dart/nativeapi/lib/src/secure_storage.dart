// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

// ignore_for_file: unused_import, unnecessary_import

import 'dart:ffi' as ffi;

import 'package:cnativeapi/cnativeapi.dart' as c;
import 'package:ffi/ffi.dart' as pkg_ffi;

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
class SecureStorage implements ffi.Finalizable {
  /// Adopts a handle returned by the C API and releases it when this
  /// object becomes unreachable.
  SecureStorage.fromHandle(this.nativeHandle) : _owned = true {
    if (ffi.sizeOf<ffi.IntPtr>() >= 8) {
      _finalizer.attach(
        this,
        ffi.Pointer<ffi.Void>.fromAddress(nativeHandle),
        detach: this,
      );
    } else {
      final box = c.native_handle_box(nativeHandle);
      if (box != ffi.nullptr) {
        _finalizerBox = box;
        _boxedFinalizer.attach(this, box, detach: this);
      }
    }
  }

  /// Wraps a handle owned elsewhere; releasing it stays the owner's job.
  SecureStorage.borrowed(this.nativeHandle) : _owned = false;

  /// The underlying handle-table entry.
  final int nativeHandle;
  final bool _owned;
  bool _disposed = false;
  ffi.Pointer<ffi.Void>? _finalizerBox;

  static final _finalizer = ffi.NativeFinalizer(
    ffi.Native.addressOf<
      ffi.NativeFunction<ffi.Void Function(ffi.Pointer<ffi.Void>)>
    >(c.native_handle_finalize),
  );

  static final _boxedFinalizer = ffi.NativeFinalizer(
    ffi.Native.addressOf<
      ffi.NativeFunction<ffi.Void Function(ffi.Pointer<ffi.Void>)>
    >(c.native_handle_finalize_box),
  );

  /// Releases the handle now instead of at collection.
  void dispose() {
    if (!_owned || _disposed) return;
    _disposed = true;
    if (ffi.sizeOf<ffi.IntPtr>() >= 8) {
      _finalizer.detach(this);
    } else {
      _boxedFinalizer.detach(this);
      final box = _finalizerBox;
      _finalizerBox = null;
      if (box != null && box != ffi.nullptr) {
        c.native_handle_box_free(box);
      }
    }
    c.native_secure_storage_free(nativeHandle);
  }

  /// Create secure storage with default scope.
  ///
  /// Uses application name as scope identifier if available.
  ///
  /// Returns `null` if the native side failed.
  static SecureStorage? create() {
    final handle = c.native_secure_storage_create();
    if (handle == 0) return null;
    return SecureStorage.fromHandle(handle);
  }

  /// Create secure storage with custom scope.
  ///
  /// - `scope`: Scope/application identifier for keychain/credential manager
  ///
  /// Returns `null` if the native side failed.
  static SecureStorage? createWithScope(String scope) {
    final scopeNative = scope.toNativeUtf8().cast<ffi.Char>();
    final handle = c.native_secure_storage_create_with_scope(scopeNative);
    pkg_ffi.calloc.free(scopeNative);
    if (handle == 0) return null;
    return SecureStorage.fromHandle(handle);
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
    final result = c.native_secure_storage_set(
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
    final resultPointer = c.native_secure_storage_get(
      nativeHandle,
      keyNative,
      defaultValueNative,
    );
    pkg_ffi.calloc.free(keyNative);
    pkg_ffi.calloc.free(defaultValueNative);
    if (resultPointer == ffi.nullptr) return null;
    final result = resultPointer.cast<pkg_ffi.Utf8>().toDartString();
    c.free_c_str(resultPointer);
    return result;
  }

  /// Remove a key-value pair.
  ///
  /// - `key`: The key to remove
  ///
  /// Returns: true if successful, false if key doesn't exist
  bool remove(String key) {
    final keyNative = key.toNativeUtf8().cast<ffi.Char>();
    final result = c.native_secure_storage_remove(nativeHandle, keyNative);
    pkg_ffi.calloc.free(keyNative);
    return result;
  }

  /// Clear all key-value pairs.
  ///
  /// Returns: true if successful, false otherwise
  bool clear() {
    return c.native_secure_storage_clear(nativeHandle);
  }

  /// Check if a key exists.
  ///
  /// - `key`: The key to check
  ///
  /// Returns: true if key exists, false otherwise
  bool contains(String key) {
    final keyNative = key.toNativeUtf8().cast<ffi.Char>();
    final result = c.native_secure_storage_contains(nativeHandle, keyNative);
    pkg_ffi.calloc.free(keyNative);
    return result;
  }

  /// Get all keys.
  ///
  /// Returns: Vector of all keys in storage
  List<String> get keys {
    final list = c.native_secure_storage_get_keys(nativeHandle);
    final items = <String>[];
    if (list.items != ffi.nullptr) {
      for (var i = 0; i < list.count; i++) {
        final item = list.items[i];
        items.add(
          item == ffi.nullptr ? '' : item.cast<pkg_ffi.Utf8>().toDartString(),
        );
      }
    }
    final listPointer = pkg_ffi.calloc<c.native_string_list_t>();
    listPointer.ref = list;
    c.native_string_list_free(listPointer);
    pkg_ffi.calloc.free(listPointer);
    return items;
  }

  /// Get the number of stored items.
  ///
  /// Returns: Number of key-value pairs
  int get size {
    return c.native_secure_storage_get_size(nativeHandle);
  }

  /// Get all key-value pairs.
  ///
  /// Returns: Map of all key-value pairs
  Map<String, String> get all {
    final raw = c.native_secure_storage_get_all(nativeHandle);
    final entries = <String, String>{};
    for (var i = 0; i < raw.count; i++) {
      final key = raw.keys[i];
      if (key == ffi.nullptr) continue;
      final value = raw.values[i];
      entries[key.cast<pkg_ffi.Utf8>().toDartString()] = value == ffi.nullptr
          ? ''
          : value.cast<pkg_ffi.Utf8>().toDartString();
    }
    final rawPointer = pkg_ffi.calloc<c.native_string_map_t>();
    rawPointer.ref = raw;
    c.native_string_map_free(rawPointer);
    pkg_ffi.calloc.free(rawPointer);
    return entries;
  }

  /// Get the scope.
  ///
  /// Returns: The scope identifier used for this secure storage instance
  String? get scope {
    final resultPointer = c.native_secure_storage_get_scope(nativeHandle);
    if (resultPointer == ffi.nullptr) return null;
    final result = resultPointer.cast<pkg_ffi.Utf8>().toDartString();
    c.free_c_str(resultPointer);
    return result;
  }

  /// Check if secure storage is available on this platform.
  ///
  /// Returns: true if platform supports secure storage, false otherwise
  static bool isAvailable() {
    return c.native_secure_storage_is_available();
  }
}
