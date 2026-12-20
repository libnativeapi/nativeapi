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
/// - WASI: ⚠️ Browser host attachment required - Plain WASI reports IsSupported() == false. When a browser host with navigator.clipboard.writeText is attached via the opt-in WASI web adapter, IsSupported() returns true and WriteAsync()/WriteTextAsync() initiate the browser write synchronously within the user gesture and report authorization once asynchronously. Synchronous Write()/WriteText() remain false on WASI.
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

  /// Asynchronously replaces the clipboard and reports completion once.
  ///
  /// Initiates the platform write synchronously so browser hosts preserve transient user activation from a click or key gesture, then invokes `callback` exactly once with true on authorization/success or false on unsupported host, invalid data, permission denial, or interruption. On desktop and mobile platforms this delegates to Write().
  ///
  /// - `data`: Content to publish.
  /// - `callback`: Completion receiving true only when the write succeeded, or empty to ignore.
  ///
  /// **See also:** Clipboard for platform availability.
  void writeAsync(ClipboardData data, void Function(bool) callback) =>
      unsupported();

  /// Asynchronously writes only plain UTF-8 text and reports completion once.
  ///
  /// - `text`: UTF-8 text.
  /// - `callback`: Completion receiving true only when the write succeeded.
  ///
  /// **See also:** WriteAsync() for user-activation and failure semantics.
  void writeTextAsync(String text, void Function(bool) callback) =>
      unsupported();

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
class ClipboardScope {
  /// Adopts a handle returned by the C API and releases it when this
  /// object becomes unreachable.
  ClipboardScope.fromHandle(this.nativeHandle);

  /// Wraps a handle owned elsewhere; releasing it stays the owner's job.
  ClipboardScope.borrowed(this.nativeHandle);

  /// The underlying handle-table entry.
  final int nativeHandle;

  /// Releases the handle now instead of at collection.
  void dispose() => unsupported();

  /// Checks if isolated/named clipboard scopes are supported on this platform.
  static bool isSupported() => unsupported();

  /// Creates a new unique isolated clipboard scope.
  ///
  /// Returns: A new scope, or nullptr if unsupported or creation failed. Never falls back to the system clipboard.
  static ClipboardScope? createUnique() => unsupported();

  /// Creates or opens a named isolated clipboard scope.
  ///
  /// - `name`: Non-empty valid UTF-8 scope name (must not name the system general clipboard).
  ///
  /// Returns: A scope handle sharing content with other handles of the same name, or nullptr if unsupported, invalid, or creation failed. Never falls back to the system clipboard.
  static ClipboardScope? fromName(String name) => unsupported();

  /// Gets the scope's name, or an empty string after Release().
  String? get name => unsupported();

  /// Checks if this scope was created via CreateUnique().
  bool get isUnique => unsupported();

  /// Checks if Release() has been called on this scope.
  bool get isReleased => unsupported();

  /// Explicitly releases this clipboard scope handle.
  ///
  /// For unique scopes, destroys the underlying backing clipboard immediately. For named scopes, detaches this handle without erasing content still held by other handles. Subsequent read/write operations fail cleanly.
  void release() => unsupported();

  /// Reads every supported format from this scope. @param callback Completion.
  void read(void Function(bool, ClipboardData) callback) => unsupported();

  /// Reads plain text from this scope; successful absence is nullopt. @param callback Completion.
  void readText(void Function(bool, String?) callback) => unsupported();

  /// Reads an HTML fragment from this scope; successful absence is nullopt. @param callback Completion.
  void readHtml(void Function(bool, String?) callback) => unsupported();

  /// Reads an RTF payload from this scope; successful absence is nullopt. @param callback Completion.
  void readRtf(void Function(bool, String?) callback) => unsupported();

  /// Reads an independent image from this scope; successful absence is nullptr. @param callback Completion.
  void readImage(void Function(bool, Image?) callback) => unsupported();

  /// Reads local file paths from this scope. @param callback Completion.
  void readFilePaths(void Function(bool, List<String>) callback) =>
      unsupported();

  /// Reads a custom/registered format from this scope encoded as Base64.
  ///
  /// - `format`: Platform format identifier.
  /// - `callback`: Completion; successful absence is nullopt.
  void readFormatBase64(String format, void Function(bool, String?) callback) =>
      unsupported();

  /// Replaces this scope's content with copies of the supplied formats.
  ///
  /// - `data`: Content; an entirely absent data package clears this scope.
  ///
  /// Returns: false if released, unsupported, invalid, or publication fails.
  bool write(ClipboardData data) => unsupported();

  /// Writes only plain text to this scope. @param text UTF-8 text. @return false on failure.
  bool writeText(String text) => unsupported();

  /// Writes only HTML to this scope. @param html UTF-8 fragment. @return false on failure.
  bool writeHtml(String html) => unsupported();

  /// Writes only RTF to this scope. @param rtf UTF-8 RTF payload. @return false on failure.
  bool writeRtf(String rtf) => unsupported();

  /// Writes only an image to this scope. @param image Image, or nullptr to clear. @return false on failure.
  bool writeImage(Image? image) => unsupported();

  /// Writes only file paths to this scope. @param file_paths Absolute paths; empty clears. @return false on failure.
  bool writeFilePaths(List<String> filePaths) => unsupported();

  /// Replaces this scope's content with raw bytes for a custom format (Base64-encoded).
  ///
  /// - `format`: Platform format identifier.
  /// - `base64Data`: Base64-encoded payload.
  ///
  /// Returns: false on failure.
  bool writeFormatBase64(String format, String base64Data) => unsupported();

  /// Clears all formats in this scope. @return false if released or on failure.
  bool clear() => unsupported();

  /// Gets this scope's monotonic change sequence number, or 0 if released.
  int get changeCount => unsupported();

  /// Checks whether this scope's current content is marked concealed or sensitive.
  bool get isConcealed => unsupported();

  /// Checks if plain text is currently available in this scope.
  bool get hasText => unsupported();

  /// Checks if HTML is currently available in this scope.
  bool get hasHtml => unsupported();

  /// Checks if RTF is currently available in this scope.
  bool get hasRtf => unsupported();

  /// Checks if an image is currently available in this scope.
  bool get hasImage => unsupported();

  /// Checks if local file paths are currently available in this scope.
  bool get hasFilePaths => unsupported();

  /// Checks if a custom/registered format is currently available in this scope.
  bool hasFormat(String format) => unsupported();

  /// Checks if change monitoring is currently active on this scope.
  bool get isMonitoring => unsupported();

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
  ListenerId addListener(FutureOr<void> Function(ClipboardEvent) callback) =>
      unsupported();

  /// Unregisters a listener. Returns false if unknown.
  bool removeListener(ListenerId listenerId) => unsupported();
}
