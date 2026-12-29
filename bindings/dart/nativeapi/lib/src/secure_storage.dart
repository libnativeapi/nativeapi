// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

// ignore_for_file: unused_import, unnecessary_import

import 'dart:ffi' as ffi;

import 'package:cnativeapi/cnativeapi.dart' as c;
import 'package:ffi/ffi.dart' as pkg_ffi;

import 'shared_types.dart';
import 'callbacks.dart';

/// Raw C enum conversion for [SecureStorageAccessibility].
extension SecureStorageAccessibilityNativeRaw on SecureStorageAccessibility {
  /// The corresponding raw C enum value.
  c.native_secure_storage_accessibility_t get raw =>
      c.native_secure_storage_accessibility_t.fromValue(value);
}

/// Raw C enum conversion for [SecureStorageStatus].
extension SecureStorageStatusNativeRaw on SecureStorageStatus {
  /// The corresponding raw C enum value.
  c.native_secure_storage_status_t get raw =>
      c.native_secure_storage_status_t.fromValue(value);
}

/// Structured result of reading a value from SecureStorage.
class SecureReadResult {
  /// Creates a [SecureReadResult] value.
  const SecureReadResult({required this.status, required this.value});

  /// Outcome of the read operation.
  final SecureStorageStatus status;

  /// Decrypted payload when status is Ok; empty otherwise.
  final String? value;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SecureReadResult &&
          other.status == status &&
          other.value == value);

  @override
  int get hashCode => Object.hash(status, value);

  @override
  String toString() => 'SecureReadResult(status: $status, value: $value)';

  /// Reads a [SecureReadResult] from its native C form.
  factory SecureReadResult.fromNative(c.native_secure_read_result_t raw) =>
      SecureReadResult(
        status: SecureStorageStatus.fromValue(raw.statusAsInt),
        value: NativeFfi.fromCString(raw.value),
      );

  /// Allocates the C form; free it with [freeNative].
  ffi.Pointer<c.native_secure_read_result_t> allocNative() {
    final pointer = pkg_ffi.calloc<c.native_secure_read_result_t>();
    pointer.ref.statusAsInt = status.value;
    pointer.ref.value = value == null
        ? ffi.nullptr
        : value!.toNativeUtf8().cast<ffi.Char>();
    return pointer;
  }

  /// Frees a native C struct previously allocated by [allocNative].
  static void freeNative(ffi.Pointer<c.native_secure_read_result_t> pointer) {
    if (pointer.ref.value != ffi.nullptr) {
      pkg_ffi.calloc.free(pointer.ref.value);
    }
    pkg_ffi.calloc.free(pointer);
  }
}

/// Hardware-backed encrypted key-value storage for sensitive data such as tokens and keys.
///
/// Stores sensitive application data encrypted at rest using each platform's native credential or keystore subsystem, isolated by scope. Plaintext files are never written as a fallback when secure storage is unavailable or locked.
///
/// Payloads up to 64 KiB (65,536 bytes) are supported across platforms. Use Read() to distinguish missing keys (SecureStorageStatus::NotFound), empty stored values ({SecureStorageStatus::Ok, ""}), locked devices (SecureStorageStatus::DeviceLocked), and key invalidation (SecureStorageStatus::AccessDenied). Use WriteBase64() and ReadBase64() to store and retrieve arbitrary binary data containing NUL (0x00) bytes safely across the C ABI and language bindings.
///
/// ```cpp
/// if (nativeapi::SecureStorage::IsSupported()) {
///   nativeapi::SecureStorage store("com.example.auth");
///   store.SetAccessibility(nativeapi::SecureStorageAccessibility::AfterFirstUnlockThisDeviceOnly);
///   store.Set("oauth_token", "eyJhbGciOi...");
///   auto result = store.Read("oauth_token");
///   if (result.status == nativeapi::SecureStorageStatus::Ok) {
///     // Use result.value
///   }
/// }
/// ```
///
/// **Note:** Platform availability:
/// - macOS: Data Protection Keychain only (10.15+). The signed host must have a provisioned application identifier. Items are scoped to that private access group. No synchronization, lookup or migration of login keychain items.
/// - Windows: ✅ Fully supported - Win32 DPAPI (CryptProtectData/CryptUnprotectData with CRYPTPROTECT_UI_FORBIDDEN) stored per scope under %LOCALAPPDATA%.
/// - Linux: ⚠️ Runtime-dependent - Dynamically loads libsecret-1.so.0 (freedesktop Secret Service over D-Bus); IsSupported() returns false when no Secret Service daemon is available and never falls back to plaintext.
/// - Android: ✅ Fully supported - AndroidKeyStore hardware-backed 256-bit AES/GCM/NoPadding with key-bound AAD (setUnlockedDeviceRequired on API 28+ for WhenUnlocked*), persisted in private SharedPreferences or noBackupFilesDir (*ThisDeviceOnly); requires android_runtime initialization.
/// - iOS: ✅ Fully supported - Security.framework Keychain (kSecClassGenericPassword, kSecAttrService = scope, kSecAttrAccount = key, all four kSecAttrAccessible* levels).
/// - OpenHarmony: ✅ Fully supported - OH_Asset fast path for payloads &lt;= 1023 bytes (backward-compatible with 0x00/0x01 markers) and OH_Huks TEE AES-256-GCM envelope encryption (0x02 format, ciphertext in el2/base/files/.nativeapi_secstore/) for payloads up to 64 KiB.
/// - WebAssembly: ❌ Not applicable - IsSupported() returns false and Read() returns Unsupported.
class SecureStorage extends NativeHandle {
  /// Adopts a handle returned by the C API and releases it when this
  /// object becomes unreachable.
  SecureStorage.fromHandle(int nativeHandle)
    : super.fromHandle(nativeHandle, c.native_secure_storage_free);

  /// Wraps a handle owned elsewhere; releasing it stays the owner's job.
  SecureStorage.borrowed(super.nativeHandle) : super.borrowed();

  /// Creates secure storage with the default scope ("default").
  ///
  /// Returns `null` if the native side failed.
  static SecureStorage? create() {
    final handle = c.native_secure_storage_create();
    if (handle == 0) return null;
    return SecureStorage.fromHandle(handle);
  }

  /// Creates secure storage isolated to a custom scope identifier.
  ///
  /// - `scope`: Scope/service identifier isolating keys from other scopes. Must not contain embedded NUL bytes.
  ///
  /// Returns `null` if the native side failed.
  static SecureStorage? createWithScope(String scope) {
    final scopeNative = scope.toNativeUtf8().cast<ffi.Char>();
    final handle = c.native_secure_storage_create_with_scope(scopeNative);
    pkg_ffi.calloc.free(scopeNative);
    if (handle == 0) return null;
    return SecureStorage.fromHandle(handle);
  }

  /// Checks whether hardware-backed secure storage is supported and available at runtime.
  ///
  /// Returns: true if the platform secure storage backend is available; false otherwise.
  ///
  /// **Note:** Platform availability:
  /// - macOS: Checks OS support (10.15+). Access still requires a signed, provisioned host.
  /// - Windows: ✅ Fully supported - Win32 DPAPI and %LOCALAPPDATA% are available.
  /// - Linux: ⚠️ Runtime-dependent - Returns true only when libsecret-1.so.0 and a Secret Service daemon are reachable.
  /// - Android: ⚠️ Runtime-dependent - Returns true when Android runtime is initialized on API 23+.
  /// - iOS: ✅ Fully supported - Security.framework Keychain is available.
  /// - OpenHarmony: ✅ Fully supported - Probes OH_Asset availability.
  /// - WebAssembly: ❌ Not applicable - Always returns false.
  static bool isSupported() {
    return c.native_secure_storage_is_supported();
  }

  /// Checks whether secure storage is available on this platform.
  ///
  /// Legacy alias for IsSupported(), preserved for backward compatibility.
  ///
  /// Returns: true if IsSupported() is true; false otherwise.
  ///
  /// **See also:** IsSupported() for platform availability.
  static bool isAvailable() {
    return c.native_secure_storage_is_available();
  }

  /// Sets the device lock and backup accessibility policy for subsequent writes.
  ///
  /// Defaults to SecureStorageAccessibility::AfterFirstUnlock. Changing this policy affects newly written or updated entries; previously stored entries retain their existing policy until overwritten.
  ///
  /// - `value`: Desired accessibility policy for future writes.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported - Maps directly to kSecAttrAccessible* Keychain attributes.
  /// - Windows: ⚠️ Recorded only - DPAPI ties blobs to the local user profile; policy is stored in entry metadata.
  /// - Linux: ⚠️ Recorded only - Secret Service keyring lock/unlock is managed by the user's keyring daemon.
  /// - Android: ✅ Fully supported - WhenUnlocked* enables setUnlockedDeviceRequired(true) on API 28+; *ThisDeviceOnly stores ciphertext under noBackupFilesDir.
  /// - iOS: ✅ Fully supported - Maps directly to kSecAttrAccessible* Keychain attributes.
  /// - OpenHarmony: ✅ Fully supported - Maps AfterFirstUnlock* to ASSET_ACCESSIBILITY_DEVICE_FIRST_UNLOCKED and WhenUnlocked* to ASSET_ACCESSIBILITY_DEVICE_UNLOCKED.
  /// - WebAssembly: ⚠️ Recorded only - Policy is recorded; storage operations remain unsupported.
  set accessibility(SecureStorageAccessibility value) {
    c.native_secure_storage_set_accessibility(nativeHandle, value.raw);
  }

  /// Gets the current accessibility policy applied to subsequent writes.
  ///
  /// Returns: The configured SecureStorageAccessibility policy.
  ///
  /// **See also:** SetAccessibility() for platform availability.
  SecureStorageAccessibility get accessibility {
    final raw = c.native_secure_storage_get_accessibility(nativeHandle);
    return SecureStorageAccessibility.fromValue(raw.value);
  }

  /// Sets whether subsequent operations may prompt for user authentication.
  ///
  /// Defaults to true. Set to false before background access. This setting is local to this instance and does not change item accessibility. When silent access is unavailable, reads report Unsupported, mutations and Contains return false, and enumeration returns an empty collection. Get returns its default value. Use Read or ReadBase64 to distinguish failure from absence.
  ///
  /// - `value`: Whether the system may prompt the user.
  ///
  /// **Note:** Platform availability:
  /// - macOS: Uses a noninteractive authentication context when disabled (10.15+). A missing application identifier or required interaction yields AccessDenied.
  /// - Windows: DPAPI always forbids UI, regardless of this setting.
  /// - Linux: Silent access is unsupported. Disabled operations fail before D-Bus access.
  /// - Android: Silent access is unsupported. Disabled operations fail before storage access.
  /// - iOS: Uses a noninteractive authentication context when disabled (11+).
  /// - OpenHarmony: Silent access is unsupported. Disabled operations fail before storage access.
  /// - WebAssembly: Records the setting. Storage remains unsupported.
  set isInteractionAllowed(bool value) {
    c.native_secure_storage_set_interaction_allowed(nativeHandle, value);
  }

  /// Whether this instance allows user interaction. Defaults to true.
  ///
  /// **See also:** SetInteractionAllowed() for platform availability.
  bool get isInteractionAllowed {
    return c.native_secure_storage_is_interaction_allowed(nativeHandle);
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
    return NativeFfi.consumeCString(resultPointer);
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
    return NativeFfi.consumeStringList(list);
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
    return NativeFfi.consumeStringMap(raw);
  }

  /// Reads a value with structured status reporting.
  ///
  /// Distinguishes an empty stored value ({SecureStorageStatus::Ok, ""}) from a missing key ({SecureStorageStatus::NotFound, ""}), a locked device ({SecureStorageStatus::DeviceLocked, ""}), or key invalidation / tampering ({SecureStorageStatus::AccessDenied, ""}).
  ///
  /// - `key`: Key to read. Must not contain embedded NUL bytes.
  ///
  /// Returns: SecureReadResult containing status and, on Ok, the decrypted value.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported - Maps Keychain OSStatus codes to SecureStorageStatus.
  /// - Windows: ✅ Fully supported - Decrypts DPAPI blob and verifies scope/key integrity.
  /// - Linux: ⚠️ Runtime-dependent - Reads from libsecret; returns Unsupported when Secret Service is unavailable.
  /// - Android: ✅ Fully supported - Decrypts AES-256-GCM ciphertext with AndroidKeyStore and verifies key AAD.
  /// - iOS: ✅ Fully supported - Maps Keychain OSStatus codes to SecureStorageStatus.
  /// - OpenHarmony: ✅ Fully supported - Reads OH_Asset fast-path entries and OH_Huks 0x02 envelopes seamlessly.
  /// - WebAssembly: ❌ Not applicable - Always returns SecureStorageStatus::Unsupported.
  SecureReadResult read(String key) {
    final keyNative = key.toNativeUtf8().cast<ffi.Char>();
    final raw = c.native_secure_storage_read(nativeHandle, keyNative);
    pkg_ffi.calloc.free(keyNative);
    final result = SecureReadResult.fromNative(raw);
    final rawPointer = pkg_ffi.calloc<c.native_secure_read_result_t>();
    rawPointer.ref = raw;
    c.native_secure_read_result_free(rawPointer);
    pkg_ffi.calloc.free(rawPointer);
    return result;
  }

  /// Decodes a Base64-encoded binary payload and stores the raw encrypted bytes.
  ///
  /// Allows arbitrary binary data (including embedded 0x00 bytes) up to 64 KiB decoded size to be stored safely across the C ABI and language bindings. Malformed Base64 input is rejected without modifying any existing value.
  ///
  /// - `key`: Key under which to store the binary payload. Must not contain embedded NUL bytes.
  /// - `base64Data`: Standard RFC 4648 Base64-encoded bytes (empty string encodes 0 bytes).
  ///
  /// Returns: true if decoded and stored successfully; false if the key, Base64 input, or size is invalid, or storage failed.
  ///
  /// **See also:** Read() for platform availability.
  bool writeBase64(String key, String base64Data) {
    final keyNative = key.toNativeUtf8().cast<ffi.Char>();
    final base64DataNative = base64Data.toNativeUtf8().cast<ffi.Char>();
    final result = c.native_secure_storage_write_base64(
      nativeHandle,
      keyNative,
      base64DataNative,
    );
    pkg_ffi.calloc.free(keyNative);
    pkg_ffi.calloc.free(base64DataNative);
    return result;
  }

  /// Reads raw encrypted bytes for a key and returns them Base64-encoded.
  ///
  /// Preserves arbitrary binary payloads (including embedded 0x00 bytes) without NUL truncation across the C ABI and language bindings.
  ///
  /// - `key`: Key to read. Must not contain embedded NUL bytes.
  ///
  /// Returns: SecureReadResult with status and, on Ok, standard Base64-encoded bytes.
  ///
  /// **See also:** Read() for platform availability.
  SecureReadResult readBase64(String key) {
    final keyNative = key.toNativeUtf8().cast<ffi.Char>();
    final raw = c.native_secure_storage_read_base64(nativeHandle, keyNative);
    pkg_ffi.calloc.free(keyNative);
    final result = SecureReadResult.fromNative(raw);
    final rawPointer = pkg_ffi.calloc<c.native_secure_read_result_t>();
    rawPointer.ref = raw;
    c.native_secure_read_result_free(rawPointer);
    pkg_ffi.calloc.free(rawPointer);
    return result;
  }

  /// Returns all stored keys in this scope that begin with the given prefix.
  ///
  /// Keys are returned in sorted lexicographical order. An empty prefix returns all keys in the scope.
  ///
  /// - `prefix`: Key prefix to match. Must not contain embedded NUL bytes.
  ///
  /// Returns: Sorted list of matching keys, or an empty vector if none match or storage is unavailable.
  ///
  /// **See also:** Read() for platform availability.
  List<String> getKeysWithPrefix(String prefix) {
    final prefixNative = prefix.toNativeUtf8().cast<ffi.Char>();
    final list = c.native_secure_storage_get_keys_with_prefix(
      nativeHandle,
      prefixNative,
    );
    pkg_ffi.calloc.free(prefixNative);
    return NativeFfi.consumeStringList(list);
  }

  /// Gets the scope identifier used for this secure storage instance.
  ///
  /// Returns: The scope identifier string.
  String? get scope {
    final resultPointer = c.native_secure_storage_get_scope(nativeHandle);
    return NativeFfi.consumeCString(resultPointer);
  }
}
