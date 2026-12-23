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

/// Raw C enum conversion for [FileDialogMode].
extension FileDialogModeNativeRaw on FileDialogMode {
  /// The corresponding raw C enum value.
  c.native_file_dialog_mode_t get raw =>
      c.native_file_dialog_mode_t.fromValue(value);
}

/// Raw C enum conversion for [FileDialogResult].
extension FileDialogResultNativeRaw on FileDialogResult {
  /// The corresponding raw C enum value.
  c.native_file_dialog_result_t get raw =>
      c.native_file_dialog_result_t.fromValue(value);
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
class FileDialog extends NativeHandle {
  /// Adopts a handle returned by the C API and releases it when this
  /// object becomes unreachable.
  FileDialog.fromHandle(int nativeHandle)
    : super.fromHandle(nativeHandle, c.native_file_dialog_free);

  /// Wraps a handle owned elsewhere; releasing it stays the owner's job.
  FileDialog.borrowed(super.nativeHandle) : super.borrowed();

  /// Creates a new `FileDialog`; returns null if the native side failed.
  static FileDialog? create(FileDialogMode mode) {
    final handle = c.native_file_dialog_create(mode.raw);
    if (handle == 0) return null;
    return FileDialog.fromHandle(handle);
  }

  static bool isSupported() {
    return c.native_file_dialog_is_supported();
  }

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
  static bool isModeSupported(FileDialogMode mode) {
    return c.native_file_dialog_is_mode_supported(mode.raw);
  }

  /// Sets the parent window, or clears it with nullptr.
  ///
  /// On macOS, Open requires a visible, non-minimized parent without another sheet. Only a parentless picker runs application-modal. Sandboxed hosts need the user-selected file read-only or read-write entitlement matching the intended access. Paths do not grant access across app launches.
  ///
  /// Returns: false if the picker is already open.
  bool setParentWindow(Window? window) {
    return c.native_file_dialog_set_parent_window(
      nativeHandle,
      window?.nativeHandle ?? 0,
    );
  }

  /// Extensions such as .txt or .png; * allowed for Open, not Save. On macOS 11+, extensions map to UniformTypeIdentifiers (UTType) allowedContentTypes. OpenHarmony cannot represent a literal comma within one extension; Open fails explicitly for that configuration.
  bool setFileTypes(List<String> extensions) {
    final extensionsItems = pkg_ffi.calloc<ffi.Pointer<ffi.Char>>(
      extensions.length,
    );
    for (var i = 0; i < extensions.length; i++) {
      extensionsItems[i] = extensions[i].toNativeUtf8().cast<ffi.Char>();
    }
    final extensionsList = pkg_ffi.calloc<c.native_string_list_t>();
    extensionsList.ref.items = extensionsItems;
    extensionsList.ref.count = extensions.length;
    final result = c.native_file_dialog_set_file_types(
      nativeHandle,
      extensionsList.ref,
    );
    for (var i = 0; i < extensions.length; i++) {
      pkg_ffi.calloc.free(extensionsItems[i]);
    }
    pkg_ffi.calloc.free(extensionsItems);
    pkg_ffi.calloc.free(extensionsList);
    return result;
  }

  bool setSuggestedFileName(String name) {
    final nameNative = name.toNativeUtf8().cast<ffi.Char>();
    final result = c.native_file_dialog_set_suggested_file_name(
      nativeHandle,
      nameNative,
    );
    pkg_ffi.calloc.free(nameNative);
    return result;
  }

  /// Custom label for the confirm button; empty restores the platform default. Rejects changes while open or strings containing NUL or line breaks.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Sets NSSavePanel/NSOpenPanel prompt.
  /// - Windows: ✅ Sets IFileDialog OK button label or WinRT CommitButtonText.
  /// - Linux: ✅ Sets GtkFileChooserNative / GtkFileDialog accept label.
  /// - Android: ❌ Not implemented.
  /// - iOS: ❌ Not implemented.
  /// - OpenHarmony: ⚠️ Stored and returned by GetPrompt(), but ignored by DocumentViewPicker.
  bool setPrompt(String prompt) {
    final promptNative = prompt.toNativeUtf8().cast<ffi.Char>();
    final result = c.native_file_dialog_set_prompt(nativeHandle, promptNative);
    pkg_ffi.calloc.free(promptNative);
    return result;
  }

  /// **See also:** SetPrompt
  String? get prompt {
    final resultPointer = c.native_file_dialog_get_prompt(nativeHandle);
    return NativeFfi.consumeCString(resultPointer);
  }

  /// Informative message shown inside the picker panel; empty omits it. Rejects changes while open or strings containing NUL.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Sets NSSavePanel/NSOpenPanel message.
  /// - Windows: ⚠️ Stored and returned by GetMessage(), but ignored; native pickers have no message field.
  /// - Linux: ⚠️ Stored and returned by GetMessage(), but ignored; GTK file choosers have no message field.
  /// - Android: ❌ Not implemented.
  /// - iOS: ❌ Not implemented.
  /// - OpenHarmony: ⚠️ Stored and returned by GetMessage(), but ignored by DocumentViewPicker.
  bool setMessage(String message) {
    final messageNative = message.toNativeUtf8().cast<ffi.Char>();
    final result = c.native_file_dialog_set_message(
      nativeHandle,
      messageNative,
    );
    pkg_ffi.calloc.free(messageNative);
    return result;
  }

  /// **See also:** SetMessage
  String? get message {
    final resultPointer = c.native_file_dialog_get_message(nativeHandle);
    return NativeFfi.consumeCString(resultPointer);
  }

  /// Whether the picker allows creating new directories. Defaults to true for SaveFile, SelectFolder, and SelectFolders; false for OpenFile and OpenFiles. Rejects changes while open.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Sets NSSavePanel/NSOpenPanel canCreateDirectories.
  /// - Windows: ⚠️ Stored and returned by GetCanCreateDirectories(), but ignored; Windows Explorer pickers always allow folder creation.
  /// - Linux: ⚠️ Sets gtk_file_chooser_set_create_folders on GTK 3 for SaveFile and SelectFolder; GTK 4 GtkFileDialog and portals manage folder creation natively.
  /// - Android: ❌ Not implemented.
  /// - iOS: ❌ Not implemented.
  /// - OpenHarmony: ⚠️ Stored and returned by GetCanCreateDirectories(), but ignored by DocumentViewPicker.
  bool setCanCreateDirectories(bool canCreateDirectories) {
    return c.native_file_dialog_set_can_create_directories(
      nativeHandle,
      canCreateDirectories,
    );
  }

  /// **See also:** SetCanCreateDirectories
  bool get canCreateDirectories {
    return c.native_file_dialog_get_can_create_directories(nativeHandle);
  }

  /// Get the current modality setting of the dialog.
  ///
  /// Returns: The current DialogModality setting
  DialogModality get modality {
    final raw = c.native_file_dialog_get_modality(nativeHandle);
    return DialogModality.fromValue(raw.value);
  }

  /// Pickers are window-modal. None/Application are rejected by Open.
  set modality(DialogModality value) {
    c.native_file_dialog_set_modality(nativeHandle, value.raw);
  }

  /// True on acceptance or cancellation; false on failure. Inspect GetResult(). WinRT SaveFile may create an empty selected file as part of the system picker. OpenHarmony SaveFile uses the SDK default that pre-creates an empty selected document.
  bool open() {
    return c.native_file_dialog_open(nativeHandle);
  }

  /// Asynchronously opens the file picker and reports completion once.
  ///
  /// Initiates the picker synchronously so browser hosts preserve transient user activation from a click or key gesture, then invokes `callback` exactly once with true when the user accepted a selection or false otherwise. Inspect GetResult() inside `callback` to distinguish Accepted, Cancelled, PermissionDenied, Unsupported, and Failed. On desktop and mobile platforms this delegates to Open() when supported, or sets Result::Unsupported when IsSupported() is false.
  ///
  /// - `callback`: Completion receiving true iff GetResult() == Accepted, or empty to ignore.
  void openAsync(void Function(bool) callback) {
    final callbackCallable =
        ffi.NativeCallable<
          ffi.Void Function(ffi.Bool, ffi.Pointer<ffi.Void>)
        >.listener((bool arg0, ffi.Pointer<ffi.Void> _) {
          callback(arg0);
        });
    c.native_file_dialog_open_async(
      nativeHandle,
      callbackCallable.nativeFunction.cast(),
      NativeCallbacks.userData(callbackCallable),
      NativeCallbacks.release,
    );
  }

  /// Request native cancellation. OpenHarmony returns false: the SDK exposes no close operation; the user can still cancel in the system picker UI.
  bool close() {
    return c.native_file_dialog_close(nativeHandle);
  }

  /// None while Open is pending; final native result after Open returns.
  FileDialogResult get result {
    final raw = c.native_file_dialog_get_result(nativeHandle);
    return FileDialogResult.fromValue(raw.value);
  }

  /// Empty while pending or after cancellation/failure. OpenHarmony returns the exact authorized document URIs from the system, for use with @ohos.file.fs; do not strip their scheme or treat them as accessible POSIX paths. Browser WASI hosts never fabricate local paths and leave GetPaths() empty; use GetSelectedFileCount(), GetSelectedFileName(), GetSelectedFileMimeType(), and GetSelectedFileDataBase64() instead.
  List<String> get paths {
    final list = c.native_file_dialog_get_paths(nativeHandle);
    return NativeFfi.consumeStringList(list);
  }

  /// Returns the number of selected files available after acceptance.
  ///
  /// Returns: 0 while pending, after cancellation/failure, or after ClearSelectedFiles().
  int get selectedFileCount {
    return c.native_file_dialog_get_selected_file_count(nativeHandle);
  }

  /// Returns the display file name (not a local path) for a selected file.
  ///
  /// - `index`: Zero-based index less than GetSelectedFileCount().
  ///
  /// Returns: File name, or empty string if `index` is out of range.
  String? getSelectedFileName(int index) {
    final resultPointer = c.native_file_dialog_get_selected_file_name(
      nativeHandle,
      index,
    );
    return NativeFfi.consumeCString(resultPointer);
  }

  /// Returns the MIME type reported by the host for a selected file.
  ///
  /// - `index`: Zero-based index less than GetSelectedFileCount().
  ///
  /// Returns: MIME type (e.g. "text/plain"), or empty string if unavailable or out of range.
  String? getSelectedFileMimeType(int index) {
    final resultPointer = c.native_file_dialog_get_selected_file_mime_type(
      nativeHandle,
      index,
    );
    return NativeFfi.consumeCString(resultPointer);
  }

  /// Returns the Base64-encoded contents of a selected file when buffered by the host.
  ///
  /// On browser WASI hosts, the buffer remains valid from the OpenAsync() callback until ClearSelectedFiles(), the next Open()/OpenAsync() call, or FileDialog destruction. Desktop and OpenHarmony callers should read directly from GetPaths().
  ///
  /// - `index`: Zero-based index less than GetSelectedFileCount().
  ///
  /// Returns: Base64-encoded file bytes, or empty string if unavailable or out of range.
  String? getSelectedFileDataBase64(int index) {
    final resultPointer = c.native_file_dialog_get_selected_file_data_base64(
      nativeHandle,
      index,
    );
    return NativeFfi.consumeCString(resultPointer);
  }

  /// Releases any host-buffered selected file entries and resets selected file count to 0.
  void clearSelectedFiles() {
    c.native_file_dialog_clear_selected_files(nativeHandle);
  }

  String? get lastError {
    final resultPointer = c.native_file_dialog_get_last_error(nativeHandle);
    return NativeFfi.consumeCString(resultPointer);
  }
}
