// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

// ignore_for_file: unused_import, unnecessary_import

import 'dart:async';

import 'image.dart';
import 'support.dart';
import 'unsupported.dart';

/// Copyable clipboard content. Missing fields advertise no corresponding format.
class ClipboardData {
  /// Creates a [ClipboardData] value.
  const ClipboardData({
    this.text,
    this.html,
    this.rtf,
    this.image,
    this.filePaths = const [],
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

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ClipboardData &&
          other.text == text &&
          other.html == html &&
          other.rtf == rtf &&
          other.image == image &&
          _listEquals(other.filePaths, filePaths));

  @override
  int get hashCode =>
      Object.hash(text, html, rtf, image, Object.hashAll(filePaths));

  @override
  String toString() =>
      'ClipboardData(text: $text, html: $html, rtf: $rtf, image: $image, filePaths: $filePaths)';

  static bool _listEquals<T>(List<T> a, List<T> b) {
    if (a.length != b.length) return false;
    for (var i = 0; i < a.length; i++) {
      if (a[i] != b[i]) return false;
    }
    return true;
  }
}

/// Base class for clipboard notifications.
sealed class ClipboardEvent {
  /// Creates a [ClipboardEvent].
  const ClipboardEvent();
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
/// - macOS: ✅ Fully supported - NSPasteboard; changeCount sampled every 100 ms
/// - Windows: ✅ Fully supported - Win32 clipboard and WM_CLIPBOARDUPDATE
/// - Linux: ⚠️ GTK 3 - Access follows compositor policy; persistence is best effort
/// - Android: ⚠️ NativeActivity host initialization required - C++/JNI ClipboardManager; focused metadata polling every 100 ms, including focus restoration; text/HTML writes need explicit text, clear requires Android 9+; image/file publication is unsupported
/// - iOS: ⚠️ Foreground only - UIPasteboard notifications and resume checks; reads follow system paste permission, file URLs remain subject to app sandbox access
/// - OpenHarmony: ⚠️ N-API UI host initialization required - Text/HTML, independent PixelMap images, readable local file/directory URIs and local change notifications; reads follow READ_PASTEBOARD permission policy. Foreign sandbox URIs that cannot resolve to an accessible local path are ignored. File conversion/validation completes before publication. Before initialization reads fail and writes return false.
class Clipboard {
  const Clipboard._();

  /// The shared instance backed by the native singleton.
  static const Clipboard instance = Clipboard._();

  /// Checks if the current session has a supported clipboard backend.
  bool isSupported() => unsupported();

  /// Checks if the current backend can report clipboard changes.
  bool isChangeMonitoringSupported() => unsupported();

  /// Reads every supported format. @param callback Completion, or empty to do nothing.
  void read(void Function(bool, ClipboardData) callback) => unsupported();

  /// Reads plain text; successful absence is nullopt. @param callback Completion.
  void readText(void Function(bool, String?) callback) => unsupported();

  /// Reads an HTML fragment; successful absence is nullopt. @param callback Completion.
  void readHtml(void Function(bool, String?) callback) => unsupported();

  /// Reads an RTF payload; successful absence is nullopt. @param callback Completion.
  void readRtf(void Function(bool, String?) callback) => unsupported();

  /// Reads an independent image; successful absence is nullptr. @param callback Completion.
  void readImage(void Function(bool, Image?) callback) => unsupported();

  /// Reads local paths, ignoring remote URIs. @param callback Completion.
  void readFilePaths(void Function(bool, List<String>) callback) =>
      unsupported();

  /// Reads a custom/registered clipboard format encoded as Base64.
  ///
  /// - `format`: Platform format identifier (e.g. UTI on macOS, registered format name on Windows, MIME target on Linux).
  /// - `callback`: Completion; successful absence is nullopt.
  void readFormatBase64(String format, void Function(bool, String?) callback) =>
      unsupported();

  /// Replaces the clipboard with copies of the supplied formats.
  ///
  /// - `data`: Content; an entirely absent data package clears the clipboard.
  ///
  /// Returns: false for unsupported sessions, invalid UTF-8/NUL, non-absolute paths, invalid images, or native publication failure. No rollback is promised.
  ///
  /// **See also:** Clipboard for platform availability.
  bool write(ClipboardData data) => unsupported();

  /// Writes only plain text. @param text UTF-8 text. @return false on failure.
  bool writeText(String text) => unsupported();

  /// Writes only HTML. Android requires Write with an explicit plain-text fallback.
  ///
  /// - `html`: UTF-8 fragment. @return false on failure or unsupported HTML-only writes.
  bool writeHtml(String html) => unsupported();

  /// Writes only RTF. @param rtf UTF-8 RTF payload. @return false on failure.
  bool writeRtf(String rtf) => unsupported();

  /// Writes only an image. @param image Image, or nullptr to clear. @return false on failure.
  bool writeImage(Image? image) => unsupported();

  /// Writes only paths. @param file_paths Absolute paths; empty clears. @return false on failure.
  bool writeFilePaths(List<String> filePaths) => unsupported();

  /// Replaces the clipboard with raw bytes for a custom format (Base64-encoded).
  ///
  /// - `format`: Platform format identifier.
  /// - `base64Data`: Base64-encoded payload.
  ///
  /// Returns: false on failure or unsupported platform.
  bool writeFormatBase64(String format, String base64Data) => unsupported();

  /// Clears all formats, including content owned by other apps. @return false on failure.
  bool clear() => unsupported();

  /// Gets the platform clipboard change sequence number.
  ///
  /// Returns: Monotonic change count on macOS, Windows and iOS; best-effort or 0 elsewhere.
  int getChangeCount() => unsupported();

  /// Checks whether the current clipboard content is marked concealed or sensitive.
  ///
  /// Detects password-manager concealment markers (macOS org.nspasteboard.ConcealedType / AutoGeneratedType, Windows ExcludeClipboardContentFromMonitorProcessing / CanIncludeInClipboardHistory = 0).
  bool isConcealed() => unsupported();

  /// Checks if plain text is currently available without decoding it.
  bool hasText() => unsupported();

  /// Checks if HTML is currently available without decoding it.
  bool hasHtml() => unsupported();

  /// Checks if RTF is currently available without decoding it.
  bool hasRtf() => unsupported();

  /// Checks if an image is currently available without decoding it.
  bool hasImage() => unsupported();

  /// Checks if local file paths are currently available without decoding them.
  bool hasFilePaths() => unsupported();

  /// Checks if a custom/registered format is currently available.
  bool hasFormat(String format) => unsupported();

  /// Checks if native change monitoring is currently active.
  bool isMonitoring() => unsupported();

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
  ListenerId addListener(FutureOr<void> Function(ClipboardEvent) callback) =>
      unsupported();

  /// Unregisters a listener. Returns false if unknown.
  bool removeListener(ListenerId listenerId) => unsupported();
}
