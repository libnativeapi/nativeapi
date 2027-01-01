// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

// ignore_for_file: unused_import, unnecessary_import

import 'dart:ffi' as ffi;

import 'package:cnativeapi/cnativeapi.dart' as c;
import 'package:ffi/ffi.dart' as pkg_ffi;

import 'shared_types.dart';
import 'callbacks.dart';

/// Cross-process advisory lock on a file.
///
/// A FileLock opens (creating it when missing) the file at the given path and holds an exclusive OS lock on it until Unlock() or destruction. Only one process can hold the lock at a time; a second FileLock in the same process is refused like any other process. The OS releases the lock when the holder exits, so a crashed process never leaves the file locked.
///
/// Use it to serialize access to shared files between helper processes, or as a single-instance marker: the lock file content is not used, only its lock.
///
/// Typical usage:
///
/// ```cpp
/// using namespace nativeapi;
/// FileLock lock(storage_path + "/helper.lock");
/// if (!lock.TryLock()) {
///   // Another instance owns the file.
/// }
/// ```
///
/// **Note:** Not thread-safe: each FileLock object must be used from one thread.
///
/// **Note:** Platform availability:
/// - macOS: ✅ Fully supported - open(2) + flock(2).
/// - Windows: ✅ Fully supported - CreateFileW + LockFileEx on a one-byte range.
/// - Linux: ✅ Fully supported - open(2) + flock(2).
/// - Android: ✅ Fully supported - open(2) + flock(2).
/// - iOS: ✅ Fully supported - open(2) + flock(2).
/// - OpenHarmony: ✅ Fully supported - open(2) + flock(2).
/// - WASI: ❌ Not supported - no file locks in WASI libc; IsSupported() is false.
class FileLock extends NativeHandle {
  /// Adopts a handle returned by the C API and releases it when this
  /// object becomes unreachable.
  FileLock.fromHandle(int nativeHandle)
    : super.fromHandle(nativeHandle, c.native_file_lock_free);

  /// Wraps a handle owned elsewhere; releasing it stays the owner's job.
  FileLock.borrowed(super.nativeHandle) : super.borrowed();

  /// Creates a lock object for `path`; the file is opened on first lock.
  ///
  /// - `path`: Absolute or working-directory-relative path of the lock file.
  ///
  /// Returns `null` if the native side failed.
  static FileLock? create(String path) {
    final pathNative = path.toNativeUtf8().cast<ffi.Char>();
    final handle = c.native_file_lock_create(pathNative);
    pkg_ffi.calloc.free(pathNative);
    if (handle == 0) return null;
    return FileLock.fromHandle(handle);
  }

  /// Whether the platform supports file locks.
  static bool isSupported() {
    return c.native_file_lock_is_supported();
  }

  /// Identifier of this lock object.
  FileLockId get id {
    return c.native_file_lock_get_id(nativeHandle);
  }

  /// The path this object locks.
  String? get path {
    final resultPointer = c.native_file_lock_get_path(nativeHandle);
    return NativeFfi.consumeCString(resultPointer);
  }

  /// Acquires the lock, blocking until it is available.
  ///
  /// Returns: true if this object now holds the lock (also when it already did); false if the file could not be opened or locking failed.
  bool lock() {
    return c.native_file_lock_lock(nativeHandle);
  }

  /// Acquires the lock without blocking.
  ///
  /// Returns: true if this object now holds the lock; false if another holder has it or the file could not be opened.
  bool tryLock() {
    return c.native_file_lock_try_lock(nativeHandle);
  }

  /// Releases the lock.
  ///
  /// Returns: true if the lock was held and is now released; false if it was not held or the platform reported an error.
  bool unlock() {
    return c.native_file_lock_unlock(nativeHandle);
  }

  /// Whether this object currently holds the lock.
  bool get isLocked {
    return c.native_file_lock_is_locked(nativeHandle);
  }
}
