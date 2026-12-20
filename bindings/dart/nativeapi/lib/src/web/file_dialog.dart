// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

// ignore_for_file: unused_import, unnecessary_import

import 'dialog.dart';
import 'window.dart';
import 'unsupported.dart';

enum FileDialogMode {
  /// Select a single existing file.
  openFile(0),

  /// Select one or more existing files.
  openFiles(1),

  /// Choose a destination path to save a file.
  saveFile(2),

  /// Select a single directory.
  selectFolder(3),

  /// Select one or more directories.
  selectFolders(4);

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
    4 => FileDialogMode.selectFolders,
    _ => FileDialogMode.openFile,
  };
}

enum FileDialogResult {
  /// No final outcome yet (initial state or picker in progress).
  none(0),

  /// User accepted the picker and selected one or more items.
  accepted(1),

  /// User cancelled or dismissed the picker without selecting.
  cancelled(2),

  /// Picker failed due to an invalid request, I/O error, or interruption.
  failed(3),

  /// Picker was rejected because permission or user activation was denied.
  permissionDenied(4),

  /// Picker or requested mode is unsupported on the current host.
  unsupported(5);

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
    4 => FileDialogResult.permissionDenied,
    5 => FileDialogResult.unsupported,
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
/// - WASI: ⚠️ Browser host attachment required - Plain WASI reports IsSupported() == false. When a browser file-picker host is attached via the opt-in WASI web adapter, IsSupported() returns true and OpenAsync() supports OpenFile and OpenFiles with extension filters via SetFileTypes(). Selected files are exposed by name, MIME type, and Base64 data (GetSelectedFileCount()/Name/MimeType/DataBase64) without fabricating local paths; GetPaths() stays empty. SaveFile and SelectFolder report Unsupported.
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

  /// Checks whether the given file dialog mode is supported on the current platform.
  ///
  /// Callers can use this to distinguish unsupported modes (for example, multi-directory selection on platforms that cannot express it) from user cancellation or runtime failures. Opening an unsupported mode fails explicitly rather than silently degrading to single-selection.
  ///
  /// - `mode`: The dialog mode to query.
  ///
  /// Returns: true if the mode is supported on the current platform; false otherwise.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported for all modes via NSOpenPanel / NSSavePanel.
  /// - Windows: ✅ Fully supported for all modes (SelectFolders uses IFileOpenDialog with FOS_PICKFOLDERS | FOS_ALLOWMULTISELECT).
  /// - Linux: ✅ Fully supported for all modes via GtkFileChooserNative (GTK 3) or GtkFileDialog (GTK 4).
  /// - Android: ❌ Not implemented - Always returns false.
  /// - iOS: ❌ Not implemented - Always returns false.
  /// - OpenHarmony: ✅ Supported for all modes when DocumentViewPicker is available.
  /// - WebAssembly: ❌ Not implemented - Always returns false.
  static bool isModeSupported(FileDialogMode mode) => unsupported();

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

  /// Whether the picker allows creating new directories. Defaults to true for SaveFile, SelectFolder, and SelectFolders; false for OpenFile and OpenFiles. Rejects changes while open.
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

  /// Asynchronously opens the file picker and reports completion once.
  ///
  /// Initiates the picker synchronously so browser hosts preserve transient user activation from a click or key gesture, then invokes `callback` exactly once with true when the user accepted a selection or false otherwise. Inspect GetResult() inside `callback` to distinguish Accepted, Cancelled, PermissionDenied, Unsupported, and Failed. On desktop and mobile platforms this delegates to Open() when supported, or sets Result::Unsupported when IsSupported() is false.
  ///
  /// - `callback`: Completion receiving true iff GetResult() == Accepted, or empty to ignore.
  void openAsync(void Function(bool) callback) => unsupported();

  /// Request native cancellation. OpenHarmony returns false: the SDK exposes no close operation; the user can still cancel in the system picker UI.
  bool close() => unsupported();

  /// None while Open is pending; final native result after Open returns.
  FileDialogResult get result => unsupported();

  /// Empty while pending or after cancellation/failure. OpenHarmony returns the exact authorized document URIs from the system, for use with @ohos.file.fs; do not strip their scheme or treat them as accessible POSIX paths. Browser WASI hosts never fabricate local paths and leave GetPaths() empty; use GetSelectedFileCount(), GetSelectedFileName(), GetSelectedFileMimeType(), and GetSelectedFileDataBase64() instead.
  List<String> get paths => unsupported();

  /// Returns the number of selected files available after acceptance.
  ///
  /// Returns: 0 while pending, after cancellation/failure, or after ClearSelectedFiles().
  int get selectedFileCount => unsupported();

  /// Returns the display file name (not a local path) for a selected file.
  ///
  /// - `index`: Zero-based index less than GetSelectedFileCount().
  ///
  /// Returns: File name, or empty string if `index` is out of range.
  String? getSelectedFileName(int index) => unsupported();

  /// Returns the MIME type reported by the host for a selected file.
  ///
  /// - `index`: Zero-based index less than GetSelectedFileCount().
  ///
  /// Returns: MIME type (e.g. "text/plain"), or empty string if unavailable or out of range.
  String? getSelectedFileMimeType(int index) => unsupported();

  /// Returns the Base64-encoded contents of a selected file when buffered by the host.
  ///
  /// On browser WASI hosts, the buffer remains valid from the OpenAsync() callback until ClearSelectedFiles(), the next Open()/OpenAsync() call, or FileDialog destruction. Desktop and OpenHarmony callers should read directly from GetPaths().
  ///
  /// - `index`: Zero-based index less than GetSelectedFileCount().
  ///
  /// Returns: Base64-encoded file bytes, or empty string if unavailable or out of range.
  String? getSelectedFileDataBase64(int index) => unsupported();

  /// Releases any host-buffered selected file entries and resets selected file count to 0.
  void clearSelectedFiles() => unsupported();

  String? get lastError => unsupported();
}
