// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

// ignore_for_file: unused_import, unnecessary_import

import 'dart:ffi' as ffi;

import 'package:cnativeapi/cnativeapi.dart' as c;
import 'package:ffi/ffi.dart' as pkg_ffi;

import 'foundation/geometry.dart';
import 'image.dart';
import 'window.dart';

import 'shared_types.dart';
import 'callbacks.dart';

/// Raw C enum conversion for [ShareStatus].
extension ShareStatusNativeRaw on ShareStatus {
  /// The corresponding raw C enum value.
  c.native_share_status_t get raw => c.native_share_status_t.fromValue(value);
}

/// Payload to present in the operating system's native share sheet.
///
/// At least one of text, url, image, or file_paths must be non-empty; otherwise Share() and ShareAnchored() fail immediately without presenting a share sheet.
class ShareContent {
  /// Creates a [ShareContent] value.
  const ShareContent({
    this.text,
    this.url,
    this.title,
    this.image,
    this.filePaths = const [],
    required this.mimeType,
    this.parentWindow,
  });

  /// Optional UTF-8 plain text to share.
  final String? text;

  /// Optional URL string to share (for example, "https://example.com").
  final String? url;

  /// Optional share sheet header title or email subject line.
  final String? title;

  /// Optional in-memory image (encoded to a temporary PNG in the cache directory when required by the OS).
  final Image? image;

  /// Local file paths or authorized platform file/content URIs to share.
  final List<String> filePaths;

  /// Explicit MIME type override (e.g. "application/pdf"); empty auto-detects from content/extension.
  final String? mimeType;

  /// Optional host window for popover/sheet parenting; nullptr uses the active key window.
  final Window? parentWindow;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ShareContent &&
          other.text == text &&
          other.url == url &&
          other.title == title &&
          other.image == image &&
          _listEquals(other.filePaths, filePaths) &&
          other.mimeType == mimeType &&
          other.parentWindow == parentWindow);

  @override
  int get hashCode => Object.hash(
    text,
    url,
    title,
    image,
    Object.hashAll(filePaths),
    mimeType,
    parentWindow,
  );

  @override
  String toString() =>
      'ShareContent(text: $text, url: $url, title: $title, image: $image, filePaths: $filePaths, mimeType: $mimeType, parentWindow: $parentWindow)';

  static bool _listEquals<T>(List<T> a, List<T> b) {
    if (a.length != b.length) return false;
    for (var i = 0; i < a.length; i++) {
      if (a[i] != b[i]) return false;
    }
    return true;
  }

  /// Reads a [ShareContent] from its native C form.
  factory ShareContent.fromNative(c.native_share_content_t raw) => ShareContent(
    text: NativeFfi.fromCString(raw.text),
    url: NativeFfi.fromCString(raw.url),
    title: NativeFfi.fromCString(raw.title),
    image: NativeFfi.retainOwned(raw.image, Image.fromHandle),
    filePaths: NativeFfi.readStringList(raw.file_paths),
    mimeType: NativeFfi.fromCString(raw.mime_type),
    parentWindow: NativeFfi.retainOwned(raw.parent_window, Window.fromHandle),
  );

  /// Allocates the C form; free it with [freeNative].
  ffi.Pointer<c.native_share_content_t> allocNative() {
    final pointer = pkg_ffi.calloc<c.native_share_content_t>();
    pointer.ref.text = text?.toNativeUtf8().cast<ffi.Char>() ?? ffi.nullptr;
    pointer.ref.url = url?.toNativeUtf8().cast<ffi.Char>() ?? ffi.nullptr;
    pointer.ref.title = title?.toNativeUtf8().cast<ffi.Char>() ?? ffi.nullptr;
    pointer.ref.image = image?.nativeHandle ?? 0;
    final filePathsItems = pkg_ffi.calloc<ffi.Pointer<ffi.Char>>(
      filePaths.length,
    );
    for (var i = 0; i < filePaths.length; ++i) {
      filePathsItems[i] = filePaths[i].toNativeUtf8().cast<ffi.Char>();
    }
    pointer.ref.file_paths.items = filePathsItems;
    pointer.ref.file_paths.count = filePaths.length;
    pointer.ref.mime_type = mimeType == null
        ? ffi.nullptr
        : mimeType!.toNativeUtf8().cast<ffi.Char>();
    pointer.ref.parent_window = parentWindow?.nativeHandle ?? 0;
    return pointer;
  }

  /// Frees a native C struct previously allocated by [allocNative].
  static void freeNative(ffi.Pointer<c.native_share_content_t> pointer) {
    if (pointer.ref.text != ffi.nullptr) {
      pkg_ffi.calloc.free(pointer.ref.text);
    }
    if (pointer.ref.url != ffi.nullptr) {
      pkg_ffi.calloc.free(pointer.ref.url);
    }
    if (pointer.ref.title != ffi.nullptr) {
      pkg_ffi.calloc.free(pointer.ref.title);
    }
    for (var i = 0; i < pointer.ref.file_paths.count; ++i) {
      pkg_ffi.calloc.free(pointer.ref.file_paths.items[i]);
    }
    pkg_ffi.calloc.free(pointer.ref.file_paths.items);
    if (pointer.ref.mime_type != ffi.nullptr) {
      pkg_ffi.calloc.free(pointer.ref.mime_type);
    }
    pkg_ffi.calloc.free(pointer);
  }
}

/// Completion payload delivered by ShareManager::Share() and ShareManager::ShareAnchored().
class ShareResult {
  /// Creates a [ShareResult] value.
  const ShareResult({
    required this.status,
    required this.chosenTarget,
    required this.errorMessage,
  });

  /// Final share outcome.
  final ShareStatus status;

  /// Target package/activity or service identifier when reported by the OS, or empty string.
  final String? chosenTarget;

  /// Diagnostic error message when status is Failed or Unsupported, or empty string.
  final String? errorMessage;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ShareResult &&
          other.status == status &&
          other.chosenTarget == chosenTarget &&
          other.errorMessage == errorMessage);

  @override
  int get hashCode => Object.hash(status, chosenTarget, errorMessage);

  @override
  String toString() =>
      'ShareResult(status: $status, chosenTarget: $chosenTarget, errorMessage: $errorMessage)';

  /// Reads a [ShareResult] from its native C form.
  factory ShareResult.fromNative(c.native_share_result_t raw) => ShareResult(
    status: ShareStatus.fromValue(raw.statusAsInt),
    chosenTarget: NativeFfi.fromCString(raw.chosen_target),
    errorMessage: NativeFfi.fromCString(raw.error_message),
  );

  /// Allocates the C form; free it with [freeNative].
  ffi.Pointer<c.native_share_result_t> allocNative() {
    final pointer = pkg_ffi.calloc<c.native_share_result_t>();
    pointer.ref.statusAsInt = status.value;
    pointer.ref.chosen_target = chosenTarget == null
        ? ffi.nullptr
        : chosenTarget!.toNativeUtf8().cast<ffi.Char>();
    pointer.ref.error_message = errorMessage == null
        ? ffi.nullptr
        : errorMessage!.toNativeUtf8().cast<ffi.Char>();
    return pointer;
  }

  /// Frees a native C struct previously allocated by [allocNative].
  static void freeNative(ffi.Pointer<c.native_share_result_t> pointer) {
    if (pointer.ref.chosen_target != ffi.nullptr) {
      pkg_ffi.calloc.free(pointer.ref.chosen_target);
    }
    if (pointer.ref.error_message != ffi.nullptr) {
      pkg_ffi.calloc.free(pointer.ref.error_message);
    }
    pkg_ffi.calloc.free(pointer);
  }
}

/// Presents the operating system's native share sheet for text, links, images, and files.
///
/// ShareManager shields callers from platform-specific share sheet pitfalls, including Android FileProvider URI authorization and cancel-detection fallback, iPad mandatory popover anchoring, and macOS coordinate-space conversion.
///
/// ```cpp
/// ShareContent content;
/// content.text = "Check out libnativeapi!";
/// content.url = "https://github.com/libnativeapi/nativeapi";
/// content.title = "libnativeapi";
/// ShareManager::GetInstance().Share(content, [](const ShareResult& result) {
///   if (result.status == ShareStatus::Completed) {
///     // Shared successfully (result.chosen_target may identify the chosen app).
///   }
/// });
/// ```
///
/// **Note:** Platform availability:
/// - macOS: ✅ Fully supported - NSSharingServicePicker anchored to the parent/key window with top-left logical coordinates converted to AppKit view coordinates.
/// - Windows: ✅ Fully supported - WinRT IDataTransferManagerInterop (GetForWindow / ShowShareUIForWindow) populating DataPackage asynchronously without blocking the STA thread.
/// - Linux: ❌ Not applicable - IsSupported() returns false; calls deliver ShareStatus::Unsupported.
/// - Android: ✅ Fully supported - Intent.ACTION_SEND / ACTION_SEND_MULTIPLE + ClipData + FLAG_GRANT_READ_URI_PERMISSION with automatic FileProvider staging under `${applicationId}.nativeapi.fileprovider`, IntentSender target tracking, and Activity.onResume cancel fallback.
/// - iOS: ✅ Fully supported - UIActivityViewController presented from the top active view controller, with mandatory popoverPresentationController anchoring on iPad (centering automatically when called without an explicit anchor rect).
/// - OpenHarmony: ✅ Fully supported - @kit.ShareKit (@hms.collaboration.systemShare) SharedData and ShareController.show() with optional 2in1/MatePad anchor rect and dismiss settlement.
/// - WebAssembly: ❌ Not applicable - IsSupported() returns false; calls deliver ShareStatus::Unsupported.
class ShareManager {
  const ShareManager._();

  /// The shared instance backed by the native singleton.
  static const ShareManager instance = ShareManager._();

  /// Checks whether the native system share sheet is supported on the current platform.
  ///
  /// Returns: true on macOS, Windows, Android, iOS, and OpenHarmony; false on Linux and WebAssembly.
  bool isSupported() {
    return c.native_share_manager_is_supported();
  }

  /// Presents the system share sheet for `content` without an explicit anchor rectangle.
  ///
  /// On platforms that require a popover anchor (such as iPadOS and macOS), the share sheet automatically centers on the resolved host window or root view without throwing.
  ///
  /// When `content` has no shareable payload (empty text, url, image, and file_paths), no system UI is presented and `callback` is invoked on the main thread with ShareStatus::Failed and a descriptive error_message.
  ///
  /// - `content`: The text, URL, image, and/or file paths to share.
  /// - `callback`: Completion invoked once on the main thread when sharing settles, or empty to ignore.
  void share(ShareContent content, void Function(ShareResult) callback) {
    final contentPointer = content.allocNative();
    final callbackCallable =
        ffi.NativeCallable<
          ffi.Void Function(
            ffi.Pointer<ffi.Void>,
            ffi.Uint64,
            ffi.Pointer<ffi.Void>,
          )
        >.listener((
          ffi.Pointer<ffi.Void> arg0,
          int delivery,
          ffi.Pointer<ffi.Void> _,
        ) {
          var accept = false;
          try {
            if (!c.native_event_delivery_is_active(delivery)) return;
            if (arg0 == ffi.nullptr) return;
            callback(
              ShareResult.fromNative(arg0.cast<c.native_share_result_t>().ref),
            );
            accept = true;
          } finally {
            c.native_event_delivery_complete(delivery, accept);
          }
        });
    c.native_share_manager_share(
      contentPointer.ref,
      callbackCallable.nativeFunction.cast(),
      NativeCallbacks.userData(callbackCallable),
      NativeCallbacks.release,
    );
    ShareContent.freeNative(contentPointer);
  }

  /// Presents the system share sheet anchored to `anchor_rect` in window logical coordinates.
  ///
  /// - `content`: The text, URL, image, and/or file paths to share.
  /// - `anchorRect`: Anchor rectangle in logical coordinates relative to the top-left corner of the host window's content area (used by iPadOS, macOS, and OpenHarmony 2in1/MatePad; ignored on platforms whose share sheet is full-screen).
  /// - `callback`: Completion invoked once on the main thread when sharing settles, or empty to ignore.
  void shareAnchored(
    ShareContent content,
    Rectangle anchorRect,
    void Function(ShareResult) callback,
  ) {
    final contentPointer = content.allocNative();
    final anchorRectPointer = anchorRect.allocNative();
    final callbackCallable =
        ffi.NativeCallable<
          ffi.Void Function(
            ffi.Pointer<ffi.Void>,
            ffi.Uint64,
            ffi.Pointer<ffi.Void>,
          )
        >.listener((
          ffi.Pointer<ffi.Void> arg0,
          int delivery,
          ffi.Pointer<ffi.Void> _,
        ) {
          var accept = false;
          try {
            if (!c.native_event_delivery_is_active(delivery)) return;
            if (arg0 == ffi.nullptr) return;
            callback(
              ShareResult.fromNative(arg0.cast<c.native_share_result_t>().ref),
            );
            accept = true;
          } finally {
            c.native_event_delivery_complete(delivery, accept);
          }
        });
    c.native_share_manager_share_anchored(
      contentPointer.ref,
      anchorRectPointer.ref,
      callbackCallable.nativeFunction.cast(),
      NativeCallbacks.userData(callbackCallable),
      NativeCallbacks.release,
    );
    ShareContent.freeNative(contentPointer);
    Rectangle.freeNative(anchorRectPointer);
  }
}
