// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

// ignore_for_file: unused_import, unnecessary_import

import 'dialog.dart';
import 'window.dart';
import 'unsupported.dart';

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
class MessageDialog {
  /// Adopts a handle returned by the C API and releases it when this
  /// object becomes unreachable.
  MessageDialog.fromHandle(this.nativeHandle);

  /// Wraps a handle owned elsewhere; releasing it stays the owner's job.
  MessageDialog.borrowed(this.nativeHandle);

  /// The underlying handle-table entry.
  final int nativeHandle;

  /// Releases the handle now instead of at collection.
  void dispose() => unsupported();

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
  static MessageDialog? create(String title, String message) => unsupported();

  /// Whether the native backend supports the extended dialog controls.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Supported (NSAlert; non-blocking sheet when parent window is set).
  /// - Windows: ✅ Supported (Win32 TaskDialogIndirect and WinUI3 backends).
  /// - Linux: ✅ Supported (GTK 3 GtkMessageDialog and GTK 4 GtkAlertDialog).
  /// - Android: ❌ Not supported.
  /// - iOS: ❌ Not supported.
  /// - OpenHarmony: ✅ Native ArkUI controls after UI host initialization; API 23+.
  static bool isExtendedSupported() => unsupported();

  /// Empty labels hide buttons. At least one label must be nonempty. Configure before Open.
  bool setButtons(String primary, String secondary, String close) =>
      unsupported();

  bool setDefaultButton(MessageDialogResult button) => unsupported();

  /// Retains the parent until replaced. Set before opening, on the UI thread.
  bool setParentWindow(Window? window) => unsupported();

  MessageDialogResult get result => unsupported();

  /// True until the close animation finishes. Extended backend only.
  bool get isOpen => unsupported();

  bool setInputEnabled(bool enabled) => unsupported();

  bool setInputText(String text) => unsupported();

  String? get inputText => unsupported();

  /// Empty label hides the checkbox. Values persist after dismissal.
  bool setCheckbox(String label, bool checked) => unsupported();

  bool get isCheckboxChecked => unsupported();

  /// -2 hides progress, -1 is indeterminate, \[0,1\] is determinate. Supports live updates.
  bool setProgress(double value) => unsupported();

  /// Set the dialog title.
  ///
  /// - `value`: The dialog title
  set title(String value) => unsupported();

  /// Get the dialog title.
  ///
  /// Returns: The current title
  String? get title => unsupported();

  /// Set the dialog message.
  ///
  /// - `value`: The dialog message
  set message(String value) => unsupported();

  /// Get the dialog message.
  ///
  /// Returns: The current message
  String? get message => unsupported();

  /// Get the current modality setting of the dialog.
  ///
  /// Returns: The current DialogModality setting
  DialogModality get modality => unsupported();

  /// Set the modality of the dialog.
  ///
  /// - `value`: The modality type to set
  set modality(DialogModality value) => unsupported();

  /// Open the dialog.
  ///
  /// Displays the dialog according to the current modality setting.
  ///
  /// Returns: true if the dialog was successfully opened, false otherwise
  ///
  /// **Note:** OpenHarmony requires an initialized UI host and an attached, visible parent window (the current window is used when no parent is set). Non-modal Open returns immediately. Modal Open blocks its calling worker until native dismissal; calling it on the ArkTS UI thread returns false because that thread must keep processing events. Application modality covers windows attached to this nativeapi instance, including windows attached while the dialog is open.
  bool open() => unsupported();

  /// Close the dialog programmatically.
  ///
  /// Dismisses the dialog as if the user had closed it.
  ///
  /// Returns: true if the dialog was successfully closed, false otherwise
  bool close() => unsupported();
}
