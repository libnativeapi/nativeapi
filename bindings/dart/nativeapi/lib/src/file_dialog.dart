// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

// ignore_for_file: unused_import, unnecessary_import

import 'dart:ffi' as ffi;

import 'package:cnativeapi/cnativeapi.dart' as c;
import 'package:ffi/ffi.dart' as pkg_ffi;

import 'dialog.dart';
import 'window.dart';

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

  /// The corresponding raw C enum value.
  c.native_file_dialog_mode_t get raw =>
      c.native_file_dialog_mode_t.fromValue(value);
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
class FileDialog implements ffi.Finalizable {
  /// Adopts a handle returned by the C API and releases it when this
  /// object becomes unreachable.
  FileDialog.fromHandle(this.nativeHandle) {
    _finalizer.attach(
      this,
      ffi.Pointer<ffi.Void>.fromAddress(nativeHandle),
      detach: this,
    );
  }

  /// Wraps a handle owned elsewhere; releasing it stays the owner's job.
  FileDialog.borrowed(this.nativeHandle);

  /// The underlying handle-table entry.
  final int nativeHandle;

  static final _finalizer = ffi.NativeFinalizer(
    ffi.Native.addressOf<
      ffi.NativeFunction<ffi.Void Function(ffi.Pointer<ffi.Void>)>
    >(c.native_handle_finalize),
  );

  /// Releases the handle now instead of at collection.
  void dispose() {
    _finalizer.detach(this);
    c.native_file_dialog_free(nativeHandle);
  }

  /// Creates a new `FileDialog`; returns null if the native side failed.
  static FileDialog? create(FileDialogMode mode) {
    final handle = c.native_file_dialog_create(mode.raw);
    if (handle == 0) return null;
    return FileDialog.fromHandle(handle);
  }

  static bool isSupported() {
    return c.native_file_dialog_is_supported();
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
    if (resultPointer == ffi.nullptr) return null;
    final result = resultPointer.cast<pkg_ffi.Utf8>().toDartString();
    c.free_c_str(resultPointer);
    return result;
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
    if (resultPointer == ffi.nullptr) return null;
    final result = resultPointer.cast<pkg_ffi.Utf8>().toDartString();
    c.free_c_str(resultPointer);
    return result;
  }

  /// Whether the picker allows creating new directories. Defaults to true for SaveFile and SelectFolder, false for OpenFile and OpenFiles. Rejects changes while open.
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

  /// Request native cancellation. OpenHarmony returns false: the SDK exposes no close operation; the user can still cancel in the system picker UI.
  bool close() {
    return c.native_file_dialog_close(nativeHandle);
  }

  /// None while Open is pending; final native result after Open returns.
  FileDialogResult get result {
    final raw = c.native_file_dialog_get_result(nativeHandle);
    return FileDialogResult.fromValue(raw.value);
  }

  /// Empty while pending or after cancellation/failure. OpenHarmony returns the exact authorized document URIs from the system, for use with @ohos.file.fs; do not strip their scheme or treat them as accessible POSIX paths.
  List<String> get paths {
    final list = c.native_file_dialog_get_paths(nativeHandle);
    final items = <String>[];
    for (var i = 0; i < list.count; i++) {
      final item = list.items[i];
      if (item == ffi.nullptr) continue;
      items.add(item.cast<pkg_ffi.Utf8>().toDartString());
    }
    final listPointer = pkg_ffi.calloc<c.native_string_list_t>();
    listPointer.ref = list;
    c.native_string_list_free(listPointer);
    pkg_ffi.calloc.free(listPointer);
    return items;
  }

  String? get lastError {
    final resultPointer = c.native_file_dialog_get_last_error(nativeHandle);
    if (resultPointer == ffi.nullptr) return null;
    final result = resultPointer.cast<pkg_ffi.Utf8>().toDartString();
    c.free_c_str(resultPointer);
    return result;
  }
}
