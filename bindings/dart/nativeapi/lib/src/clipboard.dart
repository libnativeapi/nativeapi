// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

// ignore_for_file: unused_import, unnecessary_import

import 'dart:async' hide Timer;
import 'dart:ffi' as ffi;

import 'package:cnativeapi/cnativeapi.dart' as c;
import 'package:ffi/ffi.dart' as pkg_ffi;

import 'image.dart';

import 'shared_types.dart';
import 'callbacks.dart';
import 'support.dart';

/// Copyable clipboard content. Missing fields advertise no corresponding format.
class ClipboardData {
  /// Creates a [ClipboardData] value.
  const ClipboardData({
    this.text,
    this.html,
    this.rtf,
    this.image,
    this.filePaths = const [],
    required this.isConcealed,
    required this.isLocalOnly,
  });

  /// UTF-8 plain text; nullopt differs from an empty string.
  final String? text;

  /// UTF-8 HTML fragment; plain-text fallback must be supplied explicitly.
  final String? html;

  /// UTF-8 Rich Text Format (RTF) payload; nullopt when absent.
  final String? rtf;

  /// Raster image, or nullptr when absent.
  final Image? image;

  /// Local absolute paths; an empty list advertises no files.
  final List<String> filePaths;

  /// Marks payload as sensitive (passwords/OTPs): masked in Android 13+ preview overlay, excluded from clipboard history/monitors on desktop, and restricted to local-only with a 60-second expiration on iOS.
  final bool isConcealed;

  /// Prevents cross-device Universal Clipboard / distributed pasteboard sync where supported.
  final bool isLocalOnly;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ClipboardData &&
          other.text == text &&
          other.html == html &&
          other.rtf == rtf &&
          other.image == image &&
          _listEquals(other.filePaths, filePaths) &&
          other.isConcealed == isConcealed &&
          other.isLocalOnly == isLocalOnly);

  @override
  int get hashCode => Object.hash(
    text,
    html,
    rtf,
    image,
    Object.hashAll(filePaths),
    isConcealed,
    isLocalOnly,
  );

  @override
  String toString() =>
      'ClipboardData(text: $text, html: $html, rtf: $rtf, image: $image, filePaths: $filePaths, isConcealed: $isConcealed, isLocalOnly: $isLocalOnly)';

  static bool _listEquals<T>(List<T> a, List<T> b) {
    if (a.length != b.length) return false;
    for (var i = 0; i < a.length; i++) {
      if (a[i] != b[i]) return false;
    }
    return true;
  }

  /// Reads a [ClipboardData] from its native C form.
  factory ClipboardData.fromNative(c.native_clipboard_data_t raw) =>
      ClipboardData(
        text: NativeFfi.fromCString(raw.text),
        html: NativeFfi.fromCString(raw.html),
        rtf: NativeFfi.fromCString(raw.rtf),
        image: NativeFfi.retainOwned(raw.image, Image.fromHandle),
        filePaths: NativeFfi.readStringList(raw.file_paths),
        isConcealed: raw.is_concealed,
        isLocalOnly: raw.is_local_only,
      );

  /// Allocates the C form; free it with [freeNative].
  ffi.Pointer<c.native_clipboard_data_t> allocNative() {
    final pointer = pkg_ffi.calloc<c.native_clipboard_data_t>();
    pointer.ref.text = text?.toNativeUtf8().cast<ffi.Char>() ?? ffi.nullptr;
    pointer.ref.html = html?.toNativeUtf8().cast<ffi.Char>() ?? ffi.nullptr;
    pointer.ref.rtf = rtf?.toNativeUtf8().cast<ffi.Char>() ?? ffi.nullptr;
    pointer.ref.image = image?.nativeHandle ?? 0;
    final filePathsItems = pkg_ffi.calloc<ffi.Pointer<ffi.Char>>(
      filePaths.length,
    );
    for (var i = 0; i < filePaths.length; ++i) {
      filePathsItems[i] = filePaths[i].toNativeUtf8().cast<ffi.Char>();
    }
    pointer.ref.file_paths.items = filePathsItems;
    pointer.ref.file_paths.count = filePaths.length;
    pointer.ref.is_concealed = isConcealed;
    pointer.ref.is_local_only = isLocalOnly;
    return pointer;
  }

  /// Frees a native C struct previously allocated by [allocNative].
  static void freeNative(ffi.Pointer<c.native_clipboard_data_t> pointer) {
    if (pointer.ref.text != ffi.nullptr) {
      pkg_ffi.calloc.free(pointer.ref.text);
    }
    if (pointer.ref.html != ffi.nullptr) {
      pkg_ffi.calloc.free(pointer.ref.html);
    }
    if (pointer.ref.rtf != ffi.nullptr) {
      pkg_ffi.calloc.free(pointer.ref.rtf);
    }
    for (var i = 0; i < pointer.ref.file_paths.count; ++i) {
      pkg_ffi.calloc.free(pointer.ref.file_paths.items[i]);
    }
    pkg_ffi.calloc.free(pointer.ref.file_paths.items);
    pkg_ffi.calloc.free(pointer);
  }
}

/// Base class for clipboard notifications.
sealed class ClipboardEvent {
  /// Creates a [ClipboardEvent].
  const ClipboardEvent();

  /// Reads the event out of its C form. Returns null for a variant this
  /// binding does not know about.
  static ClipboardEvent? fromNative(c.native_clipboard_event_t raw) {
    if (raw.typeAsInt ==
        c
            .native_clipboard_event_type_t
            .NATIVE_CLIPBOARD_EVENT_TYPE_CHANGED
            .value) {
      return ClipboardChangedEvent();
    }
    return null;
  }
}

/// The clipboard may have changed; read it again to obtain current content.
final class ClipboardChangedEvent extends ClipboardEvent {
  /// Creates a [ClipboardChangedEvent].
  const ClipboardChangedEvent();
}

/// Accesses the system copy/paste clipboard (not the X11 PRIMARY selection).
///
/// Desktop calls and listener registration are UI-thread only; mobile backends marshal calls to the host UI thread. Reads complete exactly once, on a later UI-loop turn, and require a running host event loop. A callback's first argument is false on access, conversion or concurrent-change failure; its second argument is then default-initialized. Missing formats are successful reads. Notifications may be coalesced and contain no clipboard content. Subscribing does not emit an initial event. Writes replace every previous format and retain copies. Native commit failures may leave the clipboard empty or partially updated.
///
/// ```cpp
/// auto& clipboard = Clipboard::GetInstance();
/// ClipboardData data;
/// data.text = "Hello";
/// data.html = "<b>Hello</b>";
/// clipboard.Write(data);
/// clipboard.ReadText([](bool success, std::optional<std::string> text) {
///   if (success && text) { }
/// });
/// ```
///
/// **Note:** Platform availability:
/// - macOS: ✅ Fully supported - NSPasteboard; changeCount sampled every 100 ms; is_concealed writes org.nspasteboard.ConcealedType / AutoGeneratedType and is_local_only restricts pasteboard contents to the current host (NSPasteboardContentsCurrentHostOnly)
/// - Windows: ✅ Fully supported - Win32 clipboard and WM_CLIPBOARDUPDATE; is_concealed writes ExcludeClipboardContentFromMonitorProcessing and CanIncludeInClipboardHistory = 0; is_local_only writes CanUploadClipboardDataToCloud = 0
/// - Linux: ⚠️ GTK 3 / GTK 4 - Access follows compositor policy; persistence is best effort; is_concealed advertises x-kde-passwordManagerHint
/// - Android: ⚠️ Host initialization required - C++/JNI ClipboardManager; zero-toast Has* / GetChangeCount() / IsConcealed() inspect getPrimaryClipDescription() only (never calls getPrimaryClip()); focused metadata polling every 100 ms; text/HTML writes need explicit text; clear requires Android 9+; API 24+/33+ supports EXTRA_IS_SENSITIVE for is_concealed; image writes encode temporary PNGs under cacheDir/nativeapi_clipboard/ published via ${applicationId}.nativeapi.fileprovider; file path publication remains unsupported
/// - iOS: ⚠️ Foreground only - UIPasteboard notifications and resume checks; reads follow system paste permission, file URLs remain subject to app sandbox access; is_concealed and is_local_only set UIPasteboardOptionLocalOnly, and is_concealed adds a 60-second UIPasteboardOptionExpirationDate
/// - OpenHarmony: ⚠️ N-API UI host initialization required - Zero-permission Has* and GetChangeCount() preflight via Pasteboard C NDK; actual Read* requires ArkUI PasteButton temporary authorization or ohos.permission.READ_PASTEBOARD; Text/HTML, independent PixelMap images, readable local file/directory URIs, local-only share option for is_local_only, and local change notifications. Foreign sandbox URIs that cannot resolve to an accessible local path are ignored. Before initialization reads fail and writes return false.
/// - WASI: ⚠️ Browser host attachment required - Plain WASI reports IsSupported() == false. When a browser host with navigator.clipboard.writeText is attached via the opt-in WASI web adapter, IsSupported() returns true and WriteAsync()/WriteTextAsync() initiate the browser write synchronously within the user gesture and report authorization once asynchronously. Synchronous Write()/WriteText() remain false on WASI.
class Clipboard {
  const Clipboard._();

  /// The shared instance backed by the native singleton.
  static const Clipboard instance = Clipboard._();

  /// Checks if the current session has a supported clipboard backend.
  bool isSupported() {
    return c.native_clipboard_is_supported();
  }

  /// Checks if the current backend can report clipboard changes.
  bool isChangeMonitoringSupported() {
    return c.native_clipboard_is_change_monitoring_supported();
  }

  /// Reads every supported format. @param callback Completion, or empty to do nothing.
  void read(void Function(bool, ClipboardData) callback) {
    final callbackCallable =
        ffi.NativeCallable<
          ffi.Void Function(
            ffi.Bool,
            ffi.Pointer<ffi.Void>,
            ffi.Uint64,
            ffi.Pointer<ffi.Void>,
          )
        >.listener((
          bool arg0,
          ffi.Pointer<ffi.Void> arg1,
          int delivery,
          ffi.Pointer<ffi.Void> _,
        ) {
          var accept = false;
          try {
            if (!c.native_event_delivery_is_active(delivery)) return;
            if (arg1 == ffi.nullptr) return;
            callback(
              arg0,
              ClipboardData.fromNative(
                arg1.cast<c.native_clipboard_data_t>().ref,
              ),
            );
            accept = true;
          } finally {
            c.native_event_delivery_complete(delivery, accept);
          }
        });
    c.native_clipboard_read(
      callbackCallable.nativeFunction.cast(),
      NativeCallbacks.userData(callbackCallable),
      NativeCallbacks.release,
    );
  }

  /// Reads plain text; successful absence is nullopt. @param callback Completion.
  void readText(void Function(bool, String?) callback) {
    final callbackCallable =
        ffi.NativeCallable<
          ffi.Void Function(
            ffi.Bool,
            ffi.Pointer<ffi.Char>,
            ffi.Uint64,
            ffi.Pointer<ffi.Void>,
          )
        >.listener((
          bool arg0,
          ffi.Pointer<ffi.Char> arg1,
          int delivery,
          ffi.Pointer<ffi.Void> _,
        ) {
          var accept = false;
          try {
            if (!c.native_event_delivery_is_active(delivery)) return;
            callback(arg0, NativeFfi.fromCString(arg1));
            accept = true;
          } finally {
            c.native_event_delivery_complete(delivery, accept);
          }
        });
    c.native_clipboard_read_text(
      callbackCallable.nativeFunction.cast(),
      NativeCallbacks.userData(callbackCallable),
      NativeCallbacks.release,
    );
  }

  /// Reads an HTML fragment; successful absence is nullopt. @param callback Completion.
  void readHtml(void Function(bool, String?) callback) {
    final callbackCallable =
        ffi.NativeCallable<
          ffi.Void Function(
            ffi.Bool,
            ffi.Pointer<ffi.Char>,
            ffi.Uint64,
            ffi.Pointer<ffi.Void>,
          )
        >.listener((
          bool arg0,
          ffi.Pointer<ffi.Char> arg1,
          int delivery,
          ffi.Pointer<ffi.Void> _,
        ) {
          var accept = false;
          try {
            if (!c.native_event_delivery_is_active(delivery)) return;
            callback(arg0, NativeFfi.fromCString(arg1));
            accept = true;
          } finally {
            c.native_event_delivery_complete(delivery, accept);
          }
        });
    c.native_clipboard_read_html(
      callbackCallable.nativeFunction.cast(),
      NativeCallbacks.userData(callbackCallable),
      NativeCallbacks.release,
    );
  }

  /// Reads an RTF payload; successful absence is nullopt. @param callback Completion.
  void readRtf(void Function(bool, String?) callback) {
    final callbackCallable =
        ffi.NativeCallable<
          ffi.Void Function(
            ffi.Bool,
            ffi.Pointer<ffi.Char>,
            ffi.Uint64,
            ffi.Pointer<ffi.Void>,
          )
        >.listener((
          bool arg0,
          ffi.Pointer<ffi.Char> arg1,
          int delivery,
          ffi.Pointer<ffi.Void> _,
        ) {
          var accept = false;
          try {
            if (!c.native_event_delivery_is_active(delivery)) return;
            callback(arg0, NativeFfi.fromCString(arg1));
            accept = true;
          } finally {
            c.native_event_delivery_complete(delivery, accept);
          }
        });
    c.native_clipboard_read_rtf(
      callbackCallable.nativeFunction.cast(),
      NativeCallbacks.userData(callbackCallable),
      NativeCallbacks.release,
    );
  }

  /// Reads an independent image; successful absence is nullptr. @param callback Completion.
  void readImage(void Function(bool, Image?) callback) {
    final callbackCallable =
        ffi.NativeCallable<
          ffi.Void Function(
            ffi.Bool,
            ffi.Uint64,
            ffi.Uint64,
            ffi.Pointer<ffi.Void>,
          )
        >.listener((
          bool arg0,
          int arg1,
          int delivery,
          ffi.Pointer<ffi.Void> _,
        ) {
          var accept = false;
          try {
            if (!c.native_event_delivery_is_active(delivery)) return;
            callback(arg0, NativeFfi.retainOwned(arg1, Image.fromHandle));
            accept = true;
          } finally {
            c.native_event_delivery_complete(delivery, accept);
          }
        });
    c.native_clipboard_read_image(
      callbackCallable.nativeFunction.cast(),
      NativeCallbacks.userData(callbackCallable),
      NativeCallbacks.release,
    );
  }

  /// Reads local paths, ignoring remote URIs. @param callback Completion.
  void readFilePaths(void Function(bool, List<String>) callback) {
    final callbackCallable =
        ffi.NativeCallable<
          ffi.Void Function(
            ffi.Bool,
            ffi.Pointer<ffi.Void>,
            ffi.Uint64,
            ffi.Pointer<ffi.Void>,
          )
        >.listener((
          bool arg0,
          ffi.Pointer<ffi.Void> arg1,
          int delivery,
          ffi.Pointer<ffi.Void> _,
        ) {
          var accept = false;
          try {
            if (!c.native_event_delivery_is_active(delivery)) return;
            if (arg1 == ffi.nullptr) return;
            callback(
              arg0,
              NativeFfi.readStringList(arg1.cast<c.native_string_list_t>().ref),
            );
            accept = true;
          } finally {
            c.native_event_delivery_complete(delivery, accept);
          }
        });
    c.native_clipboard_read_file_paths(
      callbackCallable.nativeFunction.cast(),
      NativeCallbacks.userData(callbackCallable),
      NativeCallbacks.release,
    );
  }

  /// Reads a custom/registered clipboard format encoded as Base64.
  ///
  /// - `format`: Platform format identifier (e.g. UTI on macOS, registered format name on Windows, MIME target on Linux).
  /// - `callback`: Completion; successful absence is nullopt.
  void readFormatBase64(String format, void Function(bool, String?) callback) {
    final formatNative = format.toNativeUtf8().cast<ffi.Char>();
    final callbackCallable =
        ffi.NativeCallable<
          ffi.Void Function(
            ffi.Bool,
            ffi.Pointer<ffi.Char>,
            ffi.Uint64,
            ffi.Pointer<ffi.Void>,
          )
        >.listener((
          bool arg0,
          ffi.Pointer<ffi.Char> arg1,
          int delivery,
          ffi.Pointer<ffi.Void> _,
        ) {
          var accept = false;
          try {
            if (!c.native_event_delivery_is_active(delivery)) return;
            callback(arg0, NativeFfi.fromCString(arg1));
            accept = true;
          } finally {
            c.native_event_delivery_complete(delivery, accept);
          }
        });
    c.native_clipboard_read_format_base64(
      formatNative,
      callbackCallable.nativeFunction.cast(),
      NativeCallbacks.userData(callbackCallable),
      NativeCallbacks.release,
    );
    pkg_ffi.calloc.free(formatNative);
  }

  /// Replaces the clipboard with copies of the supplied formats.
  ///
  /// - `data`: Content; an entirely absent data package clears the clipboard.
  ///
  /// Returns: false for unsupported sessions, invalid UTF-8/NUL, non-absolute paths, invalid images, or native publication failure. No rollback is promised.
  ///
  /// **See also:** Clipboard for platform availability.
  bool write(ClipboardData data) {
    if (!NativeFfi.validClipboardText(data.text) ||
        !NativeFfi.validClipboardText(data.html) ||
        !NativeFfi.validClipboardText(data.rtf) ||
        data.filePaths.any((path) => !NativeFfi.validClipboardText(path))) {
      return false;
    }
    final dataPointer = data.allocNative();
    final result = c.native_clipboard_write(dataPointer.ref);
    ClipboardData.freeNative(dataPointer);
    return result;
  }

  /// Writes only plain text. @param text UTF-8 text. @return false on failure.
  bool writeText(String text) {
    if (!NativeFfi.validClipboardText(text)) {
      return false;
    }
    final textNative = text.toNativeUtf8().cast<ffi.Char>();
    final result = c.native_clipboard_write_text(textNative);
    pkg_ffi.calloc.free(textNative);
    return result;
  }

  /// Asynchronously replaces the clipboard and reports completion once.
  ///
  /// Initiates the platform write synchronously so browser hosts preserve transient user activation from a click or key gesture, then invokes `callback` exactly once with true on authorization/success or false on unsupported host, invalid data, permission denial, or interruption. On desktop and mobile platforms this delegates to Write().
  ///
  /// - `data`: Content to publish.
  /// - `callback`: Completion receiving true only when the write succeeded, or empty to ignore.
  ///
  /// **See also:** Clipboard for platform availability.
  void writeAsync(ClipboardData data, void Function(bool) callback) {
    if (!NativeFfi.validClipboardText(data.text) ||
        !NativeFfi.validClipboardText(data.html) ||
        !NativeFfi.validClipboardText(data.rtf) ||
        data.filePaths.any((path) => !NativeFfi.validClipboardText(path))) {
      callback(false);
      return;
    }
    final dataPointer = data.allocNative();
    final callbackCallable =
        ffi.NativeCallable<
          ffi.Void Function(ffi.Bool, ffi.Pointer<ffi.Void>)
        >.listener((bool arg0, ffi.Pointer<ffi.Void> _) {
          callback(arg0);
        });
    c.native_clipboard_write_async(
      dataPointer.ref,
      callbackCallable.nativeFunction.cast(),
      NativeCallbacks.userData(callbackCallable),
      NativeCallbacks.release,
    );
    ClipboardData.freeNative(dataPointer);
  }

  /// Asynchronously writes only plain UTF-8 text and reports completion once.
  ///
  /// - `text`: UTF-8 text.
  /// - `callback`: Completion receiving true only when the write succeeded.
  ///
  /// **See also:** WriteAsync() for user-activation and failure semantics.
  void writeTextAsync(String text, void Function(bool) callback) {
    if (!NativeFfi.validClipboardText(text)) {
      callback(false);
      return;
    }
    final textNative = text.toNativeUtf8().cast<ffi.Char>();
    final callbackCallable =
        ffi.NativeCallable<
          ffi.Void Function(ffi.Bool, ffi.Pointer<ffi.Void>)
        >.listener((bool arg0, ffi.Pointer<ffi.Void> _) {
          callback(arg0);
        });
    c.native_clipboard_write_text_async(
      textNative,
      callbackCallable.nativeFunction.cast(),
      NativeCallbacks.userData(callbackCallable),
      NativeCallbacks.release,
    );
    pkg_ffi.calloc.free(textNative);
  }

  /// Writes only HTML. Android requires Write with an explicit plain-text fallback.
  ///
  /// - `html`: UTF-8 fragment. @return false on failure or unsupported HTML-only writes.
  bool writeHtml(String html) {
    if (!NativeFfi.validClipboardText(html)) {
      return false;
    }
    final htmlNative = html.toNativeUtf8().cast<ffi.Char>();
    final result = c.native_clipboard_write_html(htmlNative);
    pkg_ffi.calloc.free(htmlNative);
    return result;
  }

  /// Writes only RTF. @param rtf UTF-8 RTF payload. @return false on failure.
  bool writeRtf(String rtf) {
    if (!NativeFfi.validClipboardText(rtf)) {
      return false;
    }
    final rtfNative = rtf.toNativeUtf8().cast<ffi.Char>();
    final result = c.native_clipboard_write_rtf(rtfNative);
    pkg_ffi.calloc.free(rtfNative);
    return result;
  }

  /// Writes only an image.
  ///
  /// On Android, encodes a temporary PNG under `cacheDir/nativeapi_clipboard/` and publishes a read-only `content://` URI through `${applicationId}.nativeapi.fileprovider`.
  ///
  /// - `image`: Image, or nullptr to clear.
  ///
  /// Returns: false on failure or if the host FileProvider is not configured on Android.
  bool writeImage(Image? image) {
    return c.native_clipboard_write_image(image?.nativeHandle ?? 0);
  }

  /// Writes only paths. @param file_paths Absolute paths; empty clears. @return false on failure.
  bool writeFilePaths(List<String> filePaths) {
    if (filePaths.any((path) => !NativeFfi.validClipboardText(path))) {
      return false;
    }
    final filePathsItems = pkg_ffi.calloc<ffi.Pointer<ffi.Char>>(
      filePaths.length,
    );
    for (var i = 0; i < filePaths.length; i++) {
      filePathsItems[i] = filePaths[i].toNativeUtf8().cast<ffi.Char>();
    }
    final filePathsList = pkg_ffi.calloc<c.native_string_list_t>();
    filePathsList.ref.items = filePathsItems;
    filePathsList.ref.count = filePaths.length;
    final result = c.native_clipboard_write_file_paths(filePathsList.ref);
    for (var i = 0; i < filePaths.length; i++) {
      pkg_ffi.calloc.free(filePathsItems[i]);
    }
    pkg_ffi.calloc.free(filePathsItems);
    pkg_ffi.calloc.free(filePathsList);
    return result;
  }

  /// Replaces the clipboard with raw bytes for a custom format (Base64-encoded).
  ///
  /// - `format`: Platform format identifier.
  /// - `base64Data`: Base64-encoded payload.
  ///
  /// Returns: false on failure or unsupported platform.
  bool writeFormatBase64(String format, String base64Data) {
    if (!NativeFfi.validClipboardText(format) ||
        !NativeFfi.validClipboardText(base64Data)) {
      return false;
    }
    final formatNative = format.toNativeUtf8().cast<ffi.Char>();
    final base64DataNative = base64Data.toNativeUtf8().cast<ffi.Char>();
    final result = c.native_clipboard_write_format_base64(
      formatNative,
      base64DataNative,
    );
    pkg_ffi.calloc.free(formatNative);
    pkg_ffi.calloc.free(base64DataNative);
    return result;
  }

  /// Clears all formats, including content owned by other apps. @return false on failure.
  bool clear() {
    return c.native_clipboard_clear();
  }

  /// Gets the platform clipboard change sequence number without reading clip content.
  ///
  /// On Android (API 26+), maps `ClipDescription.getTimestamp()` to a process-local monotonic sequence without triggering clipboard-access privacy toasts. On OpenHarmony, queries `OH_Pasteboard_GetChangeCount()` without requiring `ohos.permission.READ_PASTEBOARD`.
  ///
  /// Returns: Monotonic change count on macOS, Windows, iOS, Android (API 26+), OpenHarmony, and monitored Linux sessions; 0 elsewhere.
  int getChangeCount() {
    return c.native_clipboard_get_change_count();
  }

  /// Checks whether the current clipboard content is marked concealed or sensitive.
  ///
  /// Detects password-manager concealment markers without triggering clipboard-access toasts on mobile (macOS `org.nspasteboard.ConcealedType` / `AutoGeneratedType`, Windows `ExcludeClipboardContentFromMonitorProcessing` / `CanIncludeInClipboardHistory = 0`, Linux `x-kde-passwordManagerHint`, Android API 24+/33+ `ClipDescription.EXTRA_IS_SENSITIVE`, iOS `org.nspasteboard.ConcealedType` / `AutoGeneratedType`).
  bool isConcealed() {
    return c.native_clipboard_is_concealed();
  }

  /// Checks if plain text is currently available without decoding it.
  ///
  /// On Android, inspects `getPrimaryClipDescription()` only (zero privacy toast). On OpenHarmony, performs permission-free preflight via Pasteboard C NDK; actual reads still require ArkUI `PasteButton` temporary authorization or `ohos.permission.READ_PASTEBOARD`.
  bool hasText() {
    return c.native_clipboard_has_text();
  }

  /// Checks if HTML is currently available without decoding it.
  ///
  /// **See also:** HasText() for Android zero-toast and OpenHarmony permission-free preflight notes.
  bool hasHtml() {
    return c.native_clipboard_has_html();
  }

  /// Checks if RTF is currently available without decoding it.
  ///
  /// **See also:** HasText() for Android zero-toast and OpenHarmony permission-free preflight notes.
  bool hasRtf() {
    return c.native_clipboard_has_rtf();
  }

  /// Checks if an image is currently available without decoding it.
  ///
  /// **See also:** HasText() for Android zero-toast and OpenHarmony permission-free preflight notes.
  bool hasImage() {
    return c.native_clipboard_has_image();
  }

  /// Checks if local file paths are currently available without decoding them.
  ///
  /// **See also:** HasText() for Android zero-toast and OpenHarmony permission-free preflight notes.
  bool hasFilePaths() {
    return c.native_clipboard_has_file_paths();
  }

  /// Checks if the clipboard contains at least one local file path with an image file extension without decoding image pixels.
  ///
  /// Inspects file URLs/paths only (e.g. `.png`, `.jpg`, `.jpeg`, `.webp`, `.gif`, `.bmp`, `.tif`, `.tiff`, `.heic`, `.heif`, `.ico`, `.avif`, `.svg`). Returns false when only non-image files or non-file clipboard payloads are present.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported - Inspects NSPasteboard file URLs without decoding image data
  /// - Windows: ✅ Fully supported - Inspects CF_HDROP file paths without decoding image data
  /// - Linux: ⚠️ Partial support - Inspects local GTK3 URI lists or local GTK4 file providers without decoding
  /// - Android: ❌ Not applicable - Returns false without triggering paste toasts
  /// - iOS: ❌ Not applicable - Returns false without triggering paste prompts
  /// - OpenHarmony: ❌ Not applicable - Returns false without requiring paste authorization
  bool hasImageFile() {
    return c.native_clipboard_has_image_file();
  }

  /// Checks if a custom/registered format is currently available without decoding it.
  ///
  /// **See also:** HasText() for Android zero-toast and OpenHarmony permission-free preflight notes.
  bool hasFormat(String format) {
    final formatNative = format.toNativeUtf8().cast<ffi.Char>();
    final result = c.native_clipboard_has_format(formatNative);
    pkg_ffi.calloc.free(formatNative);
    return result;
  }

  /// Checks if native change monitoring is currently active.
  bool isMonitoring() {
    return c.native_clipboard_is_monitoring();
  }

  /// Asynchronous [Future]-based version of [read].
  ///
  /// Reads every supported format. @param callback Completion, or empty to do nothing.
  Future<ClipboardData> readAsync() {
    final completer = Completer<ClipboardData>();
    read((success, value) {
      if (success) {
        completer.complete(value);
      } else {
        completer.completeError(StateError('Clipboard operation failed'));
      }
    });
    return completer.future;
  }

  /// Asynchronous [Future]-based version of [readText].
  ///
  /// Reads plain text; successful absence is nullopt. @param callback Completion.
  Future<String?> readTextAsync() {
    final completer = Completer<String?>();
    readText((success, value) {
      if (success) {
        completer.complete(value);
      } else {
        completer.completeError(StateError('Clipboard operation failed'));
      }
    });
    return completer.future;
  }

  /// Asynchronous [Future]-based version of [readHtml].
  ///
  /// Reads an HTML fragment; successful absence is nullopt. @param callback Completion.
  Future<String?> readHtmlAsync() {
    final completer = Completer<String?>();
    readHtml((success, value) {
      if (success) {
        completer.complete(value);
      } else {
        completer.completeError(StateError('Clipboard operation failed'));
      }
    });
    return completer.future;
  }

  /// Asynchronous [Future]-based version of [readRtf].
  ///
  /// Reads an RTF payload; successful absence is nullopt. @param callback Completion.
  Future<String?> readRtfAsync() {
    final completer = Completer<String?>();
    readRtf((success, value) {
      if (success) {
        completer.complete(value);
      } else {
        completer.completeError(StateError('Clipboard operation failed'));
      }
    });
    return completer.future;
  }

  /// Asynchronous [Future]-based version of [readImage].
  ///
  /// Reads an independent image; successful absence is nullptr. @param callback Completion.
  Future<Image?> readImageAsync() {
    final completer = Completer<Image?>();
    readImage((success, value) {
      if (success) {
        completer.complete(value);
      } else {
        completer.completeError(StateError('Clipboard operation failed'));
      }
    });
    return completer.future;
  }

  /// Asynchronous [Future]-based version of [readFilePaths].
  ///
  /// Reads local paths, ignoring remote URIs. @param callback Completion.
  Future<List<String>> readFilePathsAsync() {
    final completer = Completer<List<String>>();
    readFilePaths((success, value) {
      if (success) {
        completer.complete(value);
      } else {
        completer.completeError(StateError('Clipboard operation failed'));
      }
    });
    return completer.future;
  }

  /// Registers [callback] for every `ClipboardEvent` this `Clipboard` emits.
  ///
  /// Delivered on the registering isolate, including events from native UI threads.
  /// The callback may return a Future; borrowed handles stay valid until it completes.
  /// Events queued before removal are skipped if their callback has not started.
  ListenerId addListener(FutureOr<void> Function(ClipboardEvent) callback) {
    final callable =
        ffi.NativeCallable<
          ffi.Void Function(
            ffi.Pointer<ffi.Void>,
            ffi.Uint64,
            ffi.Pointer<ffi.Void>,
          )
        >.listener((
          ffi.Pointer<ffi.Void> event,
          int delivery,
          ffi.Pointer<ffi.Void> _,
        ) {
          unawaited(
            NativeCallbacks.deliverEvent(
              delivery,
              () => event == ffi.nullptr
                  ? null
                  : ClipboardEvent.fromNative(
                      event.cast<c.native_clipboard_event_t>().ref,
                    ),
              callback,
            ),
          );
        });
    return c.native_clipboard_add_listener_async(
      callable.nativeFunction.cast(),
      NativeCallbacks.userData(callable),
      NativeCallbacks.release,
    );
  }

  /// Unregisters a listener. Returns false if unknown.
  bool removeListener(ListenerId listenerId) =>
      c.native_clipboard_remove_listener(listenerId);
}

/// An isolated or named clipboard scope independent of the system clipboard.
///
/// ClipboardScope provides a separate clipboard namespace for testing copy/paste workflows or holding temporary in-app clipboard content without overwriting the user's system clipboard or changing its change count.
///
/// Two creation modes are supported:
/// - CreateUnique(): creates a fresh, private clipboard scope. Calling Release() or destroying the scope releases its backing store.
/// - FromName(name): creates or opens a named clipboard scope. Instances opened with the same name share content and change counts until cleared or until all holders release the scope (on macOS, the named NSPasteboard persists in the pasteboard server until cleared or released; on Windows and Linux, the process-local store lives while at least one handle remains active).
///
/// When isolated clipboards are not supported on the current platform, IsSupported() returns false and CreateUnique() / FromName() return nullptr rather than falling back to the system clipboard.
///
/// ```cpp
/// if (ClipboardScope::IsSupported()) {
///   auto scope = ClipboardScope::CreateUnique();
///   if (scope) {
///     scope->WriteText("Isolated text");
///     scope->ReadText([](bool ok, std::optional<std::string> text) {
///       if (ok && text) { }
///     });
///     scope->Release();
///   }
/// }
/// ```
///
/// **Note:** Platform availability:
/// - macOS: ✅ Fully supported - Independent NSPasteboard via pasteboardWithUniqueName / pasteboardWithName:
/// - Windows: ⚠️ In-process isolated store - Process-local named/unique clipboard independent of the Win32 system clipboard
/// - Linux: ⚠️ In-process isolated store - Process-local named/unique clipboard independent of the GTK/Wayland system clipboard
/// - Android: ❌ Not applicable - IsSupported() returns false; factory methods return nullptr
/// - iOS: ❌ Not applicable - IsSupported() returns false; factory methods return nullptr
/// - OpenHarmony: ❌ Not applicable - IsSupported() returns false; factory methods return nullptr
class ClipboardScope extends NativeHandle {
  /// Adopts a handle returned by the C API and releases it when this
  /// object becomes unreachable.
  ClipboardScope.fromHandle(int nativeHandle)
    : super.fromHandle(nativeHandle, c.native_clipboard_scope_free);

  /// Wraps a handle owned elsewhere; releasing it stays the owner's job.
  ClipboardScope.borrowed(super.nativeHandle) : super.borrowed();

  /// Checks if isolated/named clipboard scopes are supported on this platform.
  static bool isSupported() {
    return c.native_clipboard_scope_is_supported();
  }

  /// Creates a new unique isolated clipboard scope.
  ///
  /// Returns: A new scope, or nullptr if unsupported or creation failed. Never falls back to the system clipboard.
  static ClipboardScope? createUnique() {
    final handle = c.native_clipboard_scope_create_unique();
    if (handle == 0) return null;
    return ClipboardScope.fromHandle(handle);
  }

  /// Creates or opens a named isolated clipboard scope.
  ///
  /// - `name`: Non-empty valid UTF-8 scope name (must not name the system general clipboard).
  ///
  /// Returns: A scope handle sharing content with other handles of the same name, or nullptr if unsupported, invalid, or creation failed. Never falls back to the system clipboard.
  static ClipboardScope? fromName(String name) {
    final nameNative = name.toNativeUtf8().cast<ffi.Char>();
    final handle = c.native_clipboard_scope_from_name(nameNative);
    pkg_ffi.calloc.free(nameNative);
    if (handle == 0) return null;
    return ClipboardScope.fromHandle(handle);
  }

  /// Gets the scope's name, or an empty string after Release().
  String? get name {
    final resultPointer = c.native_clipboard_scope_get_name(nativeHandle);
    return NativeFfi.consumeCString(resultPointer);
  }

  /// Checks if this scope was created via CreateUnique().
  bool get isUnique {
    return c.native_clipboard_scope_is_unique(nativeHandle);
  }

  /// Checks if Release() has been called on this scope.
  bool get isReleased {
    return c.native_clipboard_scope_is_released(nativeHandle);
  }

  /// Explicitly releases this clipboard scope handle.
  ///
  /// For unique scopes, destroys the underlying backing clipboard immediately. For named scopes, detaches this handle without erasing content still held by other handles. Subsequent read/write operations fail cleanly.
  void release() {
    c.native_clipboard_scope_release(nativeHandle);
  }

  /// Reads every supported format from this scope. @param callback Completion.
  void read(void Function(bool, ClipboardData) callback) {
    final callbackCallable =
        ffi.NativeCallable<
          ffi.Void Function(
            ffi.Bool,
            ffi.Pointer<ffi.Void>,
            ffi.Uint64,
            ffi.Pointer<ffi.Void>,
          )
        >.listener((
          bool arg0,
          ffi.Pointer<ffi.Void> arg1,
          int delivery,
          ffi.Pointer<ffi.Void> _,
        ) {
          var accept = false;
          try {
            if (!c.native_event_delivery_is_active(delivery)) return;
            if (arg1 == ffi.nullptr) return;
            callback(
              arg0,
              ClipboardData.fromNative(
                arg1.cast<c.native_clipboard_data_t>().ref,
              ),
            );
            accept = true;
          } finally {
            c.native_event_delivery_complete(delivery, accept);
          }
        });
    c.native_clipboard_scope_read(
      nativeHandle,
      callbackCallable.nativeFunction.cast(),
      NativeCallbacks.userData(callbackCallable),
      NativeCallbacks.release,
    );
  }

  /// Reads plain text from this scope; successful absence is nullopt. @param callback Completion.
  void readText(void Function(bool, String?) callback) {
    final callbackCallable =
        ffi.NativeCallable<
          ffi.Void Function(
            ffi.Bool,
            ffi.Pointer<ffi.Char>,
            ffi.Uint64,
            ffi.Pointer<ffi.Void>,
          )
        >.listener((
          bool arg0,
          ffi.Pointer<ffi.Char> arg1,
          int delivery,
          ffi.Pointer<ffi.Void> _,
        ) {
          var accept = false;
          try {
            if (!c.native_event_delivery_is_active(delivery)) return;
            callback(arg0, NativeFfi.fromCString(arg1));
            accept = true;
          } finally {
            c.native_event_delivery_complete(delivery, accept);
          }
        });
    c.native_clipboard_scope_read_text(
      nativeHandle,
      callbackCallable.nativeFunction.cast(),
      NativeCallbacks.userData(callbackCallable),
      NativeCallbacks.release,
    );
  }

  /// Reads an HTML fragment from this scope; successful absence is nullopt. @param callback Completion.
  void readHtml(void Function(bool, String?) callback) {
    final callbackCallable =
        ffi.NativeCallable<
          ffi.Void Function(
            ffi.Bool,
            ffi.Pointer<ffi.Char>,
            ffi.Uint64,
            ffi.Pointer<ffi.Void>,
          )
        >.listener((
          bool arg0,
          ffi.Pointer<ffi.Char> arg1,
          int delivery,
          ffi.Pointer<ffi.Void> _,
        ) {
          var accept = false;
          try {
            if (!c.native_event_delivery_is_active(delivery)) return;
            callback(arg0, NativeFfi.fromCString(arg1));
            accept = true;
          } finally {
            c.native_event_delivery_complete(delivery, accept);
          }
        });
    c.native_clipboard_scope_read_html(
      nativeHandle,
      callbackCallable.nativeFunction.cast(),
      NativeCallbacks.userData(callbackCallable),
      NativeCallbacks.release,
    );
  }

  /// Reads an RTF payload from this scope; successful absence is nullopt. @param callback Completion.
  void readRtf(void Function(bool, String?) callback) {
    final callbackCallable =
        ffi.NativeCallable<
          ffi.Void Function(
            ffi.Bool,
            ffi.Pointer<ffi.Char>,
            ffi.Uint64,
            ffi.Pointer<ffi.Void>,
          )
        >.listener((
          bool arg0,
          ffi.Pointer<ffi.Char> arg1,
          int delivery,
          ffi.Pointer<ffi.Void> _,
        ) {
          var accept = false;
          try {
            if (!c.native_event_delivery_is_active(delivery)) return;
            callback(arg0, NativeFfi.fromCString(arg1));
            accept = true;
          } finally {
            c.native_event_delivery_complete(delivery, accept);
          }
        });
    c.native_clipboard_scope_read_rtf(
      nativeHandle,
      callbackCallable.nativeFunction.cast(),
      NativeCallbacks.userData(callbackCallable),
      NativeCallbacks.release,
    );
  }

  /// Reads an independent image from this scope; successful absence is nullptr. @param callback Completion.
  void readImage(void Function(bool, Image?) callback) {
    final callbackCallable =
        ffi.NativeCallable<
          ffi.Void Function(
            ffi.Bool,
            ffi.Uint64,
            ffi.Uint64,
            ffi.Pointer<ffi.Void>,
          )
        >.listener((
          bool arg0,
          int arg1,
          int delivery,
          ffi.Pointer<ffi.Void> _,
        ) {
          var accept = false;
          try {
            if (!c.native_event_delivery_is_active(delivery)) return;
            callback(arg0, NativeFfi.retainOwned(arg1, Image.fromHandle));
            accept = true;
          } finally {
            c.native_event_delivery_complete(delivery, accept);
          }
        });
    c.native_clipboard_scope_read_image(
      nativeHandle,
      callbackCallable.nativeFunction.cast(),
      NativeCallbacks.userData(callbackCallable),
      NativeCallbacks.release,
    );
  }

  /// Reads local file paths from this scope. @param callback Completion.
  void readFilePaths(void Function(bool, List<String>) callback) {
    final callbackCallable =
        ffi.NativeCallable<
          ffi.Void Function(
            ffi.Bool,
            ffi.Pointer<ffi.Void>,
            ffi.Uint64,
            ffi.Pointer<ffi.Void>,
          )
        >.listener((
          bool arg0,
          ffi.Pointer<ffi.Void> arg1,
          int delivery,
          ffi.Pointer<ffi.Void> _,
        ) {
          var accept = false;
          try {
            if (!c.native_event_delivery_is_active(delivery)) return;
            if (arg1 == ffi.nullptr) return;
            callback(
              arg0,
              NativeFfi.readStringList(arg1.cast<c.native_string_list_t>().ref),
            );
            accept = true;
          } finally {
            c.native_event_delivery_complete(delivery, accept);
          }
        });
    c.native_clipboard_scope_read_file_paths(
      nativeHandle,
      callbackCallable.nativeFunction.cast(),
      NativeCallbacks.userData(callbackCallable),
      NativeCallbacks.release,
    );
  }

  /// Reads a custom/registered format from this scope encoded as Base64.
  ///
  /// - `format`: Platform format identifier.
  /// - `callback`: Completion; successful absence is nullopt.
  void readFormatBase64(String format, void Function(bool, String?) callback) {
    final formatNative = format.toNativeUtf8().cast<ffi.Char>();
    final callbackCallable =
        ffi.NativeCallable<
          ffi.Void Function(
            ffi.Bool,
            ffi.Pointer<ffi.Char>,
            ffi.Uint64,
            ffi.Pointer<ffi.Void>,
          )
        >.listener((
          bool arg0,
          ffi.Pointer<ffi.Char> arg1,
          int delivery,
          ffi.Pointer<ffi.Void> _,
        ) {
          var accept = false;
          try {
            if (!c.native_event_delivery_is_active(delivery)) return;
            callback(arg0, NativeFfi.fromCString(arg1));
            accept = true;
          } finally {
            c.native_event_delivery_complete(delivery, accept);
          }
        });
    c.native_clipboard_scope_read_format_base64(
      nativeHandle,
      formatNative,
      callbackCallable.nativeFunction.cast(),
      NativeCallbacks.userData(callbackCallable),
      NativeCallbacks.release,
    );
    pkg_ffi.calloc.free(formatNative);
  }

  /// Replaces this scope's content with copies of the supplied formats.
  ///
  /// - `data`: Content; an entirely absent data package clears this scope.
  ///
  /// Returns: false if released, unsupported, invalid, or publication fails.
  bool write(ClipboardData data) {
    if (!NativeFfi.validClipboardText(data.text) ||
        !NativeFfi.validClipboardText(data.html) ||
        !NativeFfi.validClipboardText(data.rtf) ||
        data.filePaths.any((path) => !NativeFfi.validClipboardText(path))) {
      return false;
    }
    final dataPointer = data.allocNative();
    final result = c.native_clipboard_scope_write(
      nativeHandle,
      dataPointer.ref,
    );
    ClipboardData.freeNative(dataPointer);
    return result;
  }

  /// Writes only plain text to this scope. @param text UTF-8 text. @return false on failure.
  bool writeText(String text) {
    if (!NativeFfi.validClipboardText(text)) {
      return false;
    }
    final textNative = text.toNativeUtf8().cast<ffi.Char>();
    final result = c.native_clipboard_scope_write_text(
      nativeHandle,
      textNative,
    );
    pkg_ffi.calloc.free(textNative);
    return result;
  }

  /// Writes only HTML to this scope. @param html UTF-8 fragment. @return false on failure.
  bool writeHtml(String html) {
    if (!NativeFfi.validClipboardText(html)) {
      return false;
    }
    final htmlNative = html.toNativeUtf8().cast<ffi.Char>();
    final result = c.native_clipboard_scope_write_html(
      nativeHandle,
      htmlNative,
    );
    pkg_ffi.calloc.free(htmlNative);
    return result;
  }

  /// Writes only RTF to this scope. @param rtf UTF-8 RTF payload. @return false on failure.
  bool writeRtf(String rtf) {
    if (!NativeFfi.validClipboardText(rtf)) {
      return false;
    }
    final rtfNative = rtf.toNativeUtf8().cast<ffi.Char>();
    final result = c.native_clipboard_scope_write_rtf(nativeHandle, rtfNative);
    pkg_ffi.calloc.free(rtfNative);
    return result;
  }

  /// Writes only an image to this scope. @param image Image, or nullptr to clear. @return false on failure.
  bool writeImage(Image? image) {
    return c.native_clipboard_scope_write_image(
      nativeHandle,
      image?.nativeHandle ?? 0,
    );
  }

  /// Writes only file paths to this scope. @param file_paths Absolute paths; empty clears. @return false on failure.
  bool writeFilePaths(List<String> filePaths) {
    if (filePaths.any((path) => !NativeFfi.validClipboardText(path))) {
      return false;
    }
    final filePathsItems = pkg_ffi.calloc<ffi.Pointer<ffi.Char>>(
      filePaths.length,
    );
    for (var i = 0; i < filePaths.length; i++) {
      filePathsItems[i] = filePaths[i].toNativeUtf8().cast<ffi.Char>();
    }
    final filePathsList = pkg_ffi.calloc<c.native_string_list_t>();
    filePathsList.ref.items = filePathsItems;
    filePathsList.ref.count = filePaths.length;
    final result = c.native_clipboard_scope_write_file_paths(
      nativeHandle,
      filePathsList.ref,
    );
    for (var i = 0; i < filePaths.length; i++) {
      pkg_ffi.calloc.free(filePathsItems[i]);
    }
    pkg_ffi.calloc.free(filePathsItems);
    pkg_ffi.calloc.free(filePathsList);
    return result;
  }

  /// Replaces this scope's content with raw bytes for a custom format (Base64-encoded).
  ///
  /// - `format`: Platform format identifier.
  /// - `base64Data`: Base64-encoded payload.
  ///
  /// Returns: false on failure.
  bool writeFormatBase64(String format, String base64Data) {
    if (!NativeFfi.validClipboardText(format) ||
        !NativeFfi.validClipboardText(base64Data)) {
      return false;
    }
    final formatNative = format.toNativeUtf8().cast<ffi.Char>();
    final base64DataNative = base64Data.toNativeUtf8().cast<ffi.Char>();
    final result = c.native_clipboard_scope_write_format_base64(
      nativeHandle,
      formatNative,
      base64DataNative,
    );
    pkg_ffi.calloc.free(formatNative);
    pkg_ffi.calloc.free(base64DataNative);
    return result;
  }

  /// Clears all formats in this scope. @return false if released or on failure.
  bool clear() {
    return c.native_clipboard_scope_clear(nativeHandle);
  }

  /// Gets this scope's monotonic change sequence number, or 0 if released.
  int get changeCount {
    return c.native_clipboard_scope_get_change_count(nativeHandle);
  }

  /// Checks whether this scope's current content is marked concealed or sensitive.
  bool get isConcealed {
    return c.native_clipboard_scope_is_concealed(nativeHandle);
  }

  /// Checks if plain text is currently available in this scope.
  bool get hasText {
    return c.native_clipboard_scope_has_text(nativeHandle);
  }

  /// Checks if HTML is currently available in this scope.
  bool get hasHtml {
    return c.native_clipboard_scope_has_html(nativeHandle);
  }

  /// Checks if RTF is currently available in this scope.
  bool get hasRtf {
    return c.native_clipboard_scope_has_rtf(nativeHandle);
  }

  /// Checks if an image is currently available in this scope.
  bool get hasImage {
    return c.native_clipboard_scope_has_image(nativeHandle);
  }

  /// Checks if local file paths are currently available in this scope.
  bool get hasFilePaths {
    return c.native_clipboard_scope_has_file_paths(nativeHandle);
  }

  /// Checks if this scope contains at least one local file path with an image extension.
  bool get hasImageFile {
    return c.native_clipboard_scope_has_image_file(nativeHandle);
  }

  /// Checks if a custom/registered format is currently available in this scope.
  bool hasFormat(String format) {
    final formatNative = format.toNativeUtf8().cast<ffi.Char>();
    final result = c.native_clipboard_scope_has_format(
      nativeHandle,
      formatNative,
    );
    pkg_ffi.calloc.free(formatNative);
    return result;
  }

  /// Checks if change monitoring is currently active on this scope.
  bool get isMonitoring {
    return c.native_clipboard_scope_is_monitoring(nativeHandle);
  }

  /// Asynchronous [Future]-based version of [read].
  ///
  /// Reads every supported format from this scope. @param callback Completion.
  Future<ClipboardData> readAsync() {
    final completer = Completer<ClipboardData>();
    read((success, value) {
      if (success) {
        completer.complete(value);
      } else {
        completer.completeError(StateError('Clipboard operation failed'));
      }
    });
    return completer.future;
  }

  /// Asynchronous [Future]-based version of [readText].
  ///
  /// Reads plain text from this scope; successful absence is nullopt. @param callback Completion.
  Future<String?> readTextAsync() {
    final completer = Completer<String?>();
    readText((success, value) {
      if (success) {
        completer.complete(value);
      } else {
        completer.completeError(StateError('Clipboard operation failed'));
      }
    });
    return completer.future;
  }

  /// Asynchronous [Future]-based version of [readHtml].
  ///
  /// Reads an HTML fragment from this scope; successful absence is nullopt. @param callback Completion.
  Future<String?> readHtmlAsync() {
    final completer = Completer<String?>();
    readHtml((success, value) {
      if (success) {
        completer.complete(value);
      } else {
        completer.completeError(StateError('Clipboard operation failed'));
      }
    });
    return completer.future;
  }

  /// Asynchronous [Future]-based version of [readRtf].
  ///
  /// Reads an RTF payload from this scope; successful absence is nullopt. @param callback Completion.
  Future<String?> readRtfAsync() {
    final completer = Completer<String?>();
    readRtf((success, value) {
      if (success) {
        completer.complete(value);
      } else {
        completer.completeError(StateError('Clipboard operation failed'));
      }
    });
    return completer.future;
  }

  /// Asynchronous [Future]-based version of [readImage].
  ///
  /// Reads an independent image from this scope; successful absence is nullptr. @param callback Completion.
  Future<Image?> readImageAsync() {
    final completer = Completer<Image?>();
    readImage((success, value) {
      if (success) {
        completer.complete(value);
      } else {
        completer.completeError(StateError('Clipboard operation failed'));
      }
    });
    return completer.future;
  }

  /// Asynchronous [Future]-based version of [readFilePaths].
  ///
  /// Reads local file paths from this scope. @param callback Completion.
  Future<List<String>> readFilePathsAsync() {
    final completer = Completer<List<String>>();
    readFilePaths((success, value) {
      if (success) {
        completer.complete(value);
      } else {
        completer.completeError(StateError('Clipboard operation failed'));
      }
    });
    return completer.future;
  }

  /// Registers [callback] for every `ClipboardEvent` this `ClipboardScope` emits.
  ///
  /// Delivered on the registering isolate, including events from native UI threads.
  /// The callback may return a Future; borrowed handles stay valid until it completes.
  /// Events queued before removal are skipped if their callback has not started.
  ListenerId addListener(FutureOr<void> Function(ClipboardEvent) callback) {
    final callable =
        ffi.NativeCallable<
          ffi.Void Function(
            ffi.Pointer<ffi.Void>,
            ffi.Uint64,
            ffi.Pointer<ffi.Void>,
          )
        >.listener((
          ffi.Pointer<ffi.Void> event,
          int delivery,
          ffi.Pointer<ffi.Void> _,
        ) {
          unawaited(
            NativeCallbacks.deliverEvent(
              delivery,
              () => event == ffi.nullptr
                  ? null
                  : ClipboardEvent.fromNative(
                      event.cast<c.native_clipboard_event_t>().ref,
                    ),
              callback,
            ),
          );
        });
    return c.native_clipboard_scope_add_listener_async(
      nativeHandle,
      callable.nativeFunction.cast(),
      NativeCallbacks.userData(callable),
      NativeCallbacks.release,
    );
  }

  /// Unregisters a listener. Returns false if unknown.
  bool removeListener(ListenerId listenerId) =>
      c.native_clipboard_scope_remove_listener(nativeHandle, listenerId);
}
