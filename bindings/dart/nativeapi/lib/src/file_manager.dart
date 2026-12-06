// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

// ignore_for_file: unused_import, unnecessary_import

import 'dart:ffi' as ffi;

import 'package:cnativeapi/cnativeapi.dart' as c;
import 'package:ffi/ffi.dart' as pkg_ffi;

/// Interacts with the operating system's file manager and default path handlers.
///
/// **Note:** Platform availability:
/// - macOS: ✅ NSWorkspace Finder reveal and file/folder launch.
/// - Windows: ✅ Shell32 Explorer selection and ShellExecuteW launch.
/// - Linux: ✅ freedesktop FileManager1 D-Bus reveal and GIO URI launch.
/// - Android: ❌ Not implemented in this native layer.
/// - iOS: ❌ Not implemented in this native layer.
/// - OpenHarmony: ❌ Not implemented in this native layer.
/// - WebAssembly: ❌ Not implemented in this native layer.
class FileManager {
  const FileManager._();

  /// The shared instance backed by the native singleton.
  static const FileManager instance = FileManager._();

  /// Returns true if file manager operations are supported on this platform.
  bool isSupported() {
    return c.native_file_manager_is_supported();
  }

  /// Reveals a file or directory in the platform file manager (Finder, Explorer, or the desktop file manager), selecting the item when supported.
  bool reveal(String path) {
    final pathNative = path.toNativeUtf8().cast<ffi.Char>();
    final result = c.native_file_manager_reveal(pathNative);
    pkg_ffi.calloc.free(pathNative);
    return result;
  }

  /// Opens a local file or directory with the system's default application.
  bool openPath(String path) {
    final pathNative = path.toNativeUtf8().cast<ffi.Char>();
    final result = c.native_file_manager_open_path(pathNative);
    pkg_ffi.calloc.free(pathNative);
    return result;
  }
}
