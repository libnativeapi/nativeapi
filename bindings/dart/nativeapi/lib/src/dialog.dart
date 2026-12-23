// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

// ignore_for_file: unused_import, unnecessary_import

import 'dart:ffi' as ffi;

import 'package:cnativeapi/cnativeapi.dart' as c;
import 'package:ffi/ffi.dart' as pkg_ffi;

import 'shared_types.dart';
import 'callbacks.dart';

/// Raw C enum conversion for [DialogModality].
extension DialogModalityNativeRaw on DialogModality {
  /// The corresponding raw C enum value.
  c.native_dialog_modality_t get raw =>
      c.native_dialog_modality_t.fromValue(value);
}
