// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

// ignore_for_file: unused_import, unnecessary_import

import 'dialog.dart';
import 'window.dart';
import 'unsupported.dart';

enum FileDialogMode {
  openFile(0),
  openFiles(1),
  saveFile(2),
  selectFolder(3);

  /// Creates a [FileDialogMode] with its native integer [value].
  const FileDialogMode(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [FileDialogMode] matching [value], falling back to [FileDialogMode.openFile].
  static FileDialogMode fromValue(int value) => switch (value) {
    0 => FileDialogMode.openFile,
    1 => FileDialogMode.openFiles,
    2 => FileDialogMode.saveFile,
    3 => FileDialogMode.selectFolder,
    _ => FileDialogMode.openFile,
  };
}

enum FileDialogResult {
  none(0),
  accepted(1),
  cancelled(2),
  failed(3);

  /// Creates a [FileDialogResult] with its native integer [value].
  const FileDialogResult(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [FileDialogResult] matching [value], falling back to [FileDialogResult.none].
  static FileDialogResult fromValue(int value) => switch (value) {
    0 => FileDialogResult.none,
    1 => FileDialogResult.accepted,
    2 => FileDialogResult.cancelled,
    3 => FileDialogResult.failed,
    _ => FileDialogResult.none,
  };
}

/// System file picker. Open blocks until the native picker is dismissed. macOS, Windows, and Linux require the UI thread and pump their native message loop. OpenHarmony requires a worker while the ArkTS UI thread keeps processing events.
///
/// **Note:** Platform availability:
/// - macOS: ✅ NSOpenPanel / NSSavePanel; attaches as a window sheet when a parent window is set, and runs application-modal otherwise. Both sandboxed (Powerbox) and non-sandboxed apps receive access to user-selected paths.
/// - Windows: ✅ WinRT picker with WinUI3 enabled, IFileDialog otherwise.
/// - Linux: ✅ GtkFileChooserNative (GTK 3, portal when selected) or GtkFileDialog (GTK 4), local files only.
/// - Android: ❌ Not implemented.
/// - iOS: ❌ Not implemented.
/// - OpenHarmony: ✅ Public DocumentViewPicker after host/context initialization; attached visible parent required, current window used when unset. Results are authorized document URIs; programmatic Close is unavailable in the public SDK.
class FileDialog {
  /// Adopts a handle returned by the C API and releases it when this
  /// object becomes unreachable.
  FileDialog.fromHandle(this.nativeHandle);

  /// Wraps a handle owned elsewhere; releasing it stays the owner's job.
  FileDialog.borrowed(this.nativeHandle);

  /// The underlying handle-table entry.
  final int nativeHandle;

  /// Releases the handle now instead of at collection.
  void dispose() => unsupported();

  /// Creates a new `FileDialog`; returns null if the native side failed.
  static FileDialog? create(FileDialogMode mode) => unsupported();

  static bool isSupported() => unsupported();

  /// Sets the parent window, or clears it with nullptr.
  ///
  /// On macOS, Open requires a visible, non-minimized parent without another sheet. Only a parentless picker runs application-modal. Sandboxed hosts need the user-selected file read-only or read-write entitlement matching the intended access. Paths do not grant access across app launches.
  ///
  /// Returns: false if the picker is already open.
  bool setParentWindow(Window? window) => unsupported();

  /// Extensions such as .txt or .png; * allowed for Open, not Save. On macOS 11+, extensions map to UniformTypeIdentifiers (UTType) allowedContentTypes. OpenHarmony cannot represent a literal comma within one extension; Open fails explicitly for that configuration.
  bool setFileTypes(List<String> extensions) => unsupported();

  bool setSuggestedFileName(String name) => unsupported();

  /// Custom label for the confirm button; empty restores the platform default. Rejects changes while open or strings containing NUL or line breaks.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Sets NSSavePanel/NSOpenPanel prompt.
  /// - Windows: ✅ Sets IFileDialog OK button label or WinRT CommitButtonText.
  /// - Linux: ✅ Sets GtkFileChooserNative / GtkFileDialog accept label.
  /// - Android: ❌ Not implemented.
  /// - iOS: ❌ Not implemented.
  /// - OpenHarmony: ⚠️ Stored and returned by GetPrompt(), but ignored by DocumentViewPicker.
  bool setPrompt(String prompt) => unsupported();

  /// **See also:** SetPrompt
  String? get prompt => unsupported();

  /// Informative message shown inside the picker panel; empty omits it. Rejects changes while open or strings containing NUL.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Sets NSSavePanel/NSOpenPanel message.
  /// - Windows: ⚠️ Stored and returned by GetMessage(), but ignored; native pickers have no message field.
  /// - Linux: ⚠️ Stored and returned by GetMessage(), but ignored; GTK file choosers have no message field.
  /// - Android: ❌ Not implemented.
  /// - iOS: ❌ Not implemented.
  /// - OpenHarmony: ⚠️ Stored and returned by GetMessage(), but ignored by DocumentViewPicker.
  bool setMessage(String message) => unsupported();

  /// **See also:** SetMessage
  String? get message => unsupported();

  /// Whether the picker allows creating new directories. Defaults to true for SaveFile and SelectFolder, false for OpenFile and OpenFiles. Rejects changes while open.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Sets NSSavePanel/NSOpenPanel canCreateDirectories.
  /// - Windows: ⚠️ Stored and returned by GetCanCreateDirectories(), but ignored; Windows Explorer pickers always allow folder creation.
  /// - Linux: ⚠️ Sets gtk_file_chooser_set_create_folders on GTK 3 for SaveFile and SelectFolder; GTK 4 GtkFileDialog and portals manage folder creation natively.
  /// - Android: ❌ Not implemented.
  /// - iOS: ❌ Not implemented.
  /// - OpenHarmony: ⚠️ Stored and returned by GetCanCreateDirectories(), but ignored by DocumentViewPicker.
  bool setCanCreateDirectories(bool canCreateDirectories) => unsupported();

  /// **See also:** SetCanCreateDirectories
  bool get canCreateDirectories => unsupported();

  /// Get the current modality setting of the dialog.
  ///
  /// Returns: The current DialogModality setting
  DialogModality get modality => unsupported();

  /// Pickers are window-modal. None/Application are rejected by Open.
  set modality(DialogModality value) => unsupported();

  /// True on acceptance or cancellation; false on failure. Inspect GetResult(). WinRT SaveFile may create an empty selected file as part of the system picker. OpenHarmony SaveFile uses the SDK default that pre-creates an empty selected document.
  bool open() => unsupported();

  /// Request native cancellation. OpenHarmony returns false: the SDK exposes no close operation; the user can still cancel in the system picker UI.
  bool close() => unsupported();

  /// None while Open is pending; final native result after Open returns.
  FileDialogResult get result => unsupported();

  /// Empty while pending or after cancellation/failure. OpenHarmony returns the exact authorized document URIs from the system, for use with @ohos.file.fs; do not strip their scheme or treat them as accessible POSIX paths.
  List<String> get paths => unsupported();

  String? get lastError => unsupported();
}
