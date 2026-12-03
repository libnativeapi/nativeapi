// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

// ignore_for_file: unused_import, unnecessary_import

import 'dart:ffi' as ffi;

import 'package:cnativeapi/cnativeapi.dart' as c;
import 'package:ffi/ffi.dart' as pkg_ffi;

class FileManager {
  const FileManager._();

  /// The shared instance backed by the native singleton.
  static const FileManager instance = FileManager._();

  bool isSupported() {
    return c.native_file_manager_is_supported();
  }

  bool reveal(String path) {
    final pathNative = path.toNativeUtf8().cast<ffi.Char>();
    final result = c.native_file_manager_reveal(pathNative);
    pkg_ffi.calloc.free(pathNative);
    return result;
  }

  bool openPath(String path) {
    final pathNative = path.toNativeUtf8().cast<ffi.Char>();
    final result = c.native_file_manager_open_path(pathNative);
    pkg_ffi.calloc.free(pathNative);
    return result;
  }
}
