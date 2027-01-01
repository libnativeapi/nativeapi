// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

// ignore_for_file: unused_import, unnecessary_import

import 'dart:ffi' as ffi;

import 'package:cnativeapi/cnativeapi.dart' as c;
import 'package:ffi/ffi.dart' as pkg_ffi;

import 'dialog.dart';
import 'window.dart';

import 'shared_types.dart';
import 'callbacks.dart';

/// Raw C enum conversion for [MessageDialogResult].
extension MessageDialogResultNativeRaw on MessageDialogResult {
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
class MessageDialog extends NativeHandle {
  /// Adopts a handle returned by the C API and releases it when this
  /// object becomes unreachable.
  MessageDialog.fromHandle(int nativeHandle)
    : super.fromHandle(nativeHandle, c.native_message_dialog_free);

  /// Wraps a handle owned elsewhere; releasing it stays the owner's job.
  MessageDialog.borrowed(super.nativeHandle) : super.borrowed();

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
  /// - Android: ✅ Supported (AlertDialog.Builder with title, message, 3 buttons, input, checkbox, and progress bar).
  /// - iOS: ✅ Supported (UIAlertController with title, message, 3 buttons, and text input; checkbox/progress recorded only).
  /// - OpenHarmony: ✅ Native ArkUI controls after UI host initialization (API 23+), with promptAction.showDialog fallback for OpenAsync().
  /// - WASI: ⚠️ Opt-in browser host (`message-dialog-host.js` via `<dialog>` or `confirm`/`alert`); plain WASI commands report unsupported.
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
    return NativeFfi.consumeCString(resultPointer);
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
    return NativeFfi.consumeCString(resultPointer);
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
    return NativeFfi.consumeCString(resultPointer);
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
  /// **Note:** OpenHarmony requires an initialized UI host and an attached, visible parent window (the current window is used when no parent is set). Non-modal Open returns immediately. Modal Open blocks its calling worker until native dismissal; calling it on the ArkTS UI thread returns false because that thread must keep processing events. Application modality covers windows attached to this nativeapi instance, including windows attached while the dialog is open. On Android and iOS, prefer OpenAsync() on the UI thread; calling synchronous Open() on the UI thread returns false.
  bool open() {
    return c.native_message_dialog_open(nativeHandle);
  }

  /// Asynchronously presents the dialog without blocking the UI thread.
  ///
  /// Presents the dialog and invokes `callback` once when dismissed (or immediately with false if presentation failed or is unsupported). Inspect GetResult(), GetInputText(), and IsCheckboxChecked() inside `callback`.
  ///
  /// - `callback`: Completion receiving true when the dialog was presented and dismissed, or false on failure or unsupported platform.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported - Non-blocking sheet when parent window is set, or async main-queue modal presentation.
  /// - Windows: ✅ Fully supported - Non-blocking WinUI3 ContentDialog or async Win32 dialog dispatch.
  /// - Linux: ✅ Fully supported - Non-blocking GtkAlertDialog (GTK 4) or GtkMessageDialog response signal (GTK 3).
  /// - Android: ✅ Fully supported - Non-blocking AlertDialog on the Android UI thread.
  /// - iOS: ✅ Fully supported - Non-blocking UIAlertController on the top presenting view controller.
  /// - OpenHarmony: ✅ Fully supported - Non-blocking ArkUI native dialog (or promptAction.showDialog fallback) on the UI thread.
  /// - WebAssembly: ❌ Not supported - Invokes callback with false.
  void openAsync(void Function(bool) callback) {
    final callbackCallable =
        ffi.NativeCallable<
          ffi.Void Function(ffi.Bool, ffi.Pointer<ffi.Void>)
        >.listener((bool arg0, ffi.Pointer<ffi.Void> _) {
          callback(arg0);
        });
    c.native_message_dialog_open_async(
      nativeHandle,
      callbackCallable.nativeFunction.cast(),
      NativeCallbacks.userData(callbackCallable),
      NativeCallbacks.release,
    );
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
