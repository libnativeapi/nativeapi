// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

// ignore_for_file: unused_import, unnecessary_import

import 'dart:ffi' as ffi;

import 'package:cnativeapi/cnativeapi.dart' as c;
import 'package:ffi/ffi.dart' as pkg_ffi;

/// Dialog modality types.
///
/// Defines how the dialog blocks user interaction.
enum DialogModality {
  /// None - Non-modal dialog.
  ///
  /// The dialog does not block user interaction. The application continues to run and users can interact with other windows while the dialog is open.
  none(0),

  /// Application - Blocks the current application.
  ///
  /// Blocks interaction with all windows in the current application, but allows interaction with other applications.
  application(1),

  /// Window - Blocks the parent window (requires parent window handle).
  ///
  /// Blocks interaction with a specific parent window. Requires a parent window handle to be provided.
  window(2);

  /// Creates a [DialogModality] with its native integer [value].
  const DialogModality(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [DialogModality] matching [value], falling back to [DialogModality.none].
  static DialogModality fromValue(int value) => switch (value) {
    0 => DialogModality.none,
    1 => DialogModality.application,
    2 => DialogModality.window,
    _ => DialogModality.none,
  };

  /// The corresponding raw C enum value.
  c.native_dialog_modality_t get raw =>
      c.native_dialog_modality_t.fromValue(value);
}
