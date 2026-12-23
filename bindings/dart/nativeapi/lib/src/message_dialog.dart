// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

// ignore_for_file: unused_import, unnecessary_import

import 'dart:ffi' as ffi;

import 'package:cnativeapi/cnativeapi.dart' as c;
import 'package:ffi/ffi.dart' as pkg_ffi;

import 'dialog.dart';
import 'window.dart';

/// Result of the most recently dismissed extended dialog. None while open.
enum MessageDialogResult {
  none(0),
  primary(1),
  secondary(2),
  close(3);

  /// Creates a [MessageDialogResult] with its native integer [value].
  const MessageDialogResult(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [MessageDialogResult] matching [value], falling back to [MessageDialogResult.none].
  static MessageDialogResult fromValue(int value) => switch (value) {
    0 => MessageDialogResult.none,
    1 => MessageDialogResult.primary,
    2 => MessageDialogResult.secondary,
    3 => MessageDialogResult.close,
    _ => MessageDialogResult.none,
  };

  /// The corresponding raw C enum value.
  c.native_message_dialog_result_t get raw =>
      c.native_message_dialog_result_t.fromValue(value);
}

/// Dialog for displaying messages and simple prompts.
///
/// MessageDialog is used to display information, warnings, errors, or questions to the user. It can be shown modally or non-modally.
///
/// This class inherits from Dialog and provides message-specific functionality such as message text.
///
/// **Example**
///
/// ```cpp
/// // Simple message dialog
/// auto dialog = std::make_shared<MessageDialog>(
///     "Update Available",
///     "A new version is available. Would you like to update?");
/// dialog->SetModality(DialogModality::Application);
/// dialog->Open();
/// ```
///
/// **Note:** This class uses the PIMPL idiom to hide platform-specific implementation details.
class MessageDialog implements ffi.Finalizable {
  /// Adopts a handle returned by the C API and releases it when this
  /// object becomes unreachable.
  MessageDialog.fromHandle(this.nativeHandle) : _owned = true {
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
  MessageDialog.borrowed(this.nativeHandle) : _owned = false;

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
    c.native_message_dialog_free(nativeHandle);
  }

  /// Create a message dialog with title and message.
  ///
  /// **Example**
  ///
  /// ```cpp
  /// auto dialog = std::make_shared<MessageDialog>(
  ///     "Update Available",
  ///     "A new version is available. Would you like to update?");
  /// dialog->SetModality(DialogModality::Application);
  /// dialog->Open();
  /// ```
  ///
  /// - `title`: Dialog title
  /// - `message`: Dialog message
  ///
  /// Returns `null` if the native side failed.
  static MessageDialog? create(String title, String message) {
    final titleNative = title.toNativeUtf8().cast<ffi.Char>();
    final messageNative = message.toNativeUtf8().cast<ffi.Char>();
    final handle = c.native_message_dialog_create(titleNative, messageNative);
    pkg_ffi.calloc.free(titleNative);
    pkg_ffi.calloc.free(messageNative);
    if (handle == 0) return null;
    return MessageDialog.fromHandle(handle);
  }

  /// Whether the native backend supports the extended dialog controls.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Supported (NSAlert; non-blocking sheet when parent window is set).
  /// - Windows: ✅ Supported (Win32 TaskDialogIndirect and WinUI3 backends).
  /// - Linux: ✅ Supported (GTK 3 GtkMessageDialog and GTK 4 GtkAlertDialog).
  /// - Android: ❌ Not supported.
  /// - iOS: ❌ Not supported.
  /// - OpenHarmony: ✅ Native ArkUI controls after UI host initialization; API 23+.
  static bool isExtendedSupported() {
    return c.native_message_dialog_is_extended_supported();
  }

  /// Empty labels hide buttons. At least one label must be nonempty. Configure before Open.
  bool setButtons(String primary, String secondary, String close) {
    final primaryNative = primary.toNativeUtf8().cast<ffi.Char>();
    final secondaryNative = secondary.toNativeUtf8().cast<ffi.Char>();
    final closeNative = close.toNativeUtf8().cast<ffi.Char>();
    final result = c.native_message_dialog_set_buttons(
      nativeHandle,
      primaryNative,
      secondaryNative,
      closeNative,
    );
    pkg_ffi.calloc.free(primaryNative);
    pkg_ffi.calloc.free(secondaryNative);
    pkg_ffi.calloc.free(closeNative);
    return result;
  }

  bool setDefaultButton(MessageDialogResult button) {
    return c.native_message_dialog_set_default_button(nativeHandle, button.raw);
  }

  /// Retains the parent until replaced. Set before opening, on the UI thread.
  bool setParentWindow(Window? window) {
    return c.native_message_dialog_set_parent_window(
      nativeHandle,
      window?.nativeHandle ?? 0,
    );
  }

  MessageDialogResult get result {
    final raw = c.native_message_dialog_get_result(nativeHandle);
    return MessageDialogResult.fromValue(raw.value);
  }

  /// True until the close animation finishes. Extended backend only.
  bool get isOpen {
    return c.native_message_dialog_is_open(nativeHandle);
  }

  bool setInputEnabled(bool enabled) {
    return c.native_message_dialog_set_input_enabled(nativeHandle, enabled);
  }

  bool setInputText(String text) {
    final textNative = text.toNativeUtf8().cast<ffi.Char>();
    final result = c.native_message_dialog_set_input_text(
      nativeHandle,
      textNative,
    );
    pkg_ffi.calloc.free(textNative);
    return result;
  }

  String? get inputText {
    final resultPointer = c.native_message_dialog_get_input_text(nativeHandle);
    if (resultPointer == ffi.nullptr) return null;
    final result = resultPointer.cast<pkg_ffi.Utf8>().toDartString();
    c.free_c_str(resultPointer);
    return result;
  }

  /// Empty label hides the checkbox. Values persist after dismissal.
  bool setCheckbox(String label, bool checked) {
    final labelNative = label.toNativeUtf8().cast<ffi.Char>();
    final result = c.native_message_dialog_set_checkbox(
      nativeHandle,
      labelNative,
      checked,
    );
    pkg_ffi.calloc.free(labelNative);
    return result;
  }

  bool get isCheckboxChecked {
    return c.native_message_dialog_is_checkbox_checked(nativeHandle);
  }

  /// -2 hides progress, -1 is indeterminate, \[0,1\] is determinate. Supports live updates.
  bool setProgress(double value) {
    return c.native_message_dialog_set_progress(nativeHandle, value);
  }

  /// Set the dialog title.
  ///
  /// - `value`: The dialog title
  set title(String value) {
    final valueNative = value.toNativeUtf8().cast<ffi.Char>();
    c.native_message_dialog_set_title(nativeHandle, valueNative);
    pkg_ffi.calloc.free(valueNative);
  }

  /// Get the dialog title.
  ///
  /// Returns: The current title
  String? get title {
    final resultPointer = c.native_message_dialog_get_title(nativeHandle);
    if (resultPointer == ffi.nullptr) return null;
    final result = resultPointer.cast<pkg_ffi.Utf8>().toDartString();
    c.free_c_str(resultPointer);
    return result;
  }

  /// Set the dialog message.
  ///
  /// - `value`: The dialog message
  set message(String value) {
    final valueNative = value.toNativeUtf8().cast<ffi.Char>();
    c.native_message_dialog_set_message(nativeHandle, valueNative);
    pkg_ffi.calloc.free(valueNative);
  }

  /// Get the dialog message.
  ///
  /// Returns: The current message
  String? get message {
    final resultPointer = c.native_message_dialog_get_message(nativeHandle);
    if (resultPointer == ffi.nullptr) return null;
    final result = resultPointer.cast<pkg_ffi.Utf8>().toDartString();
    c.free_c_str(resultPointer);
    return result;
  }

  /// Get the current modality setting of the dialog.
  ///
  /// Returns: The current DialogModality setting
  DialogModality get modality {
    final raw = c.native_message_dialog_get_modality(nativeHandle);
    return DialogModality.fromValue(raw.value);
  }

  /// Set the modality of the dialog.
  ///
  /// - `value`: The modality type to set
  set modality(DialogModality value) {
    c.native_message_dialog_set_modality(nativeHandle, value.raw);
  }

  /// Open the dialog.
  ///
  /// Displays the dialog according to the current modality setting.
  ///
  /// Returns: true if the dialog was successfully opened, false otherwise
  ///
  /// **Note:** OpenHarmony requires an initialized UI host and an attached, visible parent window (the current window is used when no parent is set). Non-modal Open returns immediately. Modal Open blocks its calling worker until native dismissal; calling it on the ArkTS UI thread returns false because that thread must keep processing events. Application modality covers windows attached to this nativeapi instance, including windows attached while the dialog is open.
  bool open() {
    return c.native_message_dialog_open(nativeHandle);
  }

  /// Close the dialog programmatically.
  ///
  /// Dismisses the dialog as if the user had closed it.
  ///
  /// Returns: true if the dialog was successfully closed, false otherwise
  bool close() {
    return c.native_message_dialog_close(nativeHandle);
  }
}
