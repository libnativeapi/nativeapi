// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

// ignore_for_file: unused_import, unnecessary_import

import 'dart:async' hide Timer;
import 'dart:typed_data';

import '../shared_types.dart';
import '../support.dart';
import 'unsupported.dart';

export '../shared_types.dart';
export '../support.dart';

class ClipboardData {
  const ClipboardData({
    this.text,
    this.html,
    this.rtf,
    this.image,
    this.filePaths = const [],
    required this.isConcealed,
    required this.isLocalOnly,
  });

  final String? text;
  final String? html;
  final String? rtf;
  final Image? image;
  final List<String> filePaths;
  final bool isConcealed;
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
}

sealed class ClipboardEvent {
  const ClipboardEvent();
}

final class ClipboardChangedEvent extends ClipboardEvent {
  const ClipboardChangedEvent();
}

class Clipboard {
  const Clipboard._();
  static const Clipboard instance = Clipboard._();
  bool isSupported() => unsupported();
  bool isChangeMonitoringSupported() => unsupported();
  void read(void Function(bool, ClipboardData) callback) => unsupported();
  void readText(void Function(bool, String?) callback) => unsupported();
  void readHtml(void Function(bool, String?) callback) => unsupported();
  void readRtf(void Function(bool, String?) callback) => unsupported();
  void readImage(void Function(bool, Image?) callback) => unsupported();
  void readFilePaths(void Function(bool, List<String>) callback) =>
      unsupported();
  void readFormatBase64(String format, void Function(bool, String?) callback) =>
      unsupported();
  bool write(ClipboardData data) => unsupported();
  bool writeText(String text) => unsupported();
  void writeAsync(ClipboardData data, void Function(bool) callback) =>
      unsupported();
  void writeTextAsync(String text, void Function(bool) callback) =>
      unsupported();
  bool writeHtml(String html) => unsupported();
  bool writeRtf(String rtf) => unsupported();
  bool writeImage(Image? image) => unsupported();
  bool writeFilePaths(List<String> filePaths) => unsupported();
  bool writeFormatBase64(String format, String base64Data) => unsupported();
  bool clear() => unsupported();
  int getChangeCount() => unsupported();
  bool isConcealed() => unsupported();
  bool hasText() => unsupported();
  bool hasHtml() => unsupported();
  bool hasRtf() => unsupported();
  bool hasImage() => unsupported();
  bool hasFilePaths() => unsupported();
  bool hasImageFile() => unsupported();
  bool hasFormat(String format) => unsupported();
  bool isMonitoring() => unsupported();
  Future<ClipboardData> readAsync() => unsupported();
  Future<String?> readTextAsync() => unsupported();
  Future<String?> readHtmlAsync() => unsupported();
  Future<String?> readRtfAsync() => unsupported();
  Future<Image?> readImageAsync() => unsupported();
  Future<List<String>> readFilePathsAsync() => unsupported();
  ListenerId addListener(FutureOr<void> Function(ClipboardEvent) callback) =>
      unsupported();
  bool removeListener(ListenerId listenerId) => unsupported();
}

class ClipboardScope {
  ClipboardScope.fromHandle(this.nativeHandle);
  ClipboardScope.borrowed(this.nativeHandle);
  final int nativeHandle;
  void dispose() => unsupported();
  static bool isSupported() => unsupported();
  static ClipboardScope? createUnique() => unsupported();
  static ClipboardScope? fromName(String name) => unsupported();
  String? get name => unsupported();
  bool get isUnique => unsupported();
  bool get isReleased => unsupported();
  void release() => unsupported();
  void read(void Function(bool, ClipboardData) callback) => unsupported();
  void readText(void Function(bool, String?) callback) => unsupported();
  void readHtml(void Function(bool, String?) callback) => unsupported();
  void readRtf(void Function(bool, String?) callback) => unsupported();
  void readImage(void Function(bool, Image?) callback) => unsupported();
  void readFilePaths(void Function(bool, List<String>) callback) =>
      unsupported();
  void readFormatBase64(String format, void Function(bool, String?) callback) =>
      unsupported();
  bool write(ClipboardData data) => unsupported();
  bool writeText(String text) => unsupported();
  bool writeHtml(String html) => unsupported();
  bool writeRtf(String rtf) => unsupported();
  bool writeImage(Image? image) => unsupported();
  bool writeFilePaths(List<String> filePaths) => unsupported();
  bool writeFormatBase64(String format, String base64Data) => unsupported();
  bool clear() => unsupported();
  int get changeCount => unsupported();
  bool get isConcealed => unsupported();
  bool get hasText => unsupported();
  bool get hasHtml => unsupported();
  bool get hasRtf => unsupported();
  bool get hasImage => unsupported();
  bool get hasFilePaths => unsupported();
  bool get hasImageFile => unsupported();
  bool hasFormat(String format) => unsupported();
  bool get isMonitoring => unsupported();
  Future<ClipboardData> readAsync() => unsupported();
  Future<String?> readTextAsync() => unsupported();
  Future<String?> readHtmlAsync() => unsupported();
  Future<String?> readRtfAsync() => unsupported();
  Future<Image?> readImageAsync() => unsupported();
  Future<List<String>> readFilePathsAsync() => unsupported();
  ListenerId addListener(FutureOr<void> Function(ClipboardEvent) callback) =>
      unsupported();
  bool removeListener(ListenerId listenerId) => unsupported();
}

class Point {
  const Point({required this.x, required this.y});

  final double x;
  final double y;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Point && other.x == x && other.y == y);

  @override
  int get hashCode => Object.hash(x, y);

  @override
  String toString() => 'Point(x: $x, y: $y)';
}

class Size {
  const Size({required this.width, required this.height});

  final double width;
  final double height;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Size && other.width == width && other.height == height);

  @override
  int get hashCode => Object.hash(width, height);

  @override
  String toString() => 'Size(width: $width, height: $height)';
}

class Rectangle {
  const Rectangle({
    required this.x,
    required this.y,
    required this.width,
    required this.height,
  });

  final double x;
  final double y;
  final double width;
  final double height;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Rectangle &&
          other.x == x &&
          other.y == y &&
          other.width == width &&
          other.height == height);

  @override
  int get hashCode => Object.hash(x, y, width, height);

  @override
  String toString() =>
      'Rectangle(x: $x, y: $y, width: $width, height: $height)';
}

class EdgeInsets {
  const EdgeInsets({
    required this.top,
    required this.right,
    required this.bottom,
    required this.left,
  });

  final double top;
  final double right;
  final double bottom;
  final double left;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is EdgeInsets &&
          other.top == top &&
          other.right == right &&
          other.bottom == bottom &&
          other.left == left);

  @override
  int get hashCode => Object.hash(top, right, bottom, left);

  @override
  String toString() =>
      'EdgeInsets(top: $top, right: $right, bottom: $bottom, left: $left)';
}

class Color {
  const Color({
    required this.r,
    required this.g,
    required this.b,
    required this.a,
  });

  final int r;
  final int g;
  final int b;
  final int a;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Color &&
          other.r == r &&
          other.g == g &&
          other.b == b &&
          other.a == a);

  @override
  int get hashCode => Object.hash(r, g, b, a);

  @override
  String toString() => 'Color(r: $r, g: $g, b: $b, a: $a)';
}

class KeyboardAccelerator {
  const KeyboardAccelerator({required this.modifiers, required this.key});

  final ModifierKey modifiers;
  final String? key;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is KeyboardAccelerator &&
          other.modifiers == modifiers &&
          other.key == key);

  @override
  int get hashCode => Object.hash(modifiers, key);

  @override
  String toString() => 'KeyboardAccelerator(modifiers: $modifiers, key: $key)';
}

sealed class KeyboardEvent {
  const KeyboardEvent();

  int get keycode;
}

final class KeyPressedEvent extends KeyboardEvent {
  const KeyPressedEvent({required this.keycode});

  @override
  final int keycode;
}

final class KeyReleasedEvent extends KeyboardEvent {
  const KeyReleasedEvent({required this.keycode});

  @override
  final int keycode;
}

final class ModifierKeysChangedEvent extends KeyboardEvent {
  const ModifierKeysChangedEvent({
    required this.keycode,
    required this.modifierKeys,
  });

  @override
  final int keycode;
  final int modifierKeys;
}

class EventDecision {
  EventDecision.fromHandle(this.nativeHandle);
  EventDecision.borrowed(this.nativeHandle);
  final int nativeHandle;
  void dispose() => unsupported();
  bool accept() => unsupported();
  bool cancel() => unsupported();
  bool get isPending => unsupported();
}

class EventRequest {
  EventRequest.fromHandle(this.nativeHandle);
  EventRequest.borrowed(this.nativeHandle);
  final int nativeHandle;
  void dispose() => unsupported();
  bool get isCancelable => unsupported();
  bool get isCancelled => unsupported();
  bool get isPending => unsupported();
  bool cancel() => unsupported();
  EventDecision? defer() => unsupported();
}

class AccessibilityDisplayPreferences {
  const AccessibilityDisplayPreferences({
    required this.increaseContrast,
    required this.reduceTransparency,
    required this.reduceMotion,
    required this.hasTextScale,
    required this.textScale,
  });

  final AccessibilityPreferenceState increaseContrast;
  final AccessibilityPreferenceState reduceTransparency;
  final AccessibilityPreferenceState reduceMotion;
  final bool hasTextScale;
  final double textScale;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AccessibilityDisplayPreferences &&
          other.increaseContrast == increaseContrast &&
          other.reduceTransparency == reduceTransparency &&
          other.reduceMotion == reduceMotion &&
          other.hasTextScale == hasTextScale &&
          other.textScale == textScale);

  @override
  int get hashCode => Object.hash(
    increaseContrast,
    reduceTransparency,
    reduceMotion,
    hasTextScale,
    textScale,
  );

  @override
  String toString() =>
      'AccessibilityDisplayPreferences(increaseContrast: $increaseContrast, reduceTransparency: $reduceTransparency, reduceMotion: $reduceMotion, hasTextScale: $hasTextScale, textScale: $textScale)';
}

sealed class AccessibilityEvent {
  const AccessibilityEvent();
}

final class AccessibilityDisplayPreferencesChangedEvent
    extends AccessibilityEvent {
  const AccessibilityDisplayPreferencesChangedEvent({
    required this.preferences,
  });

  final AccessibilityDisplayPreferences preferences;
}

class AccessibilityManager {
  const AccessibilityManager._();
  static const AccessibilityManager instance = AccessibilityManager._();
  void enable() => unsupported();
  bool isEnabled() => unsupported();
  bool openPermissionSettings() => unsupported();
  bool isDisplayPreferencesSupported() => unsupported();
  AccessibilityDisplayPreferences getDisplayPreferences() => unsupported();
  bool isAnnouncementSupported() => unsupported();
  bool announce(String message, AccessibilityAnnouncementPriority priority) =>
      unsupported();
  ListenerId addListener(
    FutureOr<void> Function(AccessibilityEvent) callback,
  ) => unsupported();
  bool removeListener(ListenerId listenerId) => unsupported();
}

sealed class DisplayEvent {
  const DisplayEvent();

  Display get display;
}

final class DisplayAddedEvent extends DisplayEvent {
  const DisplayAddedEvent({required this.display});

  @override
  final Display display;
}

final class DisplayRemovedEvent extends DisplayEvent {
  const DisplayRemovedEvent({required this.display});

  @override
  final Display display;
}

final class DisplayChangedEvent extends DisplayEvent {
  const DisplayChangedEvent({required this.display});

  @override
  final Display display;
}

class Display {
  Display.fromHandle(this.nativeHandle);
  Display.borrowed(this.nativeHandle);
  final int nativeHandle;
  void dispose() => unsupported();
  DisplayId get id => unsupported();
  String? get name => unsupported();
  Point get position => unsupported();
  Size get size => unsupported();
  Rectangle get workArea => unsupported();
  double get scaleFactor => unsupported();
  bool get isPrimary => unsupported();
  DisplayOrientation get orientation => unsupported();
  int get refreshRate => unsupported();
  int get bitDepth => unsupported();
}

class DisplayManager {
  const DisplayManager._();
  static const DisplayManager instance = DisplayManager._();
  List<Display> getAll() => unsupported();
  Display? getPrimary() => unsupported();
  Point getCursorPosition() => unsupported();
  Display? getDisplayContaining(Point point) => unsupported();
  Display? getDisplayAtCursor() => unsupported();
  ListenerId addListener(FutureOr<void> Function(DisplayEvent) callback) =>
      unsupported();
  bool removeListener(ListenerId listenerId) => unsupported();
}

class UrlOpenResult {
  const UrlOpenResult({
    required this.success,
    required this.errorCode,
    required this.errorMessage,
  });

  final bool success;
  final UrlOpenErrorCode errorCode;
  final String? errorMessage;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is UrlOpenResult &&
          other.success == success &&
          other.errorCode == errorCode &&
          other.errorMessage == errorMessage);

  @override
  int get hashCode => Object.hash(success, errorCode, errorMessage);

  @override
  String toString() =>
      'UrlOpenResult(success: $success, errorCode: $errorCode, errorMessage: $errorMessage)';
}

class UrlOpener {
  const UrlOpener._();
  static const UrlOpener instance = UrlOpener._();
  bool isSupported() => unsupported();
  bool canOpen(String url) => unsupported();
  UrlOpenResult open(String url) => unsupported();
  void openAsync(String url, void Function(UrlOpenResult) callback) =>
      unsupported();
}

class InAppReview {
  const InAppReview._();
  static const InAppReview instance = InAppReview._();
  bool isSupported() => unsupported();
  void requestReview(void Function(bool) callback) => unsupported();
  void openStoreListing(String appId, void Function(bool) callback) =>
      unsupported();
}

class FileReadTextResult {
  const FileReadTextResult({required this.status, required this.content});

  final FileReadTextStatus status;
  final String? content;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FileReadTextResult &&
          other.status == status &&
          other.content == content);

  @override
  int get hashCode => Object.hash(status, content);

  @override
  String toString() => 'FileReadTextResult(status: $status, content: $content)';
}

class DiskSpace {
  const DiskSpace({
    required this.success,
    required this.totalBytes,
    required this.usedBytes,
    required this.availableBytes,
  });

  final bool success;
  final int totalBytes;
  final int usedBytes;
  final int availableBytes;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DiskSpace &&
          other.success == success &&
          other.totalBytes == totalBytes &&
          other.usedBytes == usedBytes &&
          other.availableBytes == availableBytes);

  @override
  int get hashCode =>
      Object.hash(success, totalBytes, usedBytes, availableBytes);

  @override
  String toString() =>
      'DiskSpace(success: $success, totalBytes: $totalBytes, usedBytes: $usedBytes, availableBytes: $availableBytes)';
}

class FileImportResult {
  const FileImportResult({
    required this.status,
    required this.localPath,
    required this.displayName,
    required this.mimeType,
    required this.byteSize,
  });

  final FileReadTextStatus status;
  final String? localPath;
  final String? displayName;
  final String? mimeType;
  final int byteSize;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FileImportResult &&
          other.status == status &&
          other.localPath == localPath &&
          other.displayName == displayName &&
          other.mimeType == mimeType &&
          other.byteSize == byteSize);

  @override
  int get hashCode =>
      Object.hash(status, localPath, displayName, mimeType, byteSize);

  @override
  String toString() =>
      'FileImportResult(status: $status, localPath: $localPath, displayName: $displayName, mimeType: $mimeType, byteSize: $byteSize)';
}

sealed class FileWatchEvent {
  const FileWatchEvent();

  FileWatchId get watchId;
  String? get path;
}

final class FileWatchChangedEvent extends FileWatchEvent {
  const FileWatchChangedEvent({required this.watchId, required this.path});

  @override
  final FileWatchId watchId;
  @override
  final String? path;
}

class FileManager {
  const FileManager._();
  static const FileManager instance = FileManager._();
  bool isSupported() => unsupported();
  FilePathKind getPathKind(String path) => unsupported();
  bool isDiskSpaceSupported() => unsupported();
  List<String> getDiskMountPoints() => unsupported();
  DiskSpace getDiskSpaceForPath(String path) => unsupported();
  bool isDirectoryWatchingSupported() => unsupported();
  bool reveal(String path) => unsupported();
  bool openPath(String path) => unsupported();
  bool moveToTrash(String path) => unsupported();
  bool openPathWithApplication(String path, String applicationPath) =>
      unsupported();
  FileWatchId watchDirectory(String path) => unsupported();
  bool unwatchDirectory(FileWatchId watchId) => unsupported();
  bool isWatchingDirectory(FileWatchId watchId) => unsupported();
  FileReadTextResult readUtf8TextFile(String path, int maxBytes) =>
      unsupported();
  bool writePrivateUtf8TextFileAtomically(String path, String text) =>
      unsupported();
  String? getUserConfigDirectory() => unsupported();
  String? getUserStateDirectory() => unsupported();
  String? getDocumentsDirectory() => unsupported();
  String? getCacheDirectory() => unsupported();
  String? getTempDirectory() => unsupported();
  void importUriToCacheAsync(
    String uri,
    void Function(FileImportResult) callback,
  ) => unsupported();
  void exportFileToUriAsync(
    String sourcePath,
    String destinationUri,
    void Function(bool) callback,
  ) => unsupported();
  ListenerId addListener(FutureOr<void> Function(FileWatchEvent) callback) =>
      unsupported();
  bool removeListener(ListenerId listenerId) => unsupported();
}

class FileLock {
  FileLock.fromHandle(this.nativeHandle);
  FileLock.borrowed(this.nativeHandle);
  final int nativeHandle;
  void dispose() => unsupported();
  static FileLock? create(String path) => unsupported();
  static bool isSupported() => unsupported();
  FileLockId get id => unsupported();
  String? get path => unsupported();
  bool lock() => unsupported();
  bool tryLock() => unsupported();
  bool unlock() => unsupported();
  bool get isLocked => unsupported();
}

sealed class TimerEvent {
  const TimerEvent();

  TimerId get timerId;
}

final class TimerTickEvent extends TimerEvent {
  const TimerTickEvent({required this.timerId});

  @override
  final TimerId timerId;
}

sealed class FrameClockEvent {
  const FrameClockEvent();

  FrameClockId get frameClockId;
  int get frameCount;
  double get deltaSeconds;
}

final class FrameClockTickEvent extends FrameClockEvent {
  const FrameClockTickEvent({
    required this.frameClockId,
    required this.frameCount,
    required this.deltaSeconds,
  });

  @override
  final FrameClockId frameClockId;
  @override
  final int frameCount;
  @override
  final double deltaSeconds;
}

class Timer {
  Timer.fromHandle(this.nativeHandle);
  Timer.borrowed(this.nativeHandle);
  final int nativeHandle;
  void dispose() => unsupported();
  static Timer? create() => unsupported();
  static bool isSupported() => unsupported();
  TimerId get id => unsupported();
  set interval(double value) => unsupported();
  double get interval => unsupported();
  bool setRepeating(bool isRepeating) => unsupported();
  bool get isRepeating => unsupported();
  bool start() => unsupported();
  bool stop() => unsupported();
  bool get isActive => unsupported();
  ListenerId addListener(FutureOr<void> Function(TimerEvent) callback) =>
      unsupported();
  bool removeListener(ListenerId listenerId) => unsupported();
}

class FrameClock {
  FrameClock.fromHandle(this.nativeHandle);
  FrameClock.borrowed(this.nativeHandle);
  final int nativeHandle;
  void dispose() => unsupported();
  static FrameClock? create() => unsupported();
  static bool isSupported() => unsupported();
  FrameClockId get id => unsupported();
  bool setFrameRate(double frameRate) => unsupported();
  double get frameRate => unsupported();
  double get interval => unsupported();
  bool start() => unsupported();
  bool stop() => unsupported();
  bool get isActive => unsupported();
  ListenerId addListener(FutureOr<void> Function(FrameClockEvent) callback) =>
      unsupported();
  bool removeListener(ListenerId listenerId) => unsupported();
}

class HttpRequestOptions {
  const HttpRequestOptions({
    required this.method,
    required this.headers,
    required this.rangeStart,
    required this.rangeEnd,
    required this.timeoutMs,
    required this.maxResponseBytes,
  });

  final HttpMethod method;
  final Map<String, String> headers;
  final int rangeStart;
  final int rangeEnd;
  final int timeoutMs;
  final int maxResponseBytes;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is HttpRequestOptions &&
          other.method == method &&
          _mapEquals(other.headers, headers) &&
          other.rangeStart == rangeStart &&
          other.rangeEnd == rangeEnd &&
          other.timeoutMs == timeoutMs &&
          other.maxResponseBytes == maxResponseBytes);

  @override
  int get hashCode => Object.hash(
    method,
    Object.hashAllUnordered(
      headers.entries.map((e) => Object.hash(e.key, e.value)),
    ),
    rangeStart,
    rangeEnd,
    timeoutMs,
    maxResponseBytes,
  );

  @override
  String toString() =>
      'HttpRequestOptions(method: $method, headers: $headers, rangeStart: $rangeStart, rangeEnd: $rangeEnd, timeoutMs: $timeoutMs, maxResponseBytes: $maxResponseBytes)';

  static bool _mapEquals<K, V>(Map<K, V> a, Map<K, V> b) {
    if (a.length != b.length) return false;
    for (final entry in a.entries) {
      if (!b.containsKey(entry.key) || b[entry.key] != entry.value) {
        return false;
      }
    }
    return true;
  }
}

class HttpResponse {
  const HttpResponse({
    required this.statusCode,
    required this.headers,
    required this.body,
    required this.contentLength,
    required this.bytesReceived,
    required this.error,
    required this.errorMessage,
  });

  final int statusCode;
  final Map<String, String> headers;
  final Uint8List body;
  final int contentLength;
  final int bytesReceived;
  final HttpErrorCode error;
  final String? errorMessage;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is HttpResponse &&
          other.statusCode == statusCode &&
          _mapEquals(other.headers, headers) &&
          _listEquals(other.body, body) &&
          other.contentLength == contentLength &&
          other.bytesReceived == bytesReceived &&
          other.error == error &&
          other.errorMessage == errorMessage);

  @override
  int get hashCode => Object.hash(
    statusCode,
    Object.hashAllUnordered(
      headers.entries.map((e) => Object.hash(e.key, e.value)),
    ),
    Object.hashAll(body),
    contentLength,
    bytesReceived,
    error,
    errorMessage,
  );

  @override
  String toString() =>
      'HttpResponse(statusCode: $statusCode, headers: $headers, body: $body, contentLength: $contentLength, bytesReceived: $bytesReceived, error: $error, errorMessage: $errorMessage)';

  static bool _listEquals<T>(List<T> a, List<T> b) {
    if (a.length != b.length) return false;
    for (var i = 0; i < a.length; i++) {
      if (a[i] != b[i]) return false;
    }
    return true;
  }

  static bool _mapEquals<K, V>(Map<K, V> a, Map<K, V> b) {
    if (a.length != b.length) return false;
    for (final entry in a.entries) {
      if (!b.containsKey(entry.key) || b[entry.key] != entry.value) {
        return false;
      }
    }
    return true;
  }
}

sealed class HttpClientEvent {
  const HttpClientEvent();

  HttpClientId get clientId;
}

final class HttpClientProgressEvent extends HttpClientEvent {
  const HttpClientProgressEvent({
    required this.clientId,
    required this.bytesReceived,
    required this.contentLength,
  });

  @override
  final HttpClientId clientId;
  final int bytesReceived;
  final int contentLength;
}

final class HttpClientResponseEvent extends HttpClientEvent {
  const HttpClientResponseEvent({
    required this.clientId,
    required this.statusCode,
    required this.headers,
    required this.body,
    required this.contentLength,
    required this.bytesReceived,
    required this.error,
    required this.errorMessage,
    required this.response,
  });

  @override
  final HttpClientId clientId;
  final int statusCode;
  final Map<String, String> headers;
  final Uint8List body;
  final int contentLength;
  final int bytesReceived;
  final HttpErrorCode error;
  final String? errorMessage;
  final HttpResponse response;
}

class HttpClient {
  HttpClient.fromHandle(this.nativeHandle);
  HttpClient.borrowed(this.nativeHandle);
  final int nativeHandle;
  void dispose() => unsupported();
  static HttpClient? create() => unsupported();
  static bool isSupported() => unsupported();
  HttpClientId get id => unsupported();
  bool start(String url, HttpRequestOptions options) => unsupported();
  void cancel() => unsupported();
  bool get isActive => unsupported();
  String? get url => unsupported();
  ListenerId addListener(FutureOr<void> Function(HttpClientEvent) callback) =>
      unsupported();
  bool removeListener(ListenerId listenerId) => unsupported();
}

sealed class ProtocolHandlerEvent {
  const ProtocolHandlerEvent();
}

final class ProtocolUrlReceivedEvent extends ProtocolHandlerEvent {
  const ProtocolUrlReceivedEvent({required this.url});

  final String? url;
}

class ProtocolHandler {
  const ProtocolHandler._();
  static const ProtocolHandler instance = ProtocolHandler._();
  bool isSupported() => unsupported();
  bool register(String scheme) => unsupported();
  String? getInitialUrl() => unsupported();
  ListenerId addListener(
    FutureOr<void> Function(ProtocolHandlerEvent) callback,
  ) => unsupported();
  bool removeListener(ListenerId listenerId) => unsupported();
}

class AppInfo {
  const AppInfo._();
  static const AppInfo instance = AppInfo._();
  String? getName() => unsupported();
  String? getIdentifier() => unsupported();
  String? getVersion() => unsupported();
  String? getBuildNumber() => unsupported();
}

class DeviceInfo {
  const DeviceInfo._();
  static const DeviceInfo instance = DeviceInfo._();
  String? getName() => unsupported();
  String? getModel() => unsupported();
  String? getManufacturer() => unsupported();
  String? getOsName() => unsupported();
  String? getOsVersion() => unsupported();
  int getOsApiLevel() => unsupported();
  DeviceFormFactor getFormFactor() => unsupported();
  DesktopEnvironment getDesktopEnvironment() => unsupported();
  DesktopEnvironment resolveDesktopEnvironment(
    List<String> environment,
    String osName,
  ) => unsupported();
  bool isTouchInputDetectionSupported() => unsupported();
  bool hasTouchInput() => unsupported();
  String? getKernelVersion() => unsupported();
  String? getArchitecture() => unsupported();
}

class NetworkState {
  const NetworkState({
    required this.connectivity,
    required this.primaryTransport,
    required this.cellularGeneration,
    required this.isOnline,
    required this.isMetered,
    required this.isConstrained,
    required this.isVpnActive,
  });

  final NetworkConnectivity connectivity;
  final NetworkTransport primaryTransport;
  final CellularGeneration cellularGeneration;
  final bool isOnline;
  final bool isMetered;
  final bool isConstrained;
  final bool isVpnActive;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is NetworkState &&
          other.connectivity == connectivity &&
          other.primaryTransport == primaryTransport &&
          other.cellularGeneration == cellularGeneration &&
          other.isOnline == isOnline &&
          other.isMetered == isMetered &&
          other.isConstrained == isConstrained &&
          other.isVpnActive == isVpnActive);

  @override
  int get hashCode => Object.hash(
    connectivity,
    primaryTransport,
    cellularGeneration,
    isOnline,
    isMetered,
    isConstrained,
    isVpnActive,
  );

  @override
  String toString() =>
      'NetworkState(connectivity: $connectivity, primaryTransport: $primaryTransport, cellularGeneration: $cellularGeneration, isOnline: $isOnline, isMetered: $isMetered, isConstrained: $isConstrained, isVpnActive: $isVpnActive)';
}

sealed class NetworkEvent {
  const NetworkEvent();
}

final class NetworkChangedEvent extends NetworkEvent {
  const NetworkChangedEvent({required this.state});

  final NetworkState state;
}

class NetworkMonitor {
  const NetworkMonitor._();
  static const NetworkMonitor instance = NetworkMonitor._();
  bool isSupported() => unsupported();
  NetworkState getState() => unsupported();
  List<NetworkTransport> getActiveTransports() => unsupported();
  bool isOnline() => unsupported();
  bool isMetered() => unsupported();
  bool isConstrained() => unsupported();
  ListenerId addListener(FutureOr<void> Function(NetworkEvent) callback) =>
      unsupported();
  bool removeListener(ListenerId listenerId) => unsupported();
}

sealed class PowerEvent {
  const PowerEvent();
}

final class PowerBatteryChangedEvent extends PowerEvent {
  const PowerBatteryChangedEvent({
    required this.batteryLevel,
    required this.batteryState,
  });

  final int batteryLevel;
  final BatteryState batteryState;
}

final class PowerSaveModeChangedEvent extends PowerEvent {
  const PowerSaveModeChangedEvent({required this.isPowerSaveMode});

  final bool isPowerSaveMode;
}

final class PowerThermalStateChangedEvent extends PowerEvent {
  const PowerThermalStateChangedEvent({required this.thermalState});

  final ThermalState thermalState;
}

final class SystemSuspendedEvent extends PowerEvent {
  const SystemSuspendedEvent();
}

final class SystemResumedEvent extends PowerEvent {
  const SystemResumedEvent();
}

class PowerMonitor {
  const PowerMonitor._();
  static const PowerMonitor instance = PowerMonitor._();
  bool isSupported() => unsupported();
  int getBatteryLevel() => unsupported();
  BatteryState getBatteryState() => unsupported();
  bool isPowerSaveMode() => unsupported();
  ThermalState getThermalState() => unsupported();
  ListenerId addListener(FutureOr<void> Function(PowerEvent) callback) =>
      unsupported();
  bool removeListener(ListenerId listenerId) => unsupported();
}

class SystemFontInfo {
  const SystemFontInfo({
    required this.familyName,
    required this.size,
    required this.weight,
    required this.italic,
  });

  final String? familyName;
  final double size;
  final int weight;
  final bool italic;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SystemFontInfo &&
          other.familyName == familyName &&
          other.size == size &&
          other.weight == weight &&
          other.italic == italic);

  @override
  int get hashCode => Object.hash(familyName, size, weight, italic);

  @override
  String toString() =>
      'SystemFontInfo(familyName: $familyName, size: $size, weight: $weight, italic: $italic)';
}

class ControlSizingMetrics {
  const ControlSizingMetrics({
    required this.controlSize,
    required this.isNativeTier,
    required this.fontSize,
    required this.standardHeight,
    required this.minHeight,
  });

  final ControlSize controlSize;
  final bool isNativeTier;
  final double fontSize;
  final double standardHeight;
  final double minHeight;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ControlSizingMetrics &&
          other.controlSize == controlSize &&
          other.isNativeTier == isNativeTier &&
          other.fontSize == fontSize &&
          other.standardHeight == standardHeight &&
          other.minHeight == minHeight);

  @override
  int get hashCode => Object.hash(
    controlSize,
    isNativeTier,
    fontSize,
    standardHeight,
    minHeight,
  );

  @override
  String toString() =>
      'ControlSizingMetrics(controlSize: $controlSize, isNativeTier: $isNativeTier, fontSize: $fontSize, standardHeight: $standardHeight, minHeight: $minHeight)';
}

class SystemTypographySnapshot {
  const SystemTypographySnapshot({
    required this.valid,
    required this.bodyFont,
    required this.labelFont,
    required this.monospaceFont,
    required this.textScaleFactor,
    required this.displayScaleFactor,
  });

  final bool valid;
  final SystemFontInfo bodyFont;
  final SystemFontInfo labelFont;
  final SystemFontInfo monospaceFont;
  final double textScaleFactor;
  final double displayScaleFactor;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SystemTypographySnapshot &&
          other.valid == valid &&
          other.bodyFont == bodyFont &&
          other.labelFont == labelFont &&
          other.monospaceFont == monospaceFont &&
          other.textScaleFactor == textScaleFactor &&
          other.displayScaleFactor == displayScaleFactor);

  @override
  int get hashCode => Object.hash(
    valid,
    bodyFont,
    labelFont,
    monospaceFont,
    textScaleFactor,
    displayScaleFactor,
  );

  @override
  String toString() =>
      'SystemTypographySnapshot(valid: $valid, bodyFont: $bodyFont, labelFont: $labelFont, monospaceFont: $monospaceFont, textScaleFactor: $textScaleFactor, displayScaleFactor: $displayScaleFactor)';
}

sealed class SystemTypographyEvent {
  const SystemTypographyEvent();
}

final class SystemTypographyChangedEvent extends SystemTypographyEvent {
  const SystemTypographyChangedEvent({required this.snapshot});

  final SystemTypographySnapshot snapshot;
}

class SystemTypography {
  const SystemTypography._();
  static const SystemTypography instance = SystemTypography._();
  bool isSupported() => unsupported();
  SystemTypographySnapshot getSnapshot() => unsupported();
  SystemFontInfo getBodyFont() => unsupported();
  ControlSizingMetrics getControlSizing(ControlSize size) => unsupported();
  List<ControlSize> getSupportedControlSizes() => unsupported();
  bool refresh() => unsupported();
  ListenerId addListener(
    FutureOr<void> Function(SystemTypographyEvent) callback,
  ) => unsupported();
  bool removeListener(ListenerId listenerId) => unsupported();
}

class SystemColorEntry {
  const SystemColorEntry({
    required this.available,
    required this.color,
    required this.source,
  });

  final bool available;
  final Color color;
  final SystemColorSource source;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SystemColorEntry &&
          other.available == available &&
          other.color == color &&
          other.source == source);

  @override
  int get hashCode => Object.hash(available, color, source);

  @override
  String toString() =>
      'SystemColorEntry(available: $available, color: $color, source: $source)';
}

class SystemColorsSnapshot {
  const SystemColorsSnapshot({
    required this.valid,
    required this.windowId,
    required this.backend,
    required this.colorSpace,
    required this.effectiveBrightness,
    required this.highContrast,
    required this.windowActive,
    required this.perWindowAppearanceSupported,
    required this.primaryText,
    required this.secondaryText,
    required this.disabledText,
    required this.windowBackground,
    required this.controlBackground,
    required this.separator,
    required this.accent,
    required this.selectedBackground,
    required this.selectedText,
    required this.unfocusedSelectedBackground,
    required this.unfocusedSelectedText,
    required this.focusRing,
  });

  final bool valid;
  final WindowId windowId;
  final SystemColorBackend backend;
  final SystemColorSpace colorSpace;
  final Brightness effectiveBrightness;
  final bool highContrast;
  final bool windowActive;
  final bool perWindowAppearanceSupported;
  final SystemColorEntry primaryText;
  final SystemColorEntry secondaryText;
  final SystemColorEntry disabledText;
  final SystemColorEntry windowBackground;
  final SystemColorEntry controlBackground;
  final SystemColorEntry separator;
  final SystemColorEntry accent;
  final SystemColorEntry selectedBackground;
  final SystemColorEntry selectedText;
  final SystemColorEntry unfocusedSelectedBackground;
  final SystemColorEntry unfocusedSelectedText;
  final SystemColorEntry focusRing;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SystemColorsSnapshot &&
          other.valid == valid &&
          other.windowId == windowId &&
          other.backend == backend &&
          other.colorSpace == colorSpace &&
          other.effectiveBrightness == effectiveBrightness &&
          other.highContrast == highContrast &&
          other.windowActive == windowActive &&
          other.perWindowAppearanceSupported == perWindowAppearanceSupported &&
          other.primaryText == primaryText &&
          other.secondaryText == secondaryText &&
          other.disabledText == disabledText &&
          other.windowBackground == windowBackground &&
          other.controlBackground == controlBackground &&
          other.separator == separator &&
          other.accent == accent &&
          other.selectedBackground == selectedBackground &&
          other.selectedText == selectedText &&
          other.unfocusedSelectedBackground == unfocusedSelectedBackground &&
          other.unfocusedSelectedText == unfocusedSelectedText &&
          other.focusRing == focusRing);

  @override
  int get hashCode => Object.hash(
    valid,
    windowId,
    backend,
    colorSpace,
    effectiveBrightness,
    highContrast,
    windowActive,
    perWindowAppearanceSupported,
    primaryText,
    secondaryText,
    disabledText,
    windowBackground,
    controlBackground,
    separator,
    accent,
    selectedBackground,
    selectedText,
    unfocusedSelectedBackground,
    unfocusedSelectedText,
    focusRing,
  );

  @override
  String toString() =>
      'SystemColorsSnapshot(valid: $valid, windowId: $windowId, backend: $backend, colorSpace: $colorSpace, effectiveBrightness: $effectiveBrightness, highContrast: $highContrast, windowActive: $windowActive, perWindowAppearanceSupported: $perWindowAppearanceSupported, primaryText: $primaryText, secondaryText: $secondaryText, disabledText: $disabledText, windowBackground: $windowBackground, controlBackground: $controlBackground, separator: $separator, accent: $accent, selectedBackground: $selectedBackground, selectedText: $selectedText, unfocusedSelectedBackground: $unfocusedSelectedBackground, unfocusedSelectedText: $unfocusedSelectedText, focusRing: $focusRing)';
}

sealed class SystemColorsEvent {
  const SystemColorsEvent();
}

final class SystemColorsChangedEvent extends SystemColorsEvent {
  const SystemColorsChangedEvent({
    required this.windowId,
    required this.changeReason,
    required this.snapshot,
  });

  final WindowId windowId;
  final SystemColorChangeReason changeReason;
  final SystemColorsSnapshot snapshot;
}

class SystemColors {
  const SystemColors._();
  static const SystemColors instance = SystemColors._();
  bool isSupported() => unsupported();
  bool isBackendSupported(SystemColorBackend backend) => unsupported();
  bool isPerWindowAppearanceSupported(SystemColorBackend backend) =>
      unsupported();
  SystemColorsSnapshot getSystemSnapshot(SystemColorBackend backend) =>
      unsupported();
  SystemColorsSnapshot getWindowSnapshot(
    Window? window,
    SystemColorBackend backend,
  ) => unsupported();
  SystemColorEntry getSystemColor(
    SystemColorRole role,
    SystemColorBackend backend,
  ) => unsupported();
  SystemColorEntry getWindowColor(
    Window? window,
    SystemColorRole role,
    SystemColorBackend backend,
  ) => unsupported();
  bool observeWindow(Window? window, SystemColorBackend backend) =>
      unsupported();
  bool unobserveWindow(WindowId windowId) => unsupported();
  bool isObservingWindow(WindowId windowId) => unsupported();
  bool refresh() => unsupported();
  bool refreshWindow(Window? window, SystemColorBackend backend) =>
      unsupported();
  ListenerId addListener(FutureOr<void> Function(SystemColorsEvent) callback) =>
      unsupported();
  bool removeListener(ListenerId listenerId) => unsupported();
}

class FontFamilyInfo {
  const FontFamilyInfo({
    required this.name,
    required this.displayName,
    required this.isMonospace,
    required this.isAvailable,
  });

  final String? name;
  final String? displayName;
  final bool isMonospace;
  final bool isAvailable;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FontFamilyInfo &&
          other.name == name &&
          other.displayName == displayName &&
          other.isMonospace == isMonospace &&
          other.isAvailable == isAvailable);

  @override
  int get hashCode => Object.hash(name, displayName, isMonospace, isAvailable);

  @override
  String toString() =>
      'FontFamilyInfo(name: $name, displayName: $displayName, isMonospace: $isMonospace, isAvailable: $isAvailable)';
}

class FontMatchOptions {
  const FontMatchOptions({
    required this.fontFamily,
    required this.fontSize,
    required this.fontWeight,
    required this.italic,
    required this.sampleText,
  });

  final String? fontFamily;
  final double fontSize;
  final int fontWeight;
  final bool italic;
  final String? sampleText;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FontMatchOptions &&
          other.fontFamily == fontFamily &&
          other.fontSize == fontSize &&
          other.fontWeight == fontWeight &&
          other.italic == italic &&
          other.sampleText == sampleText);

  @override
  int get hashCode =>
      Object.hash(fontFamily, fontSize, fontWeight, italic, sampleText);

  @override
  String toString() =>
      'FontMatchOptions(fontFamily: $fontFamily, fontSize: $fontSize, fontWeight: $fontWeight, italic: $italic, sampleText: $sampleText)';
}

class FontMatchResult {
  const FontMatchResult({
    required this.status,
    required this.isAvailable,
    required this.backend,
    required this.requestedFamily,
    required this.resolvedFamily,
    required this.resolvedFace,
    required this.postscriptName,
    required this.fontSize,
    required this.requestedWeight,
    required this.resolvedWeight,
    required this.requestedItalic,
    required this.resolvedItalic,
    required this.isVariableFont,
    required this.isSyntheticBold,
    required this.isSyntheticItalic,
    required this.isFamilyFallback,
    required this.isWeightApproximated,
    required this.isGlyphFallback,
    required this.isFallback,
    required this.fallbackGranularity,
    this.glyphFallbackFamilies = const [],
  });

  final FontMatchStatus status;
  final bool isAvailable;
  final String? backend;
  final String? requestedFamily;
  final String? resolvedFamily;
  final String? resolvedFace;
  final String? postscriptName;
  final double fontSize;
  final int requestedWeight;
  final int resolvedWeight;
  final bool requestedItalic;
  final bool resolvedItalic;
  final bool isVariableFont;
  final bool isSyntheticBold;
  final bool isSyntheticItalic;
  final bool isFamilyFallback;
  final bool isWeightApproximated;
  final bool isGlyphFallback;
  final bool isFallback;
  final FontFallbackGranularity fallbackGranularity;
  final List<String> glyphFallbackFamilies;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FontMatchResult &&
          other.status == status &&
          other.isAvailable == isAvailable &&
          other.backend == backend &&
          other.requestedFamily == requestedFamily &&
          other.resolvedFamily == resolvedFamily &&
          other.resolvedFace == resolvedFace &&
          other.postscriptName == postscriptName &&
          other.fontSize == fontSize &&
          other.requestedWeight == requestedWeight &&
          other.resolvedWeight == resolvedWeight &&
          other.requestedItalic == requestedItalic &&
          other.resolvedItalic == resolvedItalic &&
          other.isVariableFont == isVariableFont &&
          other.isSyntheticBold == isSyntheticBold &&
          other.isSyntheticItalic == isSyntheticItalic &&
          other.isFamilyFallback == isFamilyFallback &&
          other.isWeightApproximated == isWeightApproximated &&
          other.isGlyphFallback == isGlyphFallback &&
          other.isFallback == isFallback &&
          other.fallbackGranularity == fallbackGranularity &&
          _listEquals(other.glyphFallbackFamilies, glyphFallbackFamilies));

  @override
  int get hashCode => Object.hashAll([
    status,
    isAvailable,
    backend,
    requestedFamily,
    resolvedFamily,
    resolvedFace,
    postscriptName,
    fontSize,
    requestedWeight,
    resolvedWeight,
    requestedItalic,
    resolvedItalic,
    isVariableFont,
    isSyntheticBold,
    isSyntheticItalic,
    isFamilyFallback,
    isWeightApproximated,
    isGlyphFallback,
    isFallback,
    fallbackGranularity,
    Object.hashAll(glyphFallbackFamilies),
  ]);

  @override
  String toString() =>
      'FontMatchResult(status: $status, isAvailable: $isAvailable, backend: $backend, requestedFamily: $requestedFamily, resolvedFamily: $resolvedFamily, resolvedFace: $resolvedFace, postscriptName: $postscriptName, fontSize: $fontSize, requestedWeight: $requestedWeight, resolvedWeight: $resolvedWeight, requestedItalic: $requestedItalic, resolvedItalic: $resolvedItalic, isVariableFont: $isVariableFont, isSyntheticBold: $isSyntheticBold, isSyntheticItalic: $isSyntheticItalic, isFamilyFallback: $isFamilyFallback, isWeightApproximated: $isWeightApproximated, isGlyphFallback: $isGlyphFallback, isFallback: $isFallback, fallbackGranularity: $fallbackGranularity, glyphFallbackFamilies: $glyphFallbackFamilies)';

  static bool _listEquals<T>(List<T> a, List<T> b) {
    if (a.length != b.length) return false;
    for (var i = 0; i < a.length; i++) {
      if (a[i] != b[i]) return false;
    }
    return true;
  }
}

class FontFaceInfo {
  const FontFaceInfo({
    required this.isAvailable,
    required this.familyName,
    required this.faceName,
    required this.postscriptName,
    required this.weight,
    required this.italic,
    required this.isVariable,
    required this.minWeight,
    required this.maxWeight,
  });

  final bool isAvailable;
  final String? familyName;
  final String? faceName;
  final String? postscriptName;
  final int weight;
  final bool italic;
  final bool isVariable;
  final int minWeight;
  final int maxWeight;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FontFaceInfo &&
          other.isAvailable == isAvailable &&
          other.familyName == familyName &&
          other.faceName == faceName &&
          other.postscriptName == postscriptName &&
          other.weight == weight &&
          other.italic == italic &&
          other.isVariable == isVariable &&
          other.minWeight == minWeight &&
          other.maxWeight == maxWeight);

  @override
  int get hashCode => Object.hash(
    isAvailable,
    familyName,
    faceName,
    postscriptName,
    weight,
    italic,
    isVariable,
    minWeight,
    maxWeight,
  );

  @override
  String toString() =>
      'FontFaceInfo(isAvailable: $isAvailable, familyName: $familyName, faceName: $faceName, postscriptName: $postscriptName, weight: $weight, italic: $italic, isVariable: $isVariable, minWeight: $minWeight, maxWeight: $maxWeight)';
}

class FontFamilyCapabilities {
  const FontFamilyCapabilities({
    required this.isAvailable,
    required this.backend,
    required this.requestedFamily,
    required this.resolvedFamily,
    required this.weightMatchingMode,
    required this.isVariableWeight,
    required this.minWeight,
    required this.maxWeight,
    required this.supportsItalic,
    required this.fallbackGranularity,
    required this.faceCount,
    this.faceNames = const [],
  });

  final bool isAvailable;
  final String? backend;
  final String? requestedFamily;
  final String? resolvedFamily;
  final FontWeightMatchingMode weightMatchingMode;
  final bool isVariableWeight;
  final int minWeight;
  final int maxWeight;
  final bool supportsItalic;
  final FontFallbackGranularity fallbackGranularity;
  final int faceCount;
  final List<String> faceNames;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FontFamilyCapabilities &&
          other.isAvailable == isAvailable &&
          other.backend == backend &&
          other.requestedFamily == requestedFamily &&
          other.resolvedFamily == resolvedFamily &&
          other.weightMatchingMode == weightMatchingMode &&
          other.isVariableWeight == isVariableWeight &&
          other.minWeight == minWeight &&
          other.maxWeight == maxWeight &&
          other.supportsItalic == supportsItalic &&
          other.fallbackGranularity == fallbackGranularity &&
          other.faceCount == faceCount &&
          _listEquals(other.faceNames, faceNames));

  @override
  int get hashCode => Object.hash(
    isAvailable,
    backend,
    requestedFamily,
    resolvedFamily,
    weightMatchingMode,
    isVariableWeight,
    minWeight,
    maxWeight,
    supportsItalic,
    fallbackGranularity,
    faceCount,
    Object.hashAll(faceNames),
  );

  @override
  String toString() =>
      'FontFamilyCapabilities(isAvailable: $isAvailable, backend: $backend, requestedFamily: $requestedFamily, resolvedFamily: $resolvedFamily, weightMatchingMode: $weightMatchingMode, isVariableWeight: $isVariableWeight, minWeight: $minWeight, maxWeight: $maxWeight, supportsItalic: $supportsItalic, fallbackGranularity: $fallbackGranularity, faceCount: $faceCount, faceNames: $faceNames)';

  static bool _listEquals<T>(List<T> a, List<T> b) {
    if (a.length != b.length) return false;
    for (var i = 0; i < a.length; i++) {
      if (a[i] != b[i]) return false;
    }
    return true;
  }
}

sealed class FontManagerEvent {
  const FontManagerEvent();
}

final class FontListChangedEvent extends FontManagerEvent {
  const FontListChangedEvent({
    required this.addedFamilies,
    required this.removedFamilies,
  });

  final List<String> addedFamilies;
  final List<String> removedFamilies;
}

class FontManager {
  const FontManager._();
  static const FontManager instance = FontManager._();
  bool isSupported() => unsupported();
  bool isFontMatchingSupported() => unsupported();
  List<String> getFamilies() => unsupported();
  Map<String, String> getFamilyDisplayNames() => unsupported();
  FontFamilyInfo getFamilyInfo(String familyName) => unsupported();
  bool hasFamily(String familyName) => unsupported();
  FontMatchResult resolveFont(FontMatchOptions options) => unsupported();
  FontFamilyCapabilities getFamilyCapabilities(String familyName) =>
      unsupported();
  FontFaceInfo getFamilyFaceAt(String familyName, int index) => unsupported();
  bool refresh() => unsupported();
  ListenerId addListener(FutureOr<void> Function(FontManagerEvent) callback) =>
      unsupported();
  bool removeListener(ListenerId listenerId) => unsupported();
}

class Preferences {
  Preferences.fromHandle(this.nativeHandle);
  Preferences.borrowed(this.nativeHandle);
  final int nativeHandle;
  void dispose() => unsupported();
  static Preferences? create() => unsupported();
  static Preferences? createWithScope(String scope) => unsupported();
  static bool isSupported() => unsupported();
  bool set(String key, String value) => unsupported();
  String? get(String key, String defaultValue) => unsupported();
  String? getOptional(String key) => unsupported();
  bool remove(String key) => unsupported();
  bool clear() => unsupported();
  bool contains(String key) => unsupported();
  List<String> get keys => unsupported();
  int get size => unsupported();
  Map<String, String> get all => unsupported();
  String? get scope => unsupported();
}

class SecureReadResult {
  const SecureReadResult({required this.status, required this.value});

  final SecureStorageStatus status;
  final String? value;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SecureReadResult &&
          other.status == status &&
          other.value == value);

  @override
  int get hashCode => Object.hash(status, value);

  @override
  String toString() => 'SecureReadResult(status: $status, value: $value)';
}

class SecureStorage {
  SecureStorage.fromHandle(this.nativeHandle);
  SecureStorage.borrowed(this.nativeHandle);
  final int nativeHandle;
  void dispose() => unsupported();
  static SecureStorage? create() => unsupported();
  static SecureStorage? createWithScope(String scope) => unsupported();
  static bool isSupported() => unsupported();
  static bool isAvailable() => unsupported();
  set accessibility(SecureStorageAccessibility value) => unsupported();
  SecureStorageAccessibility get accessibility => unsupported();
  set isInteractionAllowed(bool value) => unsupported();
  bool get isInteractionAllowed => unsupported();
  bool set(String key, String value) => unsupported();
  String? get(String key, String defaultValue) => unsupported();
  bool remove(String key) => unsupported();
  bool clear() => unsupported();
  bool contains(String key) => unsupported();
  List<String> get keys => unsupported();
  int get size => unsupported();
  Map<String, String> get all => unsupported();
  SecureReadResult read(String key) => unsupported();
  bool writeBase64(String key, String base64Data) => unsupported();
  SecureReadResult readBase64(String key) => unsupported();
  List<String> getKeysWithPrefix(String prefix) => unsupported();
  String? get scope => unsupported();
}

class BiometricAuthOptions {
  const BiometricAuthOptions({
    this.title,
    this.subtitle,
    this.fallbackButtonTitle,
    required this.allowDeviceCredential,
    required this.isConfirmationRequired,
  });

  final String? title;
  final String? subtitle;
  final String? fallbackButtonTitle;
  final bool allowDeviceCredential;
  final bool isConfirmationRequired;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is BiometricAuthOptions &&
          other.title == title &&
          other.subtitle == subtitle &&
          other.fallbackButtonTitle == fallbackButtonTitle &&
          other.allowDeviceCredential == allowDeviceCredential &&
          other.isConfirmationRequired == isConfirmationRequired);

  @override
  int get hashCode => Object.hash(
    title,
    subtitle,
    fallbackButtonTitle,
    allowDeviceCredential,
    isConfirmationRequired,
  );

  @override
  String toString() =>
      'BiometricAuthOptions(title: $title, subtitle: $subtitle, fallbackButtonTitle: $fallbackButtonTitle, allowDeviceCredential: $allowDeviceCredential, isConfirmationRequired: $isConfirmationRequired)';
}

class BiometricAuthResult {
  const BiometricAuthResult({
    required this.status,
    required this.isAuthenticated,
    required this.errorMessage,
  });

  final BiometricAuthStatus status;
  final bool isAuthenticated;
  final String? errorMessage;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is BiometricAuthResult &&
          other.status == status &&
          other.isAuthenticated == isAuthenticated &&
          other.errorMessage == errorMessage);

  @override
  int get hashCode => Object.hash(status, isAuthenticated, errorMessage);

  @override
  String toString() =>
      'BiometricAuthResult(status: $status, isAuthenticated: $isAuthenticated, errorMessage: $errorMessage)';
}

class BiometricAuth {
  const BiometricAuth._();
  static const BiometricAuth instance = BiometricAuth._();
  bool isSupported() => unsupported();
  BiometricAvailability getAvailability() => unsupported();
  bool isDeviceCredentialAvailable() => unsupported();
  List<BiometricType> getAvailableTypes() => unsupported();
  BiometricAuthRequestId authenticate(
    String reason,
    BiometricAuthOptions options,
    void Function(BiometricAuthResult) callback,
  ) => unsupported();
  bool cancelAuthentication(BiometricAuthRequestId requestId) => unsupported();
  bool isAuthenticationPending(BiometricAuthRequestId requestId) =>
      unsupported();
}

class BarcodeScanOptions {
  const BarcodeScanOptions({
    required this.formatMask,
    required this.allowGalleryImport,
    required this.enableAutoZoom,
  });

  final int formatMask;
  final bool allowGalleryImport;
  final bool enableAutoZoom;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is BarcodeScanOptions &&
          other.formatMask == formatMask &&
          other.allowGalleryImport == allowGalleryImport &&
          other.enableAutoZoom == enableAutoZoom);

  @override
  int get hashCode =>
      Object.hash(formatMask, allowGalleryImport, enableAutoZoom);

  @override
  String toString() =>
      'BarcodeScanOptions(formatMask: $formatMask, allowGalleryImport: $allowGalleryImport, enableAutoZoom: $enableAutoZoom)';
}

class Barcode {
  Barcode.fromHandle(this.nativeHandle);
  Barcode.borrowed(this.nativeHandle);
  final int nativeHandle;
  void dispose() => unsupported();
  BarcodeFormat get format => unsupported();
  String? get text => unsupported();
  String? get rawBytesBase64 => unsupported();
  Rectangle get bounds => unsupported();
}

class BarcodeScanSession {
  BarcodeScanSession.fromHandle(this.nativeHandle);
  BarcodeScanSession.borrowed(this.nativeHandle);
  final int nativeHandle;
  void dispose() => unsupported();
  BarcodeScanStatus get status => unsupported();
  String? get errorMessage => unsupported();
  List<Barcode> get barcodes => unsupported();
}

class BarcodeScanner {
  const BarcodeScanner._();
  static const BarcodeScanner instance = BarcodeScanner._();
  bool isSystemScannerSupported() => unsupported();
  bool isImageDetectionSupported() => unsupported();
  void scanWithSystemUi(
    BarcodeScanOptions options,
    void Function(BarcodeScanSession?) callback,
  ) => unsupported();
  void detectInImage(
    Image? image,
    int formatMask,
    void Function(BarcodeScanSession?) callback,
  ) => unsupported();
  Image? generateBarcode(
    String content,
    BarcodeFormat format,
    Size pixelSize,
  ) => unsupported();
}

class LocationOptions {
  const LocationOptions({
    required this.accuracy,
    required this.distanceFilterMeters,
    required this.intervalMs,
    required this.timeoutMs,
    required this.allowBackground,
  });

  final LocationAccuracy accuracy;
  final double distanceFilterMeters;
  final int intervalMs;
  final int timeoutMs;
  final bool allowBackground;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LocationOptions &&
          other.accuracy == accuracy &&
          other.distanceFilterMeters == distanceFilterMeters &&
          other.intervalMs == intervalMs &&
          other.timeoutMs == timeoutMs &&
          other.allowBackground == allowBackground);

  @override
  int get hashCode => Object.hash(
    accuracy,
    distanceFilterMeters,
    intervalMs,
    timeoutMs,
    allowBackground,
  );

  @override
  String toString() =>
      'LocationOptions(accuracy: $accuracy, distanceFilterMeters: $distanceFilterMeters, intervalMs: $intervalMs, timeoutMs: $timeoutMs, allowBackground: $allowBackground)';
}

class Location {
  const Location({
    required this.latitude,
    required this.longitude,
    required this.altitude,
    required this.horizontalAccuracy,
    required this.verticalAccuracy,
    required this.speedMps,
    required this.courseDegrees,
    required this.timestampMs,
    required this.isMock,
  });

  final double latitude;
  final double longitude;
  final double altitude;
  final double horizontalAccuracy;
  final double verticalAccuracy;
  final double speedMps;
  final double courseDegrees;
  final int timestampMs;
  final bool isMock;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Location &&
          other.latitude == latitude &&
          other.longitude == longitude &&
          other.altitude == altitude &&
          other.horizontalAccuracy == horizontalAccuracy &&
          other.verticalAccuracy == verticalAccuracy &&
          other.speedMps == speedMps &&
          other.courseDegrees == courseDegrees &&
          other.timestampMs == timestampMs &&
          other.isMock == isMock);

  @override
  int get hashCode => Object.hash(
    latitude,
    longitude,
    altitude,
    horizontalAccuracy,
    verticalAccuracy,
    speedMps,
    courseDegrees,
    timestampMs,
    isMock,
  );

  @override
  String toString() =>
      'Location(latitude: $latitude, longitude: $longitude, altitude: $altitude, horizontalAccuracy: $horizontalAccuracy, verticalAccuracy: $verticalAccuracy, speedMps: $speedMps, courseDegrees: $courseDegrees, timestampMs: $timestampMs, isMock: $isMock)';
}

class LocationQueryResult {
  const LocationQueryResult({
    required this.status,
    required this.location,
    required this.errorMessage,
  });

  final LocationStatus status;
  final Location location;
  final String? errorMessage;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LocationQueryResult &&
          other.status == status &&
          other.location == location &&
          other.errorMessage == errorMessage);

  @override
  int get hashCode => Object.hash(status, location, errorMessage);

  @override
  String toString() =>
      'LocationQueryResult(status: $status, location: $location, errorMessage: $errorMessage)';
}

sealed class LocationEvent {
  const LocationEvent();
}

final class LocationUpdatedEvent extends LocationEvent {
  const LocationUpdatedEvent({required this.location});

  final Location location;
}

final class LocationFailedEvent extends LocationEvent {
  const LocationFailedEvent({required this.status, required this.message});

  final LocationStatus status;
  final String? message;
}

class GeoPlace {
  GeoPlace.fromHandle(this.nativeHandle);
  GeoPlace.borrowed(this.nativeHandle);
  final int nativeHandle;
  void dispose() => unsupported();
  String? get name => unsupported();
  String? get formattedAddress => unsupported();
  String? get country => unsupported();
  String? get countryCode => unsupported();
  String? get administrativeArea => unsupported();
  String? get locality => unsupported();
  String? get subLocality => unsupported();
  String? get thoroughfare => unsupported();
  String? get postalCode => unsupported();
  double get latitude => unsupported();
  double get longitude => unsupported();
}

class GeocodeSession {
  GeocodeSession.fromHandle(this.nativeHandle);
  GeocodeSession.borrowed(this.nativeHandle);
  final int nativeHandle;
  void dispose() => unsupported();
  LocationStatus get status => unsupported();
  String? get errorMessage => unsupported();
  List<GeoPlace> get places => unsupported();
}

class LocationManager {
  const LocationManager._();
  static const LocationManager instance = LocationManager._();
  bool isSupported() => unsupported();
  bool isGeocodingSupported() => unsupported();
  bool isLocationServiceEnabled() => unsupported();
  LocationRequestId requestSingleLocation(
    LocationOptions options,
    void Function(LocationQueryResult) callback,
  ) => unsupported();
  bool cancelSingleLocation(LocationRequestId requestId) => unsupported();
  bool isSingleLocationPending(LocationRequestId requestId) => unsupported();
  bool startUpdating(LocationOptions options) => unsupported();
  void stopUpdating() => unsupported();
  bool isUpdating() => unsupported();
  void reverseGeocode(
    double latitude,
    double longitude,
    String locale,
    void Function(GeocodeSession?) callback,
  ) => unsupported();
  void geocodeAddress(
    String address,
    String locale,
    void Function(GeocodeSession?) callback,
  ) => unsupported();
  ListenerId addListener(FutureOr<void> Function(LocationEvent) callback) =>
      unsupported();
  bool removeListener(ListenerId listenerId) => unsupported();
}

sealed class SensorEvent {
  const SensorEvent();

  SensorType get sensorType;
  int get sensorTimestampNs;
}

final class SensorVectorEvent extends SensorEvent {
  const SensorVectorEvent({
    required this.sensorType,
    required this.sensorTimestampNs,
    required this.x,
    required this.y,
    required this.z,
  });

  @override
  final SensorType sensorType;
  @override
  final int sensorTimestampNs;
  final double x;
  final double y;
  final double z;
}

final class SensorProximityEvent extends SensorEvent {
  const SensorProximityEvent({
    required this.sensorType,
    required this.sensorTimestampNs,
    required this.isNear,
    required this.distanceCm,
  });

  @override
  final SensorType sensorType;
  @override
  final int sensorTimestampNs;
  final bool isNear;
  final double distanceCm;
}

final class SensorScalarEvent extends SensorEvent {
  const SensorScalarEvent({
    required this.sensorType,
    required this.sensorTimestampNs,
    required this.value,
  });

  @override
  final SensorType sensorType;
  @override
  final int sensorTimestampNs;
  final double value;
}

class SensorManager {
  const SensorManager._();
  static const SensorManager instance = SensorManager._();
  bool isSupported() => unsupported();
  bool isSensorAvailable(SensorType type) => unsupported();
  bool startSensor(SensorType type, SensorSamplingRate rate) => unsupported();
  bool stopSensor(SensorType type) => unsupported();
  void stopAllSensors() => unsupported();
  bool isSensorActive(SensorType type) => unsupported();
  bool setProximityScreenOffEnabled(bool isEnabled) => unsupported();
  bool isProximityScreenOffEnabled() => unsupported();
  ListenerId addListener(FutureOr<void> Function(SensorEvent) callback) =>
      unsupported();
  bool removeListener(ListenerId listenerId) => unsupported();
}

class LaunchAtLogin {
  LaunchAtLogin.fromHandle(this.nativeHandle);
  LaunchAtLogin.borrowed(this.nativeHandle);
  final int nativeHandle;
  void dispose() => unsupported();
  static LaunchAtLogin? create() => unsupported();
  static LaunchAtLogin? createWithId(String id) => unsupported();
  static LaunchAtLogin? createWithIdAndDisplayName(
    String id,
    String displayName,
  ) => unsupported();
  static bool isSupported() => unsupported();
  String? get id => unsupported();
  String? get displayName => unsupported();
  bool setDisplayName(String displayName) => unsupported();
  bool setProgram(String executablePath, List<String> arguments) =>
      unsupported();
  String? get executablePath => unsupported();
  List<String> get arguments => unsupported();
  bool enable() => unsupported();
  bool disable() => unsupported();
  bool get isEnabled => unsupported();
}

class MessageDialog {
  MessageDialog.fromHandle(this.nativeHandle);
  MessageDialog.borrowed(this.nativeHandle);
  final int nativeHandle;
  void dispose() => unsupported();
  static MessageDialog? create(String title, String message) => unsupported();
  static bool isExtendedSupported() => unsupported();
  bool setButtons(String primary, String secondary, String close) =>
      unsupported();
  bool setDefaultButton(MessageDialogResult button) => unsupported();
  bool setParentWindow(Window? window) => unsupported();
  MessageDialogResult get result => unsupported();
  bool get isOpen => unsupported();
  bool setInputEnabled(bool enabled) => unsupported();
  bool setInputText(String text) => unsupported();
  String? get inputText => unsupported();
  bool setCheckbox(String label, bool checked) => unsupported();
  bool get isCheckboxChecked => unsupported();
  bool setProgress(double value) => unsupported();
  set title(String value) => unsupported();
  String? get title => unsupported();
  set message(String value) => unsupported();
  String? get message => unsupported();
  DialogModality get modality => unsupported();
  set modality(DialogModality value) => unsupported();
  bool open() => unsupported();
  void openAsync(void Function(bool) callback) => unsupported();
  bool close() => unsupported();
}

class FileDialog {
  FileDialog.fromHandle(this.nativeHandle);
  FileDialog.borrowed(this.nativeHandle);
  final int nativeHandle;
  void dispose() => unsupported();
  static FileDialog? create(FileDialogMode mode) => unsupported();
  static bool isSupported() => unsupported();
  static bool isModeSupported(FileDialogMode mode) => unsupported();
  bool setParentWindow(Window? window) => unsupported();
  bool setFileTypes(List<String> extensions) => unsupported();
  bool setSuggestedFileName(String name) => unsupported();
  bool setPrompt(String prompt) => unsupported();
  String? get prompt => unsupported();
  bool setMessage(String message) => unsupported();
  String? get message => unsupported();
  bool setCanCreateDirectories(bool canCreateDirectories) => unsupported();
  bool get canCreateDirectories => unsupported();
  DialogModality get modality => unsupported();
  set modality(DialogModality value) => unsupported();
  bool open() => unsupported();
  void openAsync(void Function(bool) callback) => unsupported();
  bool close() => unsupported();
  FileDialogResult get result => unsupported();
  List<String> get paths => unsupported();
  int get selectedFileCount => unsupported();
  String? getSelectedFileName(int index) => unsupported();
  String? getSelectedFileMimeType(int index) => unsupported();
  String? getSelectedFileDataBase64(int index) => unsupported();
  int getSelectedFileSize(int index) => unsupported();
  void copySelectedFileToPathAsync(
    int index,
    String destinationPath,
    void Function(bool) callback,
  ) => unsupported();
  void writeSavedFileFromPathAsync(
    String sourcePath,
    void Function(bool) callback,
  ) => unsupported();
  void clearSelectedFiles() => unsupported();
  String? get lastError => unsupported();
}

class PickedContact {
  PickedContact.fromHandle(this.nativeHandle);
  PickedContact.borrowed(this.nativeHandle);
  final int nativeHandle;
  void dispose() => unsupported();
  String? get identifier => unsupported();
  String? get displayName => unsupported();
  List<String> get phoneNumbers => unsupported();
  List<String> get emails => unsupported();
}

class ContactPickSession {
  ContactPickSession.fromHandle(this.nativeHandle);
  ContactPickSession.borrowed(this.nativeHandle);
  final int nativeHandle;
  void dispose() => unsupported();
  ContactPickStatus get status => unsupported();
  String? get errorMessage => unsupported();
  List<PickedContact> get contacts => unsupported();
}

class ContactPicker {
  const ContactPicker._();
  static const ContactPicker instance = ContactPicker._();
  bool isSupported() => unsupported();
  void pickContacts(
    bool allowMultiple,
    void Function(ContactPickSession?) callback,
  ) => unsupported();
}

class NotificationPermissionOptions {
  const NotificationPermissionOptions({
    required this.allowAlert,
    required this.allowSound,
    required this.allowBadge,
    required this.allowProvisional,
  });

  final bool allowAlert;
  final bool allowSound;
  final bool allowBadge;
  final bool allowProvisional;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is NotificationPermissionOptions &&
          other.allowAlert == allowAlert &&
          other.allowSound == allowSound &&
          other.allowBadge == allowBadge &&
          other.allowProvisional == allowProvisional);

  @override
  int get hashCode =>
      Object.hash(allowAlert, allowSound, allowBadge, allowProvisional);

  @override
  String toString() =>
      'NotificationPermissionOptions(allowAlert: $allowAlert, allowSound: $allowSound, allowBadge: $allowBadge, allowProvisional: $allowProvisional)';
}

class NotificationPermissionResult {
  const NotificationPermissionResult({required this.status});

  final NotificationPermissionStatus status;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is NotificationPermissionResult && other.status == status);

  @override
  int get hashCode => status.hashCode;

  @override
  String toString() => 'NotificationPermissionResult(status: $status)';
}

class NotificationChannel {
  const NotificationChannel({
    required this.id,
    required this.name,
    required this.description,
    required this.importance,
    required this.enableSound,
    required this.enableVibration,
    required this.showBadge,
  });

  final String? id;
  final String? name;
  final String? description;
  final NotificationImportance importance;
  final bool enableSound;
  final bool enableVibration;
  final bool showBadge;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is NotificationChannel &&
          other.id == id &&
          other.name == name &&
          other.description == description &&
          other.importance == importance &&
          other.enableSound == enableSound &&
          other.enableVibration == enableVibration &&
          other.showBadge == showBadge);

  @override
  int get hashCode => Object.hash(
    id,
    name,
    description,
    importance,
    enableSound,
    enableVibration,
    showBadge,
  );

  @override
  String toString() =>
      'NotificationChannel(id: $id, name: $name, description: $description, importance: $importance, enableSound: $enableSound, enableVibration: $enableVibration, showBadge: $showBadge)';
}

class NotificationRequest {
  const NotificationRequest({
    required this.tag,
    required this.title,
    required this.subtitle,
    required this.body,
    required this.channelId,
    required this.payload,
    this.actions = const [],
    required this.isSilent,
    required this.badgeNumber,
    required this.delayMs,
  });

  final String? tag;
  final String? title;
  final String? subtitle;
  final String? body;
  final String? channelId;
  final String? payload;
  final List<String> actions;
  final bool isSilent;
  final int badgeNumber;
  final int delayMs;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is NotificationRequest &&
          other.tag == tag &&
          other.title == title &&
          other.subtitle == subtitle &&
          other.body == body &&
          other.channelId == channelId &&
          other.payload == payload &&
          _listEquals(other.actions, actions) &&
          other.isSilent == isSilent &&
          other.badgeNumber == badgeNumber &&
          other.delayMs == delayMs);

  @override
  int get hashCode => Object.hash(
    tag,
    title,
    subtitle,
    body,
    channelId,
    payload,
    Object.hashAll(actions),
    isSilent,
    badgeNumber,
    delayMs,
  );

  @override
  String toString() =>
      'NotificationRequest(tag: $tag, title: $title, subtitle: $subtitle, body: $body, channelId: $channelId, payload: $payload, actions: $actions, isSilent: $isSilent, badgeNumber: $badgeNumber, delayMs: $delayMs)';

  static bool _listEquals<T>(List<T> a, List<T> b) {
    if (a.length != b.length) return false;
    for (var i = 0; i < a.length; i++) {
      if (a[i] != b[i]) return false;
    }
    return true;
  }
}

sealed class NotificationEvent {
  const NotificationEvent();
}

final class NotificationActivatedEvent extends NotificationEvent {
  const NotificationActivatedEvent({
    required this.argument,
    required this.tag,
    required this.actionIndex,
    required this.payload,
  });

  final String? argument;
  final String? tag;
  final int actionIndex;
  final String? payload;
}

final class NotificationShownEvent extends NotificationEvent {
  const NotificationShownEvent({required this.tag});

  final String? tag;
}

final class NotificationClosedEvent extends NotificationEvent {
  const NotificationClosedEvent({required this.tag, required this.reason});

  final String? tag;
  final NotificationCloseReason reason;
}

final class NotificationFailedEvent extends NotificationEvent {
  const NotificationFailedEvent({required this.tag, required this.message});

  final String? tag;
  final String? message;
}

class NotificationManager {
  const NotificationManager._();
  static const NotificationManager instance = NotificationManager._();
  bool isSupported() => unsupported();
  bool initialize() => unsupported();
  bool initializeForApp(
    String appName,
    NotificationShortcutPolicy shortcutPolicy,
  ) => unsupported();
  void shutdown() => unsupported();
  void getPermissionStatusAsync(
    void Function(NotificationPermissionResult) callback,
  ) => unsupported();
  void requestPermissionAsync(
    NotificationPermissionOptions options,
    void Function(NotificationPermissionResult) callback,
  ) => unsupported();
  bool registerChannel(NotificationChannel channel) => unsupported();
  void postAsync(NotificationRequest request, void Function(bool) callback) =>
      unsupported();
  bool show(String title, String message, String tag, String buttonLabel) =>
      unsupported();
  bool showLocal(
    String tag,
    String title,
    String subtitle,
    String message,
    bool isSilent,
    List<String> actions,
  ) => unsupported();
  bool remove(String tag) => unsupported();
  bool removeAll() => unsupported();
  String? getLastError() => unsupported();
  ListenerId addListener(FutureOr<void> Function(NotificationEvent) callback) =>
      unsupported();
  bool removeListener(ListenerId listenerId) => unsupported();
}

class ImageRGBABuffer {
  const ImageRGBABuffer({
    required this.width,
    required this.height,
    required this.pixels,
  });

  final int width;
  final int height;
  final Uint8List pixels;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ImageRGBABuffer &&
          other.width == width &&
          other.height == height &&
          _listEquals(other.pixels, pixels));

  @override
  int get hashCode => Object.hash(width, height, Object.hashAll(pixels));

  @override
  String toString() =>
      'ImageRGBABuffer(width: $width, height: $height, pixels: $pixels)';

  static bool _listEquals<T>(List<T> a, List<T> b) {
    if (a.length != b.length) return false;
    for (var i = 0; i < a.length; i++) {
      if (a[i] != b[i]) return false;
    }
    return true;
  }
}

class Image {
  Image.fromHandle(this.nativeHandle);
  Image.borrowed(this.nativeHandle);
  final int nativeHandle;
  void dispose() => unsupported();
  static Image? fromFile(String filePath) => unsupported();
  static Image? fromBase64(String base64Data) => unsupported();
  static Image? fromBytes(Uint8List data) => unsupported();
  Size get size => unsupported();
  String? get format => unsupported();
  String? toBase64() => unsupported();
  Uint8List toPngData() => unsupported();
  Image? makeThumbnail(int maxPixelSize) => unsupported();
  ImageRGBABuffer decodeOrientedRgba(int maxDimension) => unsupported();
  bool saveToFile(String filePath) => unsupported();
}

class MediaSaveResult {
  const MediaSaveResult({
    required this.status,
    required this.assetUri,
    required this.errorMessage,
  });

  final MediaSaveStatus status;
  final String? assetUri;
  final String? errorMessage;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MediaSaveResult &&
          other.status == status &&
          other.assetUri == assetUri &&
          other.errorMessage == errorMessage);

  @override
  int get hashCode => Object.hash(status, assetUri, errorMessage);

  @override
  String toString() =>
      'MediaSaveResult(status: $status, assetUri: $assetUri, errorMessage: $errorMessage)';
}

class MediaLibrary {
  const MediaLibrary._();
  static const MediaLibrary instance = MediaLibrary._();
  bool isSupported() => unsupported();
  void saveImage(
    Image? image,
    String albumName,
    void Function(MediaSaveResult) callback,
  ) => unsupported();
  void saveImageFile(
    String filePath,
    String albumName,
    void Function(MediaSaveResult) callback,
  ) => unsupported();
  void saveVideoFile(
    String filePath,
    String albumName,
    void Function(MediaSaveResult) callback,
  ) => unsupported();
}

class MediaPickOptions {
  const MediaPickOptions({
    required this.filter,
    required this.maxSelection,
    required this.includeLivePhoto,
    required this.maxDimensionPx,
    required this.imageQuality,
  });

  final MediaFilter filter;
  final int maxSelection;
  final bool includeLivePhoto;
  final int maxDimensionPx;
  final double imageQuality;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MediaPickOptions &&
          other.filter == filter &&
          other.maxSelection == maxSelection &&
          other.includeLivePhoto == includeLivePhoto &&
          other.maxDimensionPx == maxDimensionPx &&
          other.imageQuality == imageQuality);

  @override
  int get hashCode => Object.hash(
    filter,
    maxSelection,
    includeLivePhoto,
    maxDimensionPx,
    imageQuality,
  );

  @override
  String toString() =>
      'MediaPickOptions(filter: $filter, maxSelection: $maxSelection, includeLivePhoto: $includeLivePhoto, maxDimensionPx: $maxDimensionPx, imageQuality: $imageQuality)';
}

class CameraCaptureOptions {
  const CameraCaptureOptions({
    required this.captureType,
    required this.preferredCamera,
    required this.maxVideoDurationSeconds,
    required this.imageQuality,
  });

  final MediaType captureType;
  final CameraDevice preferredCamera;
  final double maxVideoDurationSeconds;
  final double imageQuality;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CameraCaptureOptions &&
          other.captureType == captureType &&
          other.preferredCamera == preferredCamera &&
          other.maxVideoDurationSeconds == maxVideoDurationSeconds &&
          other.imageQuality == imageQuality);

  @override
  int get hashCode => Object.hash(
    captureType,
    preferredCamera,
    maxVideoDurationSeconds,
    imageQuality,
  );

  @override
  String toString() =>
      'CameraCaptureOptions(captureType: $captureType, preferredCamera: $preferredCamera, maxVideoDurationSeconds: $maxVideoDurationSeconds, imageQuality: $imageQuality)';
}

class CameraCaptureResult {
  const CameraCaptureResult({
    required this.status,
    this.asset,
    required this.errorMessage,
  });

  final MediaPickStatus status;
  final MediaAsset? asset;
  final String? errorMessage;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CameraCaptureResult &&
          other.status == status &&
          other.asset == asset &&
          other.errorMessage == errorMessage);

  @override
  int get hashCode => Object.hash(status, asset, errorMessage);

  @override
  String toString() =>
      'CameraCaptureResult(status: $status, asset: $asset, errorMessage: $errorMessage)';
}

class MediaAsset {
  MediaAsset.fromHandle(this.nativeHandle);
  MediaAsset.borrowed(this.nativeHandle);
  final int nativeHandle;
  void dispose() => unsupported();
  MediaType get mediaType => unsupported();
  String? get sourceUri => unsupported();
  String? get localPath => unsupported();
  String? get fileName => unsupported();
  String? get mimeType => unsupported();
  int get byteSize => unsupported();
  Size get pixelSize => unsupported();
  double get duration => unsupported();
  String? get pairedVideoLocalPath => unsupported();
  void loadThumbnail(
    int maxDimensionPx,
    void Function(bool, Image?) callback,
  ) => unsupported();
  bool releaseLocalCopy() => unsupported();
}

class MediaPickSession {
  MediaPickSession.fromHandle(this.nativeHandle);
  MediaPickSession.borrowed(this.nativeHandle);
  final int nativeHandle;
  void dispose() => unsupported();
  MediaPickStatus get status => unsupported();
  String? get errorMessage => unsupported();
  List<MediaAsset> get assets => unsupported();
}

class MediaPicker {
  const MediaPicker._();
  static const MediaPicker instance = MediaPicker._();
  bool isSupported() => unsupported();
  bool isCameraSupported() => unsupported();
  void pickMedia(
    MediaPickOptions options,
    void Function(MediaPickSession?) callback,
  ) => unsupported();
  void captureFromCamera(
    CameraCaptureOptions options,
    void Function(CameraCaptureResult) callback,
  ) => unsupported();
}

class PermissionRequestItem {
  const PermissionRequestItem({required this.permission});

  final Permission permission;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PermissionRequestItem && other.permission == permission);

  @override
  int get hashCode => permission.hashCode;

  @override
  String toString() => 'PermissionRequestItem(permission: $permission)';
}

class PermissionResult {
  const PermissionResult({
    required this.permission,
    required this.status,
    required this.errorMessage,
  });

  final Permission permission;
  final PermissionStatus status;
  final String? errorMessage;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PermissionResult &&
          other.permission == permission &&
          other.status == status &&
          other.errorMessage == errorMessage);

  @override
  int get hashCode => Object.hash(permission, status, errorMessage);

  @override
  String toString() =>
      'PermissionResult(permission: $permission, status: $status, errorMessage: $errorMessage)';
}

class PermissionBatchResult {
  PermissionBatchResult.fromHandle(this.nativeHandle);
  PermissionBatchResult.borrowed(this.nativeHandle);
  final int nativeHandle;
  void dispose() => unsupported();
  List<Permission> get permissions => unsupported();
  List<PermissionStatus> get statuses => unsupported();
  PermissionStatus getStatusFor(Permission permission) => unsupported();
  bool get isAllGranted => unsupported();
  String? get errorMessage => unsupported();
}

class PermissionManager {
  const PermissionManager._();
  static const PermissionManager instance = PermissionManager._();
  bool isSupported() => unsupported();
  bool isPermissionSupported(Permission permission) => unsupported();
  PermissionStatus getStatus(Permission permission) => unsupported();
  bool isRationaleRecommended(Permission permission) => unsupported();
  void request(
    Permission permission,
    void Function(PermissionResult) callback,
  ) => unsupported();
  void requestMultiple(
    List<PermissionRequestItem> items,
    void Function(PermissionBatchResult?) callback,
  ) => unsupported();
  void openAppSettingsAsync(void Function(bool) callback) => unsupported();
}

class CaptureSource {
  CaptureSource.fromHandle(this.nativeHandle);
  CaptureSource.borrowed(this.nativeHandle);
  final int nativeHandle;
  void dispose() => unsupported();
  static CaptureSource? fromDisplay(Display? display) => unsupported();
  static CaptureSource? fromWindow(Window? window) => unsupported();
  CaptureSourceType get type => unsupported();
  String? get name => unsupported();
}

class ViewCaptureOptions {
  const ViewCaptureOptions({
    required this.method,
    this.windowSource,
    required this.clipToAncestors,
    required this.preserveTransparency,
    required this.includeCursor,
    required this.regionEnabled,
    required this.region,
  });

  final ViewCaptureMethod method;
  final CaptureSource? windowSource;
  final bool clipToAncestors;
  final bool preserveTransparency;
  final bool includeCursor;
  final bool regionEnabled;
  final Rectangle region;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ViewCaptureOptions &&
          other.method == method &&
          other.windowSource == windowSource &&
          other.clipToAncestors == clipToAncestors &&
          other.preserveTransparency == preserveTransparency &&
          other.includeCursor == includeCursor &&
          other.regionEnabled == regionEnabled &&
          other.region == region);

  @override
  int get hashCode => Object.hash(
    method,
    windowSource,
    clipToAncestors,
    preserveTransparency,
    includeCursor,
    regionEnabled,
    region,
  );

  @override
  String toString() =>
      'ViewCaptureOptions(method: $method, windowSource: $windowSource, clipToAncestors: $clipToAncestors, preserveTransparency: $preserveTransparency, includeCursor: $includeCursor, regionEnabled: $regionEnabled, region: $region)';
}

class ViewCaptureResult {
  const ViewCaptureResult({
    required this.status,
    required this.method,
    required this.viewBackend,
    this.image,
    required this.pixelSize,
    required this.scaleFactor,
    required this.pixelFormat,
    required this.colorSpace,
    required this.occlusionBehavior,
    required this.logicalBounds,
    required this.pixelBounds,
    required this.preservesTransparency,
    required this.errorMessage,
  });

  final ViewCaptureStatus status;
  final ViewCaptureMethod method;
  final ViewBackend viewBackend;
  final Image? image;
  final Size pixelSize;
  final double scaleFactor;
  final ViewCapturePixelFormat pixelFormat;
  final ViewCaptureColorSpace colorSpace;
  final ViewCaptureOcclusionBehavior occlusionBehavior;
  final Rectangle logicalBounds;
  final Rectangle pixelBounds;
  final bool preservesTransparency;
  final String? errorMessage;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ViewCaptureResult &&
          other.status == status &&
          other.method == method &&
          other.viewBackend == viewBackend &&
          other.image == image &&
          other.pixelSize == pixelSize &&
          other.scaleFactor == scaleFactor &&
          other.pixelFormat == pixelFormat &&
          other.colorSpace == colorSpace &&
          other.occlusionBehavior == occlusionBehavior &&
          other.logicalBounds == logicalBounds &&
          other.pixelBounds == pixelBounds &&
          other.preservesTransparency == preservesTransparency &&
          other.errorMessage == errorMessage);

  @override
  int get hashCode => Object.hash(
    status,
    method,
    viewBackend,
    image,
    pixelSize,
    scaleFactor,
    pixelFormat,
    colorSpace,
    occlusionBehavior,
    logicalBounds,
    pixelBounds,
    preservesTransparency,
    errorMessage,
  );

  @override
  String toString() =>
      'ViewCaptureResult(status: $status, method: $method, viewBackend: $viewBackend, image: $image, pixelSize: $pixelSize, scaleFactor: $scaleFactor, pixelFormat: $pixelFormat, colorSpace: $colorSpace, occlusionBehavior: $occlusionBehavior, logicalBounds: $logicalBounds, pixelBounds: $pixelBounds, preservesTransparency: $preservesTransparency, errorMessage: $errorMessage)';
}

class CaptureSourceSelectionOptions {
  const CaptureSourceSelectionOptions({
    required this.allowDisplays,
    required this.allowWindows,
    this.parentWindow,
  });

  final bool allowDisplays;
  final bool allowWindows;
  final Window? parentWindow;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CaptureSourceSelectionOptions &&
          other.allowDisplays == allowDisplays &&
          other.allowWindows == allowWindows &&
          other.parentWindow == parentWindow);

  @override
  int get hashCode => Object.hash(allowDisplays, allowWindows, parentWindow);

  @override
  String toString() =>
      'CaptureSourceSelectionOptions(allowDisplays: $allowDisplays, allowWindows: $allowWindows, parentWindow: $parentWindow)';
}

class ScreenCaptureOptions {
  const ScreenCaptureOptions({
    required this.includeCursor,
    required this.excludeOwnWindows,
    required this.cropEnabled,
    required this.crop,
  });

  final bool includeCursor;
  final bool excludeOwnWindows;
  final bool cropEnabled;
  final Rectangle crop;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ScreenCaptureOptions &&
          other.includeCursor == includeCursor &&
          other.excludeOwnWindows == excludeOwnWindows &&
          other.cropEnabled == cropEnabled &&
          other.crop == crop);

  @override
  int get hashCode =>
      Object.hash(includeCursor, excludeOwnWindows, cropEnabled, crop);

  @override
  String toString() =>
      'ScreenCaptureOptions(includeCursor: $includeCursor, excludeOwnWindows: $excludeOwnWindows, cropEnabled: $cropEnabled, crop: $crop)';
}

class ScreenCapturer {
  ScreenCapturer._();
  static bool isSupported() => unsupported();
  static bool hasPermission() => unsupported();
  static bool requestPermission() => unsupported();
  static bool openPermissionSettings() => unsupported();
  static bool isSourceSelectionSupported() => unsupported();
  static bool isDirectCaptureSupported(CaptureSourceType type) => unsupported();
  static void selectSource(
    CaptureSourceSelectionOptions options,
    void Function(bool, CaptureSource?) callback,
  ) => unsupported();
  static void capture(
    CaptureSource? source,
    ScreenCaptureOptions options,
    void Function(bool, Image?) callback,
  ) => unsupported();
  static bool isViewCaptureSupported(ViewCaptureMethod method) => unsupported();
  static bool isViewCaptureSupportedForBackend(
    ViewBackend backend,
    ViewCaptureMethod method,
  ) => unsupported();
  static ViewCaptureRequestId captureView(
    View? view,
    ViewCaptureOptions options,
    void Function(ViewCaptureResult) callback,
  ) => unsupported();
  static bool cancelViewCapture(ViewCaptureRequestId requestId) =>
      unsupported();
  static bool isViewCapturePending(ViewCaptureRequestId requestId) =>
      unsupported();
}

class ScreenRecordingOptions {
  const ScreenRecordingOptions({
    required this.capture,
    required this.frameRate,
    required this.videoBitrate,
  });

  final ScreenCaptureOptions capture;
  final double frameRate;
  final int videoBitrate;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ScreenRecordingOptions &&
          other.capture == capture &&
          other.frameRate == frameRate &&
          other.videoBitrate == videoBitrate);

  @override
  int get hashCode => Object.hash(capture, frameRate, videoBitrate);

  @override
  String toString() =>
      'ScreenRecordingOptions(capture: $capture, frameRate: $frameRate, videoBitrate: $videoBitrate)';
}

sealed class ScreenRecordingEvent {
  const ScreenRecordingEvent();
}

final class ScreenRecordingStartedEvent extends ScreenRecordingEvent {
  const ScreenRecordingStartedEvent();
}

final class ScreenRecordingCompletedEvent extends ScreenRecordingEvent {
  const ScreenRecordingCompletedEvent({
    required this.filePath,
    required this.duration,
  });

  final String? filePath;
  final double duration;
}

final class ScreenRecordingCancelledEvent extends ScreenRecordingEvent {
  const ScreenRecordingCancelledEvent();
}

final class ScreenRecordingFailedEvent extends ScreenRecordingEvent {
  const ScreenRecordingFailedEvent({required this.message});

  final String? message;
}

class ScreenRecorder {
  ScreenRecorder.fromHandle(this.nativeHandle);
  ScreenRecorder.borrowed(this.nativeHandle);
  final int nativeHandle;
  void dispose() => unsupported();
  static ScreenRecorder? create() => unsupported();
  static bool isSupported() => unsupported();
  bool start(
    CaptureSource? source,
    String filePath,
    ScreenRecordingOptions options,
  ) => unsupported();
  bool stop() => unsupported();
  bool cancel() => unsupported();
  ScreenRecordingState get state => unsupported();
  bool get isActive => unsupported();
  double get duration => unsupported();
  String? get filePath => unsupported();
  ListenerId addListener(
    FutureOr<void> Function(ScreenRecordingEvent) callback,
  ) => unsupported();
  bool removeListener(ListenerId listenerId) => unsupported();
}

class AudioCaptureOptions {
  const AudioCaptureOptions({
    required this.processId,
    required this.applicationIdentifier,
    required this.excludeOwnAudio,
    required this.sampleRate,
    required this.channelCount,
    required this.deliverOnAudioThread,
  });

  final int processId;
  final String? applicationIdentifier;
  final bool excludeOwnAudio;
  final int sampleRate;
  final int channelCount;
  final bool deliverOnAudioThread;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AudioCaptureOptions &&
          other.processId == processId &&
          other.applicationIdentifier == applicationIdentifier &&
          other.excludeOwnAudio == excludeOwnAudio &&
          other.sampleRate == sampleRate &&
          other.channelCount == channelCount &&
          other.deliverOnAudioThread == deliverOnAudioThread);

  @override
  int get hashCode => Object.hash(
    processId,
    applicationIdentifier,
    excludeOwnAudio,
    sampleRate,
    channelCount,
    deliverOnAudioThread,
  );

  @override
  String toString() =>
      'AudioCaptureOptions(processId: $processId, applicationIdentifier: $applicationIdentifier, excludeOwnAudio: $excludeOwnAudio, sampleRate: $sampleRate, channelCount: $channelCount, deliverOnAudioThread: $deliverOnAudioThread)';
}

sealed class AudioCaptureEvent {
  const AudioCaptureEvent();
}

final class AudioCaptureSamplesEvent extends AudioCaptureEvent {
  const AudioCaptureSamplesEvent({required this.pcmBase64});

  final String? pcmBase64;
}

final class AudioCaptureStoppedEvent extends AudioCaptureEvent {
  const AudioCaptureStoppedEvent({required this.message});

  final String? message;
}

class AudioCapturer {
  AudioCapturer.fromHandle(this.nativeHandle);
  AudioCapturer.borrowed(this.nativeHandle);
  final int nativeHandle;
  void dispose() => unsupported();
  static AudioCapturer? create() => unsupported();
  static bool isSupported() => unsupported();
  static bool isApplicationCaptureSupported() => unsupported();
  static bool isOwnAudioExclusionSupported() => unsupported();
  static List<RunningApplication> getRunningApplications() => unsupported();
  bool setPcmCallback(void Function(Uint8List) callback) => unsupported();
  bool clearPcmCallback() => unsupported();
  bool start(int processId, bool excludeOwnAudio) => unsupported();
  bool startWithOptions(AudioCaptureOptions options) => unsupported();
  bool pause() => unsupported();
  bool resume() => unsupported();
  bool stop() => unsupported();
  bool get isActive => unsupported();
  bool get isPaused => unsupported();
  int get sampleRate => unsupported();
  int get channelCount => unsupported();
  ListenerId addListener(FutureOr<void> Function(AudioCaptureEvent) callback) =>
      unsupported();
  bool removeListener(ListenerId listenerId) => unsupported();
}

sealed class AudioSessionEvent {
  const AudioSessionEvent();
}

final class AudioSessionInterruptedEvent extends AudioSessionEvent {
  const AudioSessionInterruptedEvent({
    required this.interruptionType,
    required this.shouldResume,
  });

  final AudioInterruptionType interruptionType;
  final bool shouldResume;
}

final class AudioSessionRouteChangedEvent extends AudioSessionEvent {
  const AudioSessionRouteChangedEvent({
    required this.reason,
    required this.currentRoute,
  });

  final AudioRouteChangeReason reason;
  final AudioRoute currentRoute;
}

class AudioSession {
  const AudioSession._();
  static const AudioSession instance = AudioSession._();
  bool isSupported() => unsupported();
  bool configure(AudioSessionCategory category, bool duckOthers) =>
      unsupported();
  AudioSessionCategory getCategory() => unsupported();
  bool setActive(bool isActive) => unsupported();
  bool isActive() => unsupported();
  bool setSpeakerphoneOn(bool isSpeakerphoneOn) => unsupported();
  bool isSpeakerphoneOn() => unsupported();
  AudioRoute getCurrentRoute() => unsupported();
  ListenerId addListener(FutureOr<void> Function(AudioSessionEvent) callback) =>
      unsupported();
  bool removeListener(ListenerId listenerId) => unsupported();
}

sealed class AudioPlayerEvent {
  const AudioPlayerEvent();
}

final class AudioPlayerStateChangedEvent extends AudioPlayerEvent {
  const AudioPlayerStateChangedEvent({required this.state});

  final AudioPlayerState state;
}

final class AudioPlayerCompletedEvent extends AudioPlayerEvent {
  const AudioPlayerCompletedEvent();
}

final class AudioPlayerFailedEvent extends AudioPlayerEvent {
  const AudioPlayerFailedEvent({required this.message});

  final String? message;
}

class AudioPlayer {
  AudioPlayer.fromHandle(this.nativeHandle);
  AudioPlayer.borrowed(this.nativeHandle);
  final int nativeHandle;
  void dispose() => unsupported();
  static AudioPlayer? create() => unsupported();
  static bool isSupported() => unsupported();
  bool setSourceFile(String filePath) => unsupported();
  bool setSourceUrl(String url) => unsupported();
  bool play() => unsupported();
  bool pause() => unsupported();
  bool stop() => unsupported();
  bool seek(double positionSeconds) => unsupported();
  set volume(double value) => unsupported();
  double get volume => unsupported();
  bool setPlaybackRate(double rate) => unsupported();
  double get playbackRate => unsupported();
  set isLooping(bool value) => unsupported();
  bool get isLooping => unsupported();
  double get duration => unsupported();
  double get position => unsupported();
  AudioPlayerState get state => unsupported();
  bool get isPlaying => unsupported();
  ListenerId addListener(FutureOr<void> Function(AudioPlayerEvent) callback) =>
      unsupported();
  bool removeListener(ListenerId listenerId) => unsupported();
}

class AudioFileRecordOptions {
  const AudioFileRecordOptions({
    required this.outputPath,
    required this.format,
    required this.sampleRate,
    required this.channels,
    required this.bitRate,
    required this.meterIntervalMs,
  });

  final String? outputPath;
  final AudioRecordFormat format;
  final int sampleRate;
  final int channels;
  final int bitRate;
  final int meterIntervalMs;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AudioFileRecordOptions &&
          other.outputPath == outputPath &&
          other.format == format &&
          other.sampleRate == sampleRate &&
          other.channels == channels &&
          other.bitRate == bitRate &&
          other.meterIntervalMs == meterIntervalMs);

  @override
  int get hashCode => Object.hash(
    outputPath,
    format,
    sampleRate,
    channels,
    bitRate,
    meterIntervalMs,
  );

  @override
  String toString() =>
      'AudioFileRecordOptions(outputPath: $outputPath, format: $format, sampleRate: $sampleRate, channels: $channels, bitRate: $bitRate, meterIntervalMs: $meterIntervalMs)';
}

class AudioStreamRecordOptions {
  const AudioStreamRecordOptions({
    required this.sampleRate,
    required this.channels,
    required this.frameDurationMs,
    required this.meterIntervalMs,
  });

  final int sampleRate;
  final int channels;
  final int frameDurationMs;
  final int meterIntervalMs;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AudioStreamRecordOptions &&
          other.sampleRate == sampleRate &&
          other.channels == channels &&
          other.frameDurationMs == frameDurationMs &&
          other.meterIntervalMs == meterIntervalMs);

  @override
  int get hashCode =>
      Object.hash(sampleRate, channels, frameDurationMs, meterIntervalMs);

  @override
  String toString() =>
      'AudioStreamRecordOptions(sampleRate: $sampleRate, channels: $channels, frameDurationMs: $frameDurationMs, meterIntervalMs: $meterIntervalMs)';
}

sealed class AudioRecorderEvent {
  const AudioRecorderEvent();
}

final class AudioRecorderStartedEvent extends AudioRecorderEvent {
  const AudioRecorderStartedEvent();
}

final class AudioRecorderSamplesEvent extends AudioRecorderEvent {
  const AudioRecorderSamplesEvent({
    required this.pcmBase64,
    required this.sampleRate,
    required this.channels,
    required this.frameCount,
  });

  final String? pcmBase64;
  final int sampleRate;
  final int channels;
  final int frameCount;
}

final class AudioRecorderMeterEvent extends AudioRecorderEvent {
  const AudioRecorderMeterEvent({
    required this.peakDecibels,
    required this.rmsDecibels,
  });

  final double peakDecibels;
  final double rmsDecibels;
}

final class AudioRecorderCompletedEvent extends AudioRecorderEvent {
  const AudioRecorderCompletedEvent({
    required this.filePath,
    required this.duration,
  });

  final String? filePath;
  final double duration;
}

final class AudioRecorderCancelledEvent extends AudioRecorderEvent {
  const AudioRecorderCancelledEvent();
}

final class AudioRecorderFailedEvent extends AudioRecorderEvent {
  const AudioRecorderFailedEvent({required this.message});

  final String? message;
}

class AudioRecorder {
  AudioRecorder.fromHandle(this.nativeHandle);
  AudioRecorder.borrowed(this.nativeHandle);
  final int nativeHandle;
  void dispose() => unsupported();
  static AudioRecorder? create() => unsupported();
  static bool isSupported() => unsupported();
  static bool isFormatSupported(AudioRecordFormat format) => unsupported();
  bool startToFile(AudioFileRecordOptions options) => unsupported();
  bool startStream(AudioStreamRecordOptions options) => unsupported();
  bool pause() => unsupported();
  bool resume() => unsupported();
  bool stop() => unsupported();
  bool cancel() => unsupported();
  AudioRecorderState get state => unsupported();
  bool get isActive => unsupported();
  double get duration => unsupported();
  ListenerId addListener(
    FutureOr<void> Function(AudioRecorderEvent) callback,
  ) => unsupported();
  bool removeListener(ListenerId listenerId) => unsupported();
}

class SpeechSynthesisOptions {
  const SpeechSynthesisOptions({
    required this.language,
    required this.voiceId,
    required this.rate,
    required this.pitch,
    required this.volume,
  });

  final String? language;
  final String? voiceId;
  final double rate;
  final double pitch;
  final double volume;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SpeechSynthesisOptions &&
          other.language == language &&
          other.voiceId == voiceId &&
          other.rate == rate &&
          other.pitch == pitch &&
          other.volume == volume);

  @override
  int get hashCode => Object.hash(language, voiceId, rate, pitch, volume);

  @override
  String toString() =>
      'SpeechSynthesisOptions(language: $language, voiceId: $voiceId, rate: $rate, pitch: $pitch, volume: $volume)';
}

sealed class SpeechSynthesizerEvent {
  const SpeechSynthesizerEvent();
}

final class SpeechSynthesizerStateChangedEvent extends SpeechSynthesizerEvent {
  const SpeechSynthesizerStateChangedEvent({required this.state});

  final SpeechSynthesizerState state;
}

final class SpeechSynthesizerCompletedEvent extends SpeechSynthesizerEvent {
  const SpeechSynthesizerCompletedEvent();
}

final class SpeechSynthesizerCancelledEvent extends SpeechSynthesizerEvent {
  const SpeechSynthesizerCancelledEvent();
}

final class SpeechSynthesizerFailedEvent extends SpeechSynthesizerEvent {
  const SpeechSynthesizerFailedEvent({required this.message});

  final String? message;
}

class SpeechVoice {
  SpeechVoice.fromHandle(this.nativeHandle);
  SpeechVoice.borrowed(this.nativeHandle);
  final int nativeHandle;
  void dispose() => unsupported();
  String? get id => unsupported();
  String? get name => unsupported();
  String? get language => unsupported();
}

class SpeechSynthesizer {
  SpeechSynthesizer.fromHandle(this.nativeHandle);
  SpeechSynthesizer.borrowed(this.nativeHandle);
  final int nativeHandle;
  void dispose() => unsupported();
  static SpeechSynthesizer? create() => unsupported();
  static bool isSupported() => unsupported();
  bool speak(String text, SpeechSynthesisOptions options) => unsupported();
  bool stop() => unsupported();
  bool pause() => unsupported();
  bool resume() => unsupported();
  bool get isSpeaking => unsupported();
  bool get isPaused => unsupported();
  SpeechSynthesizerState get state => unsupported();
  List<SpeechVoice> get availableVoices => unsupported();
  ListenerId addListener(
    FutureOr<void> Function(SpeechSynthesizerEvent) callback,
  ) => unsupported();
  bool removeListener(ListenerId listenerId) => unsupported();
}

class SpeechAuthorizationResult {
  const SpeechAuthorizationResult({required this.status});

  final SpeechAuthorizationStatus status;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SpeechAuthorizationResult && other.status == status);

  @override
  int get hashCode => status.hashCode;

  @override
  String toString() => 'SpeechAuthorizationResult(status: $status)';
}

class SpeechRecognitionOptions {
  const SpeechRecognitionOptions({
    required this.language,
    required this.reportPartialResults,
    required this.enableAudioLevel,
  });

  final String? language;
  final bool reportPartialResults;
  final bool enableAudioLevel;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SpeechRecognitionOptions &&
          other.language == language &&
          other.reportPartialResults == reportPartialResults &&
          other.enableAudioLevel == enableAudioLevel);

  @override
  int get hashCode =>
      Object.hash(language, reportPartialResults, enableAudioLevel);

  @override
  String toString() =>
      'SpeechRecognitionOptions(language: $language, reportPartialResults: $reportPartialResults, enableAudioLevel: $enableAudioLevel)';
}

sealed class SpeechRecognizerEvent {
  const SpeechRecognizerEvent();
}

final class SpeechRecognitionPartialEvent extends SpeechRecognizerEvent {
  const SpeechRecognitionPartialEvent({required this.transcript});

  final String? transcript;
}

final class SpeechRecognitionFinalEvent extends SpeechRecognizerEvent {
  const SpeechRecognitionFinalEvent({required this.transcript});

  final String? transcript;
}

final class SpeechRecognitionAudioLevelEvent extends SpeechRecognizerEvent {
  const SpeechRecognitionAudioLevelEvent({required this.level});

  final double level;
}

final class SpeechRecognitionInterruptedEvent extends SpeechRecognizerEvent {
  const SpeechRecognitionInterruptedEvent({required this.partialTranscript});

  final String? partialTranscript;
}

final class SpeechRecognitionFailedEvent extends SpeechRecognizerEvent {
  const SpeechRecognitionFailedEvent({
    required this.errorCode,
    required this.errorMessage,
    required this.partialTranscript,
  });

  final SpeechRecognizerErrorCode errorCode;
  final String? errorMessage;
  final String? partialTranscript;
}

class SpeechRecognizer {
  SpeechRecognizer.fromHandle(this.nativeHandle);
  SpeechRecognizer.borrowed(this.nativeHandle);
  final int nativeHandle;
  void dispose() => unsupported();
  static SpeechRecognizer? create() => unsupported();
  static bool isSupported() => unsupported();
  SpeechAuthorizationStatus get authorizationStatus => unsupported();
  void requestAuthorization(
    void Function(SpeechAuthorizationResult) callback,
  ) => unsupported();
  bool start(SpeechRecognitionOptions options) => unsupported();
  void stop() => unsupported();
  void cancel() => unsupported();
  bool get isListening => unsupported();
  String? get transcript => unsupported();
  double get audioLevel => unsupported();
  ListenerId addListener(
    FutureOr<void> Function(SpeechRecognizerEvent) callback,
  ) => unsupported();
  bool removeListener(ListenerId listenerId) => unsupported();
}

class Haptics {
  const Haptics._();
  static const Haptics instance = Haptics._();
  bool isSupported() => unsupported();
  bool isCustomVibrationSupported() => unsupported();
  void prepare() => unsupported();
  bool impact(HapticImpactStyle style) => unsupported();
  bool notify(HapticNotificationType type) => unsupported();
  bool selectionChanged() => unsupported();
  bool vibrate(int durationMs, double intensity) => unsupported();
  void cancel() => unsupported();
}

class ShareContent {
  const ShareContent({
    this.text,
    this.url,
    this.title,
    this.image,
    this.filePaths = const [],
    required this.mimeType,
    this.parentWindow,
  });

  final String? text;
  final String? url;
  final String? title;
  final Image? image;
  final List<String> filePaths;
  final String? mimeType;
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
}

class ShareResult {
  const ShareResult({
    required this.status,
    required this.chosenTarget,
    required this.errorMessage,
  });

  final ShareStatus status;
  final String? chosenTarget;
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
}

class ShareManager {
  const ShareManager._();
  static const ShareManager instance = ShareManager._();
  bool isSupported() => unsupported();
  void share(ShareContent content, void Function(ShareResult) callback) =>
      unsupported();
  void shareAnchored(
    ShareContent content,
    Rectangle anchorRect,
    void Function(ShareResult) callback,
  ) => unsupported();
}

class NowPlayingMetadata {
  const NowPlayingMetadata({
    required this.title,
    required this.artist,
    required this.album,
    required this.durationSeconds,
    required this.elapsedSeconds,
    required this.playbackRate,
    this.artwork,
  });

  final String? title;
  final String? artist;
  final String? album;
  final double durationSeconds;
  final double elapsedSeconds;
  final double playbackRate;
  final Image? artwork;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is NowPlayingMetadata &&
          other.title == title &&
          other.artist == artist &&
          other.album == album &&
          other.durationSeconds == durationSeconds &&
          other.elapsedSeconds == elapsedSeconds &&
          other.playbackRate == playbackRate &&
          other.artwork == artwork);

  @override
  int get hashCode => Object.hash(
    title,
    artist,
    album,
    durationSeconds,
    elapsedSeconds,
    playbackRate,
    artwork,
  );

  @override
  String toString() =>
      'NowPlayingMetadata(title: $title, artist: $artist, album: $album, durationSeconds: $durationSeconds, elapsedSeconds: $elapsedSeconds, playbackRate: $playbackRate, artwork: $artwork)';
}

sealed class MediaSessionEvent {
  const MediaSessionEvent();
}

final class MediaRemoteCommandEvent extends MediaSessionEvent {
  const MediaRemoteCommandEvent({
    required this.command,
    required this.seekPositionSeconds,
  });

  final MediaRemoteCommand command;
  final double seekPositionSeconds;
}

class MediaSession {
  const MediaSession._();
  static const MediaSession instance = MediaSession._();
  bool isSupported() => unsupported();
  void setMetadata(NowPlayingMetadata metadata) => unsupported();
  void setPlaybackState(MediaPlaybackState state) => unsupported();
  MediaPlaybackState getPlaybackState() => unsupported();
  void setCommandEnabled(MediaRemoteCommand command, bool isEnabled) =>
      unsupported();
  bool isCommandEnabled(MediaRemoteCommand command) => unsupported();
  bool setActive(bool isActive) => unsupported();
  bool isActive() => unsupported();
  void clear() => unsupported();
  ListenerId addListener(FutureOr<void> Function(MediaSessionEvent) callback) =>
      unsupported();
  bool removeListener(ListenerId listenerId) => unsupported();
}

sealed class BlePeripheralEvent {
  const BlePeripheralEvent();
}

final class BleConnectionStateChangedEvent extends BlePeripheralEvent {
  const BleConnectionStateChangedEvent({required this.state});

  final BleConnectionState state;
}

final class BleCharacteristicChangedEvent extends BlePeripheralEvent {
  const BleCharacteristicChangedEvent({
    required this.serviceUuid,
    required this.characteristicUuid,
    required this.valueBase64,
  });

  final String? serviceUuid;
  final String? characteristicUuid;
  final String? valueBase64;
}

sealed class BleEvent {
  const BleEvent();
}

final class BleStateChangedEvent extends BleEvent {
  const BleStateChangedEvent({required this.state});

  final BleAdapterState state;
}

final class BlePeripheralDiscoveredEvent extends BleEvent {
  const BlePeripheralDiscoveredEvent({
    required this.peripheral,
    required this.rssi,
    required this.serviceUuids,
  });

  final BlePeripheral peripheral;
  final int rssi;
  final List<String> serviceUuids;
}

class BlePeripheral {
  BlePeripheral.fromHandle(this.nativeHandle);
  BlePeripheral.borrowed(this.nativeHandle);
  final int nativeHandle;
  void dispose() => unsupported();
  String? get identifier => unsupported();
  String? get name => unsupported();
  int get rssi => unsupported();
  BleConnectionState get connectionState => unsupported();
  int get mtu => unsupported();
  void connect(void Function(bool) callback) => unsupported();
  void disconnect() => unsupported();
  void discoverServices(void Function(bool, List<String>) callback) =>
      unsupported();
  void discoverCharacteristics(
    String serviceUuid,
    void Function(bool, List<String>) callback,
  ) => unsupported();
  void readCharacteristicBase64(
    String serviceUuid,
    String characteristicUuid,
    void Function(bool, String?) callback,
  ) => unsupported();
  void writeCharacteristicBase64(
    String serviceUuid,
    String characteristicUuid,
    String valueBase64,
    bool withResponse,
    void Function(bool) callback,
  ) => unsupported();
  void setCharacteristicNotification(
    String serviceUuid,
    String characteristicUuid,
    bool enabled,
    void Function(bool) callback,
  ) => unsupported();
  Future<List<String>> discoverServicesAsync() => unsupported();
  ListenerId addListener(
    FutureOr<void> Function(BlePeripheralEvent) callback,
  ) => unsupported();
  bool removeListener(ListenerId listenerId) => unsupported();
}

class BleCentralManager {
  const BleCentralManager._();
  static const BleCentralManager instance = BleCentralManager._();
  bool isSupported() => unsupported();
  BleAdapterState getState() => unsupported();
  bool startScan(List<String> serviceUuids) => unsupported();
  void stopScan() => unsupported();
  bool isScanning() => unsupported();
  BlePeripheral? getPeripheral(String identifier) => unsupported();
  List<BlePeripheral> getConnectedPeripherals() => unsupported();
  ListenerId addListener(FutureOr<void> Function(BleEvent) callback) =>
      unsupported();
  bool removeListener(ListenerId listenerId) => unsupported();
}

class NfcNdefRecord {
  const NfcNdefRecord({
    required this.tnf,
    required this.typeBase64,
    required this.idBase64,
    required this.payloadBase64,
    required this.decodedTextOrUri,
  });

  final NfcTnfType tnf;
  final String? typeBase64;
  final String? idBase64;
  final String? payloadBase64;
  final String? decodedTextOrUri;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is NfcNdefRecord &&
          other.tnf == tnf &&
          other.typeBase64 == typeBase64 &&
          other.idBase64 == idBase64 &&
          other.payloadBase64 == payloadBase64 &&
          other.decodedTextOrUri == decodedTextOrUri);

  @override
  int get hashCode =>
      Object.hash(tnf, typeBase64, idBase64, payloadBase64, decodedTextOrUri);

  @override
  String toString() =>
      'NfcNdefRecord(tnf: $tnf, typeBase64: $typeBase64, idBase64: $idBase64, payloadBase64: $payloadBase64, decodedTextOrUri: $decodedTextOrUri)';
}

sealed class NfcEvent {
  const NfcEvent();
}

final class NfcTagDiscoveredEvent extends NfcEvent {
  const NfcTagDiscoveredEvent({required this.tag});

  final NfcTag tag;
}

final class NfcSessionStoppedEvent extends NfcEvent {
  const NfcSessionStoppedEvent({required this.reason, required this.message});

  final NfcSessionStopReason reason;
  final String? message;
}

class NfcTag {
  NfcTag.fromHandle(this.nativeHandle);
  NfcTag.borrowed(this.nativeHandle);
  final int nativeHandle;
  void dispose() => unsupported();
  String? get identifierHex => unsupported();
  bool get isWritable => unsupported();
  int get maxCapacityBytes => unsupported();
  int get recordCount => unsupported();
  NfcNdefRecord getRecordAt(int index) => unsupported();
  void writeNdef(List<NfcNdefRecord> records, void Function(bool) callback) =>
      unsupported();
}

class NfcManager {
  const NfcManager._();
  static const NfcManager instance = NfcManager._();
  bool isSupported() => unsupported();
  bool isNdefWriteSupported() => unsupported();
  bool isEnabled() => unsupported();
  bool startTagSession(String alertMessage, bool invalidateAfterFirstRead) =>
      unsupported();
  void setSessionAlertMessage(String alertMessage) => unsupported();
  void stopTagSession() => unsupported();
  bool isSessionActive() => unsupported();
  ListenerId addListener(FutureOr<void> Function(NfcEvent) callback) =>
      unsupported();
  bool removeListener(ListenerId listenerId) => unsupported();
}

class BackgroundTaskManager {
  const BackgroundTaskManager._();
  static const BackgroundTaskManager instance = BackgroundTaskManager._();
  bool isSupported() => unsupported();
  BackgroundTaskId beginTask(String reason, void Function() onExpiration) =>
      unsupported();
  bool endTask(BackgroundTaskId taskId) => unsupported();
  int getRemainingTimeMs(BackgroundTaskId taskId) => unsupported();
}

class WindowShape {
  WindowShape.fromHandle(this.nativeHandle);
  WindowShape.borrowed(this.nativeHandle);
  final int nativeHandle;
  void dispose() => unsupported();
  static WindowShape? create() => unsupported();
  bool addPoint(Point point) => unsupported();
  void clear() => unsupported();
  int get pointCount => unsupported();
  Point getPointAt(int index) => unsupported();
}

class WindowShadow {
  WindowShadow.fromHandle(this.nativeHandle);
  WindowShadow.borrowed(this.nativeHandle);
  final int nativeHandle;
  void dispose() => unsupported();
  static WindowShadow? create() => unsupported();
  set color(Color value) => unsupported();
  Color get color => unsupported();
  bool setBlurRadius(double radius) => unsupported();
  double get blurRadius => unsupported();
  bool setOffset(Point offset) => unsupported();
  Point get offset => unsupported();
}

class TextRange {
  const TextRange({required this.start, required this.length});

  final int start;
  final int length;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TextRange && other.start == start && other.length == length);

  @override
  int get hashCode => Object.hash(start, length);

  @override
  String toString() => 'TextRange(start: $start, length: $length)';
}

class TextMeasureOptions {
  const TextMeasureOptions({
    required this.fontFamily,
    required this.fontSize,
    required this.fontWeight,
    required this.italic,
    required this.maxWidth,
    required this.lineLimit,
    required this.lineSpacing,
    required this.tracking,
    required this.truncationMode,
  });

  final String? fontFamily;
  final double fontSize;
  final int fontWeight;
  final bool italic;
  final double maxWidth;
  final int lineLimit;
  final double lineSpacing;
  final double tracking;
  final TextTruncationMode truncationMode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TextMeasureOptions &&
          other.fontFamily == fontFamily &&
          other.fontSize == fontSize &&
          other.fontWeight == fontWeight &&
          other.italic == italic &&
          other.maxWidth == maxWidth &&
          other.lineLimit == lineLimit &&
          other.lineSpacing == lineSpacing &&
          other.tracking == tracking &&
          other.truncationMode == truncationMode);

  @override
  int get hashCode => Object.hash(
    fontFamily,
    fontSize,
    fontWeight,
    italic,
    maxWidth,
    lineLimit,
    lineSpacing,
    tracking,
    truncationMode,
  );

  @override
  String toString() =>
      'TextMeasureOptions(fontFamily: $fontFamily, fontSize: $fontSize, fontWeight: $fontWeight, italic: $italic, maxWidth: $maxWidth, lineLimit: $lineLimit, lineSpacing: $lineSpacing, tracking: $tracking, truncationMode: $truncationMode)';
}

class FontMetricsOptions {
  const FontMetricsOptions({
    required this.fontFamily,
    required this.fontSize,
    required this.fontWeight,
    required this.italic,
  });

  final String? fontFamily;
  final double fontSize;
  final int fontWeight;
  final bool italic;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FontMetricsOptions &&
          other.fontFamily == fontFamily &&
          other.fontSize == fontSize &&
          other.fontWeight == fontWeight &&
          other.italic == italic);

  @override
  int get hashCode => Object.hash(fontFamily, fontSize, fontWeight, italic);

  @override
  String toString() =>
      'FontMetricsOptions(fontFamily: $fontFamily, fontSize: $fontSize, fontWeight: $fontWeight, italic: $italic)';
}

class FontMetrics {
  const FontMetrics({
    required this.valid,
    required this.isFallback,
    required this.resolvedFamily,
    required this.fontSize,
    required this.ascent,
    required this.descent,
    required this.leading,
    required this.lineHeight,
    required this.capHeight,
    required this.xHeight,
  });

  final bool valid;
  final bool isFallback;
  final String? resolvedFamily;
  final double fontSize;
  final double ascent;
  final double descent;
  final double leading;
  final double lineHeight;
  final double capHeight;
  final double xHeight;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FontMetrics &&
          other.valid == valid &&
          other.isFallback == isFallback &&
          other.resolvedFamily == resolvedFamily &&
          other.fontSize == fontSize &&
          other.ascent == ascent &&
          other.descent == descent &&
          other.leading == leading &&
          other.lineHeight == lineHeight &&
          other.capHeight == capHeight &&
          other.xHeight == xHeight);

  @override
  int get hashCode => Object.hash(
    valid,
    isFallback,
    resolvedFamily,
    fontSize,
    ascent,
    descent,
    leading,
    lineHeight,
    capHeight,
    xHeight,
  );

  @override
  String toString() =>
      'FontMetrics(valid: $valid, isFallback: $isFallback, resolvedFamily: $resolvedFamily, fontSize: $fontSize, ascent: $ascent, descent: $descent, leading: $leading, lineHeight: $lineHeight, capHeight: $capHeight, xHeight: $xHeight)';
}

class ViewFrameUpdate {
  const ViewFrameUpdate({required this.viewId, required this.frame});

  final ViewId viewId;
  final Rectangle frame;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ViewFrameUpdate &&
          other.viewId == viewId &&
          other.frame == frame);

  @override
  int get hashCode => Object.hash(viewId, frame);

  @override
  String toString() => 'ViewFrameUpdate(viewId: $viewId, frame: $frame)';
}

class TextRun {
  const TextRun({
    required this.text,
    required this.fontFamily,
    required this.fontSize,
    required this.fontWeight,
    required this.italic,
    required this.underline,
    required this.strikethrough,
    required this.hasForeground,
    required this.foreground,
    required this.tracking,
    required this.linkIndex,
  });

  final String? text;
  final String? fontFamily;
  final double fontSize;
  final int fontWeight;
  final bool italic;
  final bool underline;
  final bool strikethrough;
  final bool hasForeground;
  final Color foreground;
  final double tracking;
  final int linkIndex;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TextRun &&
          other.text == text &&
          other.fontFamily == fontFamily &&
          other.fontSize == fontSize &&
          other.fontWeight == fontWeight &&
          other.italic == italic &&
          other.underline == underline &&
          other.strikethrough == strikethrough &&
          other.hasForeground == hasForeground &&
          other.foreground == foreground &&
          other.tracking == tracking &&
          other.linkIndex == linkIndex);

  @override
  int get hashCode => Object.hash(
    text,
    fontFamily,
    fontSize,
    fontWeight,
    italic,
    underline,
    strikethrough,
    hasForeground,
    foreground,
    tracking,
    linkIndex,
  );

  @override
  String toString() =>
      'TextRun(text: $text, fontFamily: $fontFamily, fontSize: $fontSize, fontWeight: $fontWeight, italic: $italic, underline: $underline, strikethrough: $strikethrough, hasForeground: $hasForeground, foreground: $foreground, tracking: $tracking, linkIndex: $linkIndex)';
}

class TextLayoutOptions {
  const TextLayoutOptions({
    required this.fontFamily,
    required this.fontSize,
    required this.fontWeight,
    required this.italic,
    required this.maxWidth,
    required this.lineLimit,
    required this.lineHeight,
    required this.lineSpacing,
    required this.tracking,
    required this.scaleFactor,
    required this.textAlignment,
  });

  final String? fontFamily;
  final double fontSize;
  final int fontWeight;
  final bool italic;
  final double maxWidth;
  final int lineLimit;
  final double lineHeight;
  final double lineSpacing;
  final double tracking;
  final double scaleFactor;
  final TextAlignment textAlignment;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TextLayoutOptions &&
          other.fontFamily == fontFamily &&
          other.fontSize == fontSize &&
          other.fontWeight == fontWeight &&
          other.italic == italic &&
          other.maxWidth == maxWidth &&
          other.lineLimit == lineLimit &&
          other.lineHeight == lineHeight &&
          other.lineSpacing == lineSpacing &&
          other.tracking == tracking &&
          other.scaleFactor == scaleFactor &&
          other.textAlignment == textAlignment);

  @override
  int get hashCode => Object.hash(
    fontFamily,
    fontSize,
    fontWeight,
    italic,
    maxWidth,
    lineLimit,
    lineHeight,
    lineSpacing,
    tracking,
    scaleFactor,
    textAlignment,
  );

  @override
  String toString() =>
      'TextLayoutOptions(fontFamily: $fontFamily, fontSize: $fontSize, fontWeight: $fontWeight, italic: $italic, maxWidth: $maxWidth, lineLimit: $lineLimit, lineHeight: $lineHeight, lineSpacing: $lineSpacing, tracking: $tracking, scaleFactor: $scaleFactor, textAlignment: $textAlignment)';
}

class TextLayoutMetrics {
  const TextLayoutMetrics({
    required this.valid,
    required this.backend,
    required this.scaleFactor,
    required this.size,
    required this.lineCount,
    required this.firstBaseline,
    required this.lastBaseline,
    required this.logicalBounds,
    required this.inkBounds,
    required this.contentInsets,
    required this.clipMargins,
  });

  final bool valid;
  final ViewBackend backend;
  final double scaleFactor;
  final Size size;
  final int lineCount;
  final double firstBaseline;
  final double lastBaseline;
  final Rectangle logicalBounds;
  final Rectangle inkBounds;
  final EdgeInsets contentInsets;
  final EdgeInsets clipMargins;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TextLayoutMetrics &&
          other.valid == valid &&
          other.backend == backend &&
          other.scaleFactor == scaleFactor &&
          other.size == size &&
          other.lineCount == lineCount &&
          other.firstBaseline == firstBaseline &&
          other.lastBaseline == lastBaseline &&
          other.logicalBounds == logicalBounds &&
          other.inkBounds == inkBounds &&
          other.contentInsets == contentInsets &&
          other.clipMargins == clipMargins);

  @override
  int get hashCode => Object.hash(
    valid,
    backend,
    scaleFactor,
    size,
    lineCount,
    firstBaseline,
    lastBaseline,
    logicalBounds,
    inkBounds,
    contentInsets,
    clipMargins,
  );

  @override
  String toString() =>
      'TextLayoutMetrics(valid: $valid, backend: $backend, scaleFactor: $scaleFactor, size: $size, lineCount: $lineCount, firstBaseline: $firstBaseline, lastBaseline: $lastBaseline, logicalBounds: $logicalBounds, inkBounds: $inkBounds, contentInsets: $contentInsets, clipMargins: $clipMargins)';
}

class TextMetrics {
  const TextMetrics({
    required this.valid,
    required this.backend,
    required this.inkSource,
    required this.hasInk,
    required this.isTruncated,
    required this.lineCount,
    required this.firstBaseline,
    required this.lastBaseline,
    required this.layoutBounds,
    required this.inkBounds,
    required this.clippedInkBounds,
    required this.inkOverhang,
    required this.safetyMargin,
    required this.measuredSize,
  });

  final bool valid;
  final ViewBackend backend;
  final TextInkMetricsSource inkSource;
  final bool hasInk;
  final bool isTruncated;
  final int lineCount;
  final double firstBaseline;
  final double lastBaseline;
  final Rectangle layoutBounds;
  final Rectangle inkBounds;
  final Rectangle clippedInkBounds;
  final EdgeInsets inkOverhang;
  final EdgeInsets safetyMargin;
  final Size measuredSize;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TextMetrics &&
          other.valid == valid &&
          other.backend == backend &&
          other.inkSource == inkSource &&
          other.hasInk == hasInk &&
          other.isTruncated == isTruncated &&
          other.lineCount == lineCount &&
          other.firstBaseline == firstBaseline &&
          other.lastBaseline == lastBaseline &&
          other.layoutBounds == layoutBounds &&
          other.inkBounds == inkBounds &&
          other.clippedInkBounds == clippedInkBounds &&
          other.inkOverhang == inkOverhang &&
          other.safetyMargin == safetyMargin &&
          other.measuredSize == measuredSize);

  @override
  int get hashCode => Object.hash(
    valid,
    backend,
    inkSource,
    hasInk,
    isTruncated,
    lineCount,
    firstBaseline,
    lastBaseline,
    layoutBounds,
    inkBounds,
    clippedInkBounds,
    inkOverhang,
    safetyMargin,
    measuredSize,
  );

  @override
  String toString() =>
      'TextMetrics(valid: $valid, backend: $backend, inkSource: $inkSource, hasInk: $hasInk, isTruncated: $isTruncated, lineCount: $lineCount, firstBaseline: $firstBaseline, lastBaseline: $lastBaseline, layoutBounds: $layoutBounds, inkBounds: $inkBounds, clippedInkBounds: $clippedInkBounds, inkOverhang: $inkOverhang, safetyMargin: $safetyMargin, measuredSize: $measuredSize)';
}

class ViewTextDiagnostics {
  const ViewTextDiagnostics({
    required this.isTextControl,
    required this.available,
    required this.isSecure,
    required this.requestedFontFamily,
    required this.hasActualFontFamily,
    required this.actualFontFamily,
    required this.hasFontFallback,
    required this.isFontFallback,
    required this.hasActualFontWeight,
    required this.actualFontWeight,
    required this.hasActualFontSize,
    required this.actualFontSize,
    required this.hasLineCount,
    required this.lineCount,
    required this.hasBaselines,
    required this.firstBaseline,
    required this.lastBaseline,
    required this.hasInkBounds,
    required this.inkBounds,
    required this.hasLayoutBounds,
    required this.layoutBounds,
    required this.hasTruncation,
    required this.isTruncated,
  });

  final bool isTextControl;
  final bool available;
  final bool isSecure;
  final String? requestedFontFamily;
  final bool hasActualFontFamily;
  final String? actualFontFamily;
  final bool hasFontFallback;
  final bool isFontFallback;
  final bool hasActualFontWeight;
  final int actualFontWeight;
  final bool hasActualFontSize;
  final double actualFontSize;
  final bool hasLineCount;
  final int lineCount;
  final bool hasBaselines;
  final double firstBaseline;
  final double lastBaseline;
  final bool hasInkBounds;
  final Rectangle inkBounds;
  final bool hasLayoutBounds;
  final Rectangle layoutBounds;
  final bool hasTruncation;
  final bool isTruncated;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ViewTextDiagnostics &&
          other.isTextControl == isTextControl &&
          other.available == available &&
          other.isSecure == isSecure &&
          other.requestedFontFamily == requestedFontFamily &&
          other.hasActualFontFamily == hasActualFontFamily &&
          other.actualFontFamily == actualFontFamily &&
          other.hasFontFallback == hasFontFallback &&
          other.isFontFallback == isFontFallback &&
          other.hasActualFontWeight == hasActualFontWeight &&
          other.actualFontWeight == actualFontWeight &&
          other.hasActualFontSize == hasActualFontSize &&
          other.actualFontSize == actualFontSize &&
          other.hasLineCount == hasLineCount &&
          other.lineCount == lineCount &&
          other.hasBaselines == hasBaselines &&
          other.firstBaseline == firstBaseline &&
          other.lastBaseline == lastBaseline &&
          other.hasInkBounds == hasInkBounds &&
          other.inkBounds == inkBounds &&
          other.hasLayoutBounds == hasLayoutBounds &&
          other.layoutBounds == layoutBounds &&
          other.hasTruncation == hasTruncation &&
          other.isTruncated == isTruncated);

  @override
  int get hashCode => Object.hashAll([
    isTextControl,
    available,
    isSecure,
    requestedFontFamily,
    hasActualFontFamily,
    actualFontFamily,
    hasFontFallback,
    isFontFallback,
    hasActualFontWeight,
    actualFontWeight,
    hasActualFontSize,
    actualFontSize,
    hasLineCount,
    lineCount,
    hasBaselines,
    firstBaseline,
    lastBaseline,
    hasInkBounds,
    inkBounds,
    hasLayoutBounds,
    layoutBounds,
    hasTruncation,
    isTruncated,
  ]);

  @override
  String toString() =>
      'ViewTextDiagnostics(isTextControl: $isTextControl, available: $available, isSecure: $isSecure, requestedFontFamily: $requestedFontFamily, hasActualFontFamily: $hasActualFontFamily, actualFontFamily: $actualFontFamily, hasFontFallback: $hasFontFallback, isFontFallback: $isFontFallback, hasActualFontWeight: $hasActualFontWeight, actualFontWeight: $actualFontWeight, hasActualFontSize: $hasActualFontSize, actualFontSize: $actualFontSize, hasLineCount: $hasLineCount, lineCount: $lineCount, hasBaselines: $hasBaselines, firstBaseline: $firstBaseline, lastBaseline: $lastBaseline, hasInkBounds: $hasInkBounds, inkBounds: $inkBounds, hasLayoutBounds: $hasLayoutBounds, layoutBounds: $layoutBounds, hasTruncation: $hasTruncation, isTruncated: $isTruncated)';
}

class ViewDiagnostics {
  const ViewDiagnostics({
    required this.valid,
    required this.mounted,
    required this.isVisible,
    required this.viewId,
    required this.requestedBackend,
    required this.actualBackend,
    required this.backendFellBack,
    required this.backendName,
    required this.hasWindowScaleFactor,
    required this.windowScaleFactor,
    required this.hasRequestedFrame,
    required this.requestedFrame,
    required this.hasActualFrame,
    required this.actualFrame,
    required this.hasBoundsInRoot,
    required this.boundsInRoot,
    required this.hasVisibleBounds,
    required this.visibleBoundsInRoot,
    required this.hasScreenBounds,
    required this.screenBounds,
    required this.hasVisibleScreenBounds,
    required this.visibleScreenBounds,
    required this.clippedByParent,
    required this.hasParentClipBounds,
    required this.parentClipBoundsInRoot,
    required this.insideScrollViewport,
    required this.scrollViewportDepth,
    required this.clippedByScrollViewport,
    required this.hasScrollViewportBounds,
    required this.scrollViewportBoundsInRoot,
    required this.hasContentOverflow,
    required this.clippedBySelfOverflow,
    required this.overflowsHorizontally,
    required this.overflowsVertically,
    required this.text,
  });

  final bool valid;
  final bool mounted;
  final bool isVisible;
  final ViewId viewId;
  final ViewBackend requestedBackend;
  final ViewBackend actualBackend;
  final bool backendFellBack;
  final String? backendName;
  final bool hasWindowScaleFactor;
  final double windowScaleFactor;
  final bool hasRequestedFrame;
  final Rectangle requestedFrame;
  final bool hasActualFrame;
  final Rectangle actualFrame;
  final bool hasBoundsInRoot;
  final Rectangle boundsInRoot;
  final bool hasVisibleBounds;
  final Rectangle visibleBoundsInRoot;
  final bool hasScreenBounds;
  final Rectangle screenBounds;
  final bool hasVisibleScreenBounds;
  final Rectangle visibleScreenBounds;
  final bool clippedByParent;
  final bool hasParentClipBounds;
  final Rectangle parentClipBoundsInRoot;
  final bool insideScrollViewport;
  final int scrollViewportDepth;
  final bool clippedByScrollViewport;
  final bool hasScrollViewportBounds;
  final Rectangle scrollViewportBoundsInRoot;
  final bool hasContentOverflow;
  final bool clippedBySelfOverflow;
  final bool overflowsHorizontally;
  final bool overflowsVertically;
  final ViewTextDiagnostics text;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ViewDiagnostics &&
          other.valid == valid &&
          other.mounted == mounted &&
          other.isVisible == isVisible &&
          other.viewId == viewId &&
          other.requestedBackend == requestedBackend &&
          other.actualBackend == actualBackend &&
          other.backendFellBack == backendFellBack &&
          other.backendName == backendName &&
          other.hasWindowScaleFactor == hasWindowScaleFactor &&
          other.windowScaleFactor == windowScaleFactor &&
          other.hasRequestedFrame == hasRequestedFrame &&
          other.requestedFrame == requestedFrame &&
          other.hasActualFrame == hasActualFrame &&
          other.actualFrame == actualFrame &&
          other.hasBoundsInRoot == hasBoundsInRoot &&
          other.boundsInRoot == boundsInRoot &&
          other.hasVisibleBounds == hasVisibleBounds &&
          other.visibleBoundsInRoot == visibleBoundsInRoot &&
          other.hasScreenBounds == hasScreenBounds &&
          other.screenBounds == screenBounds &&
          other.hasVisibleScreenBounds == hasVisibleScreenBounds &&
          other.visibleScreenBounds == visibleScreenBounds &&
          other.clippedByParent == clippedByParent &&
          other.hasParentClipBounds == hasParentClipBounds &&
          other.parentClipBoundsInRoot == parentClipBoundsInRoot &&
          other.insideScrollViewport == insideScrollViewport &&
          other.scrollViewportDepth == scrollViewportDepth &&
          other.clippedByScrollViewport == clippedByScrollViewport &&
          other.hasScrollViewportBounds == hasScrollViewportBounds &&
          other.scrollViewportBoundsInRoot == scrollViewportBoundsInRoot &&
          other.hasContentOverflow == hasContentOverflow &&
          other.clippedBySelfOverflow == clippedBySelfOverflow &&
          other.overflowsHorizontally == overflowsHorizontally &&
          other.overflowsVertically == overflowsVertically &&
          other.text == text);

  @override
  int get hashCode => Object.hashAll([
    valid,
    mounted,
    isVisible,
    viewId,
    requestedBackend,
    actualBackend,
    backendFellBack,
    backendName,
    hasWindowScaleFactor,
    windowScaleFactor,
    hasRequestedFrame,
    requestedFrame,
    hasActualFrame,
    actualFrame,
    hasBoundsInRoot,
    boundsInRoot,
    hasVisibleBounds,
    visibleBoundsInRoot,
    hasScreenBounds,
    screenBounds,
    hasVisibleScreenBounds,
    visibleScreenBounds,
    clippedByParent,
    hasParentClipBounds,
    parentClipBoundsInRoot,
    insideScrollViewport,
    scrollViewportDepth,
    clippedByScrollViewport,
    hasScrollViewportBounds,
    scrollViewportBoundsInRoot,
    hasContentOverflow,
    clippedBySelfOverflow,
    overflowsHorizontally,
    overflowsVertically,
    text,
  ]);

  @override
  String toString() =>
      'ViewDiagnostics(valid: $valid, mounted: $mounted, isVisible: $isVisible, viewId: $viewId, requestedBackend: $requestedBackend, actualBackend: $actualBackend, backendFellBack: $backendFellBack, backendName: $backendName, hasWindowScaleFactor: $hasWindowScaleFactor, windowScaleFactor: $windowScaleFactor, hasRequestedFrame: $hasRequestedFrame, requestedFrame: $requestedFrame, hasActualFrame: $hasActualFrame, actualFrame: $actualFrame, hasBoundsInRoot: $hasBoundsInRoot, boundsInRoot: $boundsInRoot, hasVisibleBounds: $hasVisibleBounds, visibleBoundsInRoot: $visibleBoundsInRoot, hasScreenBounds: $hasScreenBounds, screenBounds: $screenBounds, hasVisibleScreenBounds: $hasVisibleScreenBounds, visibleScreenBounds: $visibleScreenBounds, clippedByParent: $clippedByParent, hasParentClipBounds: $hasParentClipBounds, parentClipBoundsInRoot: $parentClipBoundsInRoot, insideScrollViewport: $insideScrollViewport, scrollViewportDepth: $scrollViewportDepth, clippedByScrollViewport: $clippedByScrollViewport, hasScrollViewportBounds: $hasScrollViewportBounds, scrollViewportBoundsInRoot: $scrollViewportBoundsInRoot, hasContentOverflow: $hasContentOverflow, clippedBySelfOverflow: $clippedBySelfOverflow, overflowsHorizontally: $overflowsHorizontally, overflowsVertically: $overflowsVertically, text: $text)';
}

class ControlMeasureOptions {
  const ControlMeasureOptions({
    required this.kind,
    required this.text,
    required this.fontFamily,
    required this.fontSize,
    required this.fontWeight,
    required this.italic,
    required this.checked,
    required this.selectedIndex,
  });

  final ControlKind kind;
  final String? text;
  final String? fontFamily;
  final double fontSize;
  final int fontWeight;
  final bool italic;
  final bool checked;
  final int selectedIndex;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ControlMeasureOptions &&
          other.kind == kind &&
          other.text == text &&
          other.fontFamily == fontFamily &&
          other.fontSize == fontSize &&
          other.fontWeight == fontWeight &&
          other.italic == italic &&
          other.checked == checked &&
          other.selectedIndex == selectedIndex);

  @override
  int get hashCode => Object.hash(
    kind,
    text,
    fontFamily,
    fontSize,
    fontWeight,
    italic,
    checked,
    selectedIndex,
  );

  @override
  String toString() =>
      'ControlMeasureOptions(kind: $kind, text: $text, fontFamily: $fontFamily, fontSize: $fontSize, fontWeight: $fontWeight, italic: $italic, checked: $checked, selectedIndex: $selectedIndex)';
}

class ControlMeasureResult {
  const ControlMeasureResult({
    required this.valid,
    required this.backend,
    required this.naturalSize,
    required this.hasMinimumSize,
    required this.minimumSize,
    required this.hasContentInsets,
    required this.contentInsets,
    required this.hasBaseline,
    required this.baselineFromTop,
    required this.scaleFactor,
  });

  final bool valid;
  final ViewBackend backend;
  final Size naturalSize;
  final bool hasMinimumSize;
  final Size minimumSize;
  final bool hasContentInsets;
  final EdgeInsets contentInsets;
  final bool hasBaseline;
  final double baselineFromTop;
  final double scaleFactor;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ControlMeasureResult &&
          other.valid == valid &&
          other.backend == backend &&
          other.naturalSize == naturalSize &&
          other.hasMinimumSize == hasMinimumSize &&
          other.minimumSize == minimumSize &&
          other.hasContentInsets == hasContentInsets &&
          other.contentInsets == contentInsets &&
          other.hasBaseline == hasBaseline &&
          other.baselineFromTop == baselineFromTop &&
          other.scaleFactor == scaleFactor);

  @override
  int get hashCode => Object.hash(
    valid,
    backend,
    naturalSize,
    hasMinimumSize,
    minimumSize,
    hasContentInsets,
    contentInsets,
    hasBaseline,
    baselineFromTop,
    scaleFactor,
  );

  @override
  String toString() =>
      'ControlMeasureResult(valid: $valid, backend: $backend, naturalSize: $naturalSize, hasMinimumSize: $hasMinimumSize, minimumSize: $minimumSize, hasContentInsets: $hasContentInsets, contentInsets: $contentInsets, hasBaseline: $hasBaseline, baselineFromTop: $baselineFromTop, scaleFactor: $scaleFactor)';
}

class ViewInteractionState {
  const ViewInteractionState({
    required this.hovered,
    required this.pressed,
    required this.disabled,
    required this.focused,
    required this.windowFocused,
    required this.checked,
    required this.selected,
  });

  final ViewStateValue hovered;
  final ViewStateValue pressed;
  final ViewStateValue disabled;
  final ViewStateValue focused;
  final ViewStateValue windowFocused;
  final ViewStateValue checked;
  final ViewStateValue selected;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ViewInteractionState &&
          other.hovered == hovered &&
          other.pressed == pressed &&
          other.disabled == disabled &&
          other.focused == focused &&
          other.windowFocused == windowFocused &&
          other.checked == checked &&
          other.selected == selected);

  @override
  int get hashCode => Object.hash(
    hovered,
    pressed,
    disabled,
    focused,
    windowFocused,
    checked,
    selected,
  );

  @override
  String toString() =>
      'ViewInteractionState(hovered: $hovered, pressed: $pressed, disabled: $disabled, focused: $focused, windowFocused: $windowFocused, checked: $checked, selected: $selected)';
}

sealed class ViewEvent {
  const ViewEvent();

  ViewId get viewId;
}

final class ViewFocusedEvent extends ViewEvent {
  const ViewFocusedEvent({required this.viewId});

  @override
  final ViewId viewId;
}

final class ViewBlurredEvent extends ViewEvent {
  const ViewBlurredEvent({required this.viewId});

  @override
  final ViewId viewId;
}

final class ViewInteractionStateChangedEvent extends ViewEvent {
  const ViewInteractionStateChangedEvent({
    required this.viewId,
    required this.state,
  });

  @override
  final ViewId viewId;
  final ViewInteractionState state;
}

final class ButtonClickedEvent extends ViewEvent {
  const ButtonClickedEvent({required this.viewId});

  @override
  final ViewId viewId;
}

final class TextFieldChangedEvent extends ViewEvent {
  const TextFieldChangedEvent({required this.viewId, required this.text});

  @override
  final ViewId viewId;
  final String? text;
}

final class TextFieldSubmittedEvent extends ViewEvent {
  const TextFieldSubmittedEvent({required this.viewId});

  @override
  final ViewId viewId;
}

final class ViewUpdatingEvent extends ViewEvent {
  const ViewUpdatingEvent({required this.viewId});

  @override
  final ViewId viewId;
}

final class ViewResizedEvent extends ViewEvent {
  const ViewResizedEvent({required this.viewId, required this.newSize});

  @override
  final ViewId viewId;
  final Size newSize;
}

final class ViewPointerEvent extends ViewEvent {
  const ViewPointerEvent({
    required this.viewId,
    required this.kind,
    required this.rootX,
    required this.rootY,
    required this.modifiers,
    required this.clickCount,
  });

  @override
  final ViewId viewId;
  final ViewPointerEventKind kind;
  final double rootX;
  final double rootY;
  final int modifiers;
  final int clickCount;
}

final class ViewScrollEvent extends ViewEvent {
  const ViewScrollEvent({
    required this.viewId,
    required this.rootX,
    required this.rootY,
    required this.deltaX,
    required this.deltaY,
    required this.modifiers,
  });

  @override
  final ViewId viewId;
  final double rootX;
  final double rootY;
  final double deltaX;
  final double deltaY;
  final int modifiers;
}

final class ViewKeyEvent extends ViewEvent {
  const ViewKeyEvent({
    required this.viewId,
    required this.keyCode,
    required this.keyDown,
    required this.modifiers,
    required this.characters,
    required this.request,
  });

  @override
  final ViewId viewId;
  final int keyCode;
  final bool keyDown;
  final int modifiers;
  final String? characters;
  final EventRequest request;
}

final class TextViewChangedEvent extends ViewEvent {
  const TextViewChangedEvent({required this.viewId, required this.text});

  @override
  final ViewId viewId;
  final String? text;
}

final class TextViewSubmittedEvent extends ViewEvent {
  const TextViewSubmittedEvent({required this.viewId});

  @override
  final ViewId viewId;
}

final class TextViewContentHeightChangedEvent extends ViewEvent {
  const TextViewContentHeightChangedEvent({
    required this.viewId,
    required this.contentHeight,
  });

  @override
  final ViewId viewId;
  final double contentHeight;
}

final class TextViewPasteRequestedEvent extends ViewEvent {
  const TextViewPasteRequestedEvent({
    required this.viewId,
    required this.request,
  });

  @override
  final ViewId viewId;
  final EventRequest request;
}

final class ViewFrameNotificationEvent extends ViewEvent {
  const ViewFrameNotificationEvent({
    required this.viewId,
    required this.updateId,
    required this.presentedUpdateId,
    required this.backend,
    required this.requestedStage,
    required this.reachedStage,
    required this.status,
  });

  @override
  final ViewId viewId;
  final int updateId;
  final int presentedUpdateId;
  final ViewBackend backend;
  final ViewFrameStage requestedStage;
  final ViewFrameStage reachedStage;
  final ViewFrameNotificationStatus status;
}

final class ViewMouseEnteredEvent extends ViewEvent {
  const ViewMouseEnteredEvent({required this.viewId});

  @override
  final ViewId viewId;
}

final class ViewMouseExitedEvent extends ViewEvent {
  const ViewMouseExitedEvent({required this.viewId});

  @override
  final ViewId viewId;
}

class View {
  View.fromHandle(this.nativeHandle);
  View.borrowed(this.nativeHandle);
  final int nativeHandle;
  void dispose() => unsupported();
  static View? create() => unsupported();
  static bool isSupported() => unsupported();
  static bool isBackendSupported(ViewBackend backend) => unsupported();
  static bool setDefaultBackend(ViewBackend backend) => unsupported();
  static ViewBackend getDefaultBackend() => unsupported();
  static ViewFeatureSupport getBackendFeatureSupport(
    ViewBackend backend,
    ViewFeature feature,
  ) => unsupported();
  static void beginUpdates() => unsupported();
  static void endUpdates(bool redraw) => unsupported();
  static bool isUpdating() => unsupported();
  static void setFrames(List<ViewFrameUpdate> updates) => unsupported();
  static Size measureText(String text, TextMeasureOptions options) =>
      unsupported();
  static TextMetrics measureTextMetrics(
    String text,
    TextMeasureOptions options,
  ) => unsupported();
  static FontMetrics measureFontMetrics(FontMetricsOptions options) =>
      unsupported();
  static TextLayoutMetrics measureTextLayout(
    String text,
    TextLayoutOptions options,
  ) => unsupported();
  static TextLayoutMetrics measureTextRunsLayout(
    List<TextRun> runs,
    TextLayoutOptions options,
  ) => unsupported();
  static ControlMeasureResult measureControl(
    ControlMeasureOptions options,
    List<String> items,
    Window? window,
  ) => unsupported();
  static void releaseControlMeasureResources() => unsupported();
  bool requestUpdate() => unsupported();
  void cancelUpdate() => unsupported();
  bool get isUpdatePending => unsupported();
  ViewFrameStage get guaranteedFrameStage => unsupported();
  int requestFrameNotification(ViewFrameStage requiredStage) => unsupported();
  bool cancelFrameNotification(int updateId) => unsupported();
  void cancelAllFrameNotifications() => unsupported();
  bool get hasPendingFrameNotifications => unsupported();
  ViewId get id => unsupported();
  ViewBackend get backend => unsupported();
  ViewFeatureSupport getFeatureSupport(ViewFeature feature) => unsupported();
  void addSubview(View? subview) => unsupported();
  void insertSubview(int index, View? subview) => unsupported();
  bool removeSubview(View? subview) => unsupported();
  bool removeSubviewAt(int index) => unsupported();
  void clearSubviews() => unsupported();
  int get subviewCount => unsupported();
  View? getSubviewAt(int index) => unsupported();
  List<View> get subviews => unsupported();
  View? get parent => unsupported();
  Window? get window => unsupported();
  set frame(Rectangle value) => unsupported();
  Rectangle get frame => unsupported();
  Rectangle get boundsInRoot => unsupported();
  ViewDiagnostics get diagnostics => unsupported();
  set preferredSize(Size value) => unsupported();
  Size get preferredSize => unsupported();
  Size get intrinsicSize => unsupported();
  set flex(double value) => unsupported();
  double get flex => unsupported();
  set alignment(ViewAlignment value) => unsupported();
  ViewAlignment get alignment => unsupported();
  set layout(ViewLayout value) => unsupported();
  ViewLayout get layout => unsupported();
  set spacing(double value) => unsupported();
  double get spacing => unsupported();
  set padding(EdgeInsets value) => unsupported();
  EdgeInsets get padding => unsupported();
  set isVisible(bool value) => unsupported();
  bool get isVisible => unsupported();
  set isEnabled(bool value) => unsupported();
  bool get isEnabled => unsupported();
  set backgroundColor(Color value) => unsupported();
  Color get backgroundColor => unsupported();
  void setBorder(Color color, double width) => unsupported();
  Color get borderColor => unsupported();
  double get borderWidth => unsupported();
  set cornerRadius(double value) => unsupported();
  double get cornerRadius => unsupported();
  set opacity(double value) => unsupported();
  double get opacity => unsupported();
  set isClipToBounds(bool value) => unsupported();
  bool get isClipToBounds => unsupported();
  set isHitTestVisible(bool value) => unsupported();
  bool get isHitTestVisible => unsupported();
  set isInactiveHoverEnabled(bool value) => unsupported();
  bool get isInactiveHoverEnabled => unsupported();
  void setShadow(Color color, double radius, double offsetX, double offsetY) =>
      unsupported();
  void clearShadow() => unsupported();
  bool get hasShadow => unsupported();
  void setTransform(double scaleX, double scaleY, double rotationDegrees) =>
      unsupported();
  void resetTransform() => unsupported();
  set tooltip(String? value) => unsupported();
  String? get tooltip => unsupported();
  set cursor(ViewCursor value) => unsupported();
  ViewCursor get cursor => unsupported();
  set accessibilityLabel(String? value) => unsupported();
  String? get accessibilityLabel => unsupported();
  void focus() => unsupported();
  void blur() => unsupported();
  bool get isFocused => unsupported();
  ViewInteractionState get interactionState => unsupported();
  ListenerId addListener(FutureOr<void> Function(ViewEvent) callback) =>
      unsupported();
  bool removeListener(ListenerId listenerId) => unsupported();
}

class Label extends View {
  Label.fromHandle(super.nativeHandle) : super.fromHandle();
  Label.borrowed(super.nativeHandle) : super.borrowed();
  static Label? create(String text) => unsupported();
  set text(String value) => unsupported();
  String? get text => unsupported();
  set textColor(Color value) => unsupported();
  Color get textColor => unsupported();
  set fontSize(double value) => unsupported();
  double get fontSize => unsupported();
  set fontFamily(String? value) => unsupported();
  String? get fontFamily => unsupported();
  set fontWeight(int value) => unsupported();
  int get fontWeight => unsupported();
  set textAlignment(TextAlignment value) => unsupported();
  TextAlignment get textAlignment => unsupported();
  set textVerticalAlignment(TextVerticalAlignment value) => unsupported();
  TextVerticalAlignment get textVerticalAlignment => unsupported();
  TextLayoutMetrics get textLayoutMetrics => unsupported();
  set lineLimit(int value) => unsupported();
  int get lineLimit => unsupported();
  set truncationMode(TextTruncationMode value) => unsupported();
  TextTruncationMode get truncationMode => unsupported();
  set lineHeight(double value) => unsupported();
  double get lineHeight => unsupported();
  set lineSpacing(double value) => unsupported();
  double get lineSpacing => unsupported();
  set tracking(double value) => unsupported();
  double get tracking => unsupported();
  void setTextRuns(List<TextRun> runs) => unsupported();
  void clearTextRuns() => unsupported();
}

class Button extends View {
  Button.fromHandle(super.nativeHandle) : super.fromHandle();
  Button.borrowed(super.nativeHandle) : super.borrowed();
  static Button? create(String text) => unsupported();
  set text(String value) => unsupported();
  String? get text => unsupported();
  set fontSize(double value) => unsupported();
  double get fontSize => unsupported();
  set fontFamily(String? value) => unsupported();
  String? get fontFamily => unsupported();
  set fontWeight(int value) => unsupported();
  int get fontWeight => unsupported();
}

class TextField extends View {
  TextField.fromHandle(super.nativeHandle) : super.fromHandle();
  TextField.borrowed(super.nativeHandle) : super.borrowed();
  static TextField? create(String text) => unsupported();
  set text(String value) => unsupported();
  String? get text => unsupported();
  set textColor(Color value) => unsupported();
  Color get textColor => unsupported();
  set fontSize(double value) => unsupported();
  double get fontSize => unsupported();
  set fontFamily(String? value) => unsupported();
  String? get fontFamily => unsupported();
  set fontWeight(int value) => unsupported();
  int get fontWeight => unsupported();
  set textAlignment(TextAlignment value) => unsupported();
  TextAlignment get textAlignment => unsupported();
  set placeholder(String? value) => unsupported();
  String? get placeholder => unsupported();
  set isEditable(bool value) => unsupported();
  bool get isEditable => unsupported();
  set isSecure(bool value) => unsupported();
  bool get isSecure => unsupported();
  set isMultiline(bool value) => unsupported();
  bool get isMultiline => unsupported();
  set isBordered(bool value) => unsupported();
  bool get isBordered => unsupported();
  set selection(TextRange value) => unsupported();
  TextRange get selection => unsupported();
  bool get isComposing => unsupported();
}

class TextView extends View {
  TextView.fromHandle(super.nativeHandle) : super.fromHandle();
  TextView.borrowed(super.nativeHandle) : super.borrowed();
  static TextView? create(String text) => unsupported();
  set text(String value) => unsupported();
  String? get text => unsupported();
  set isEditable(bool value) => unsupported();
  bool get isEditable => unsupported();
  set isSelectable(bool value) => unsupported();
  bool get isSelectable => unsupported();
  set fontSize(double value) => unsupported();
  double get fontSize => unsupported();
  set lineHeight(double value) => unsupported();
  double get lineHeight => unsupported();
  set selectionColor(Color value) => unsupported();
  Color get selectionColor => unsupported();
  set placeholder(String? value) => unsupported();
  String? get placeholder => unsupported();
  set placeholderColor(Color value) => unsupported();
  Color get placeholderColor => unsupported();
  set isPlaceholderWrapped(bool value) => unsupported();
  bool get isPlaceholderWrapped => unsupported();
  set submitMode(TextViewSubmitMode value) => unsupported();
  TextViewSubmitMode get submitMode => unsupported();
  set accessibilityIdentifier(String? value) => unsupported();
  String? get accessibilityIdentifier => unsupported();
  bool get isComposing => unsupported();
  void selectAll() => unsupported();
  double get contentHeight => unsupported();
}

class ImageView extends View {
  ImageView.fromHandle(super.nativeHandle) : super.fromHandle();
  ImageView.borrowed(super.nativeHandle) : super.borrowed();
  static ImageView? create() => unsupported();
  set image(Image? value) => unsupported();
  Image? get image => unsupported();
}

class Toggle extends View {
  Toggle.fromHandle(super.nativeHandle) : super.fromHandle();
  Toggle.borrowed(super.nativeHandle) : super.borrowed();
  static Toggle? create(bool isChecked) => unsupported();
  set isChecked(bool value) => unsupported();
  bool get isChecked => unsupported();
  void setChangedHandler(void Function(bool)? handler) => unsupported();
}

class Checkbox extends View {
  Checkbox.fromHandle(super.nativeHandle) : super.fromHandle();
  Checkbox.borrowed(super.nativeHandle) : super.borrowed();
  static Checkbox? create(String text, bool isChecked) => unsupported();
  set text(String value) => unsupported();
  String? get text => unsupported();
  set isChecked(bool value) => unsupported();
  bool get isChecked => unsupported();
  void setChangedHandler(void Function(bool)? handler) => unsupported();
}

class Slider extends View {
  Slider.fromHandle(super.nativeHandle) : super.fromHandle();
  Slider.borrowed(super.nativeHandle) : super.borrowed();
  static Slider? create(double minValue, double maxValue, double value) =>
      unsupported();
  set value(double value) => unsupported();
  double get value => unsupported();
  void setRange(double minValue, double maxValue) => unsupported();
  double get minimumValue => unsupported();
  double get maximumValue => unsupported();
  set step(double value) => unsupported();
  double get step => unsupported();
  void setValueChangedHandler(void Function(double)? handler) => unsupported();
}

class Picker extends View {
  Picker.fromHandle(super.nativeHandle) : super.fromHandle();
  Picker.borrowed(super.nativeHandle) : super.borrowed();
  static Picker? create() => unsupported();
  set items(List<String> value) => unsupported();
  List<String> get items => unsupported();
  set selectedIndex(int value) => unsupported();
  int get selectedIndex => unsupported();
  void setSelectionChangedHandler(void Function(int)? handler) => unsupported();
}

class ProgressBar extends View {
  ProgressBar.fromHandle(super.nativeHandle) : super.fromHandle();
  ProgressBar.borrowed(super.nativeHandle) : super.borrowed();
  static ProgressBar? create(double value) => unsupported();
  set value(double value) => unsupported();
  double get value => unsupported();
  set isIndeterminate(bool value) => unsupported();
  bool get isIndeterminate => unsupported();
}

class Separator extends View {
  Separator.fromHandle(super.nativeHandle) : super.fromHandle();
  Separator.borrowed(super.nativeHandle) : super.borrowed();
  static Separator? create(SeparatorOrientation orientation) => unsupported();
  set orientation(SeparatorOrientation value) => unsupported();
  SeparatorOrientation get orientation => unsupported();
}

class ScrollView extends View {
  ScrollView.fromHandle(super.nativeHandle) : super.fromHandle();
  ScrollView.borrowed(super.nativeHandle) : super.borrowed();
  static ScrollView? create() => unsupported();
  View? get contentView => unsupported();
  set contentSize(Size value) => unsupported();
  Size get contentSize => unsupported();
  void setScrollAxes(bool horizontal, bool vertical) => unsupported();
  bool get isHorizontalScrollEnabled => unsupported();
  bool get isVerticalScrollEnabled => unsupported();
  set showsScrollIndicators(bool value) => unsupported();
  bool get showsScrollIndicators => unsupported();
  void setScrollOffset(Point offset, bool animated) => unsupported();
  Point get scrollOffset => unsupported();
  void setScrolledHandler(void Function(double, double)? handler) =>
      unsupported();
}

class VirtualList extends View {
  VirtualList.fromHandle(super.nativeHandle) : super.fromHandle();
  VirtualList.borrowed(super.nativeHandle) : super.borrowed();
  static VirtualList? create() => unsupported();
  set itemCount(int value) => unsupported();
  int get itemCount => unsupported();
  set isVertical(bool value) => unsupported();
  bool get isVertical => unsupported();
  @override
  set spacing(double value) => unsupported();
  @override
  double get spacing => unsupported();
  set estimatedItemExtent(double value) => unsupported();
  double get estimatedItemExtent => unsupported();
  void setSlotContentView(int slotId, View? contentView) => unsupported();
  void setSlotExtent(int slotId, double extent) => unsupported();
  Rectangle getSlotFrame(int slotId) => unsupported();
  Point get scrollOffset => unsupported();
  void scrollToIndex(int index, bool animated) => unsupported();
  void reloadData() => unsupported();
  void setBindSlotHandler(void Function(int, int)? handler) => unsupported();
  void setRecycleSlotHandler(void Function(int)? handler) => unsupported();
  void setTeardownSlotHandler(void Function(int)? handler) => unsupported();
  void setScrolledHandler(void Function(double, double)? handler) =>
      unsupported();
}

class PathCommand {
  const PathCommand({
    required this.op,
    required this.x1,
    required this.y1,
    required this.x2,
    required this.y2,
    required this.x3,
    required this.y3,
  });

  final int op;
  final double x1;
  final double y1;
  final double x2;
  final double y2;
  final double x3;
  final double y3;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PathCommand &&
          other.op == op &&
          other.x1 == x1 &&
          other.y1 == y1 &&
          other.x2 == x2 &&
          other.y2 == y2 &&
          other.x3 == x3 &&
          other.y3 == y3);

  @override
  int get hashCode => Object.hash(op, x1, y1, x2, y2, x3, y3);

  @override
  String toString() =>
      'PathCommand(op: $op, x1: $x1, y1: $y1, x2: $x2, y2: $y2, x3: $x3, y3: $y3)';
}

class GradientStop {
  const GradientStop({required this.color, required this.location});

  final Color color;
  final double location;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is GradientStop &&
          other.color == color &&
          other.location == location);

  @override
  int get hashCode => Object.hash(color, location);

  @override
  String toString() => 'GradientStop(color: $color, location: $location)';
}

class StrokeDash {
  const StrokeDash({required this.length});

  final double length;

  @override
  bool operator ==(Object other) =>
      identical(this, other) || (other is StrokeDash && other.length == length);

  @override
  int get hashCode => length.hashCode;

  @override
  String toString() => 'StrokeDash(length: $length)';
}

class CanvasStrokeStyle {
  const CanvasStrokeStyle({
    required this.width,
    required this.lineCap,
    required this.lineJoin,
    required this.miterLimit,
    required this.dashPhase,
  });

  final double width;
  final StrokeLineCap lineCap;
  final StrokeLineJoin lineJoin;
  final double miterLimit;
  final double dashPhase;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CanvasStrokeStyle &&
          other.width == width &&
          other.lineCap == lineCap &&
          other.lineJoin == lineJoin &&
          other.miterLimit == miterLimit &&
          other.dashPhase == dashPhase);

  @override
  int get hashCode =>
      Object.hash(width, lineCap, lineJoin, miterLimit, dashPhase);

  @override
  String toString() =>
      'CanvasStrokeStyle(width: $width, lineCap: $lineCap, lineJoin: $lineJoin, miterLimit: $miterLimit, dashPhase: $dashPhase)';
}

class CanvasView extends View {
  CanvasView.fromHandle(super.nativeHandle) : super.fromHandle();
  CanvasView.borrowed(super.nativeHandle) : super.borrowed();
  static CanvasView? create() => unsupported();
  static bool isAntialiasingControlSupported() => unsupported();
  void setPath(List<PathCommand> commands, bool evenOdd) => unsupported();
  void setFillColor(Color color) => unsupported();
  void clearFill() => unsupported();
  void setStroke(Color color, double width) => unsupported();
  void setStrokeStyle(
    Color color,
    CanvasStrokeStyle style,
    List<StrokeDash> dashes,
  ) => unsupported();
  CanvasStrokeStyle get strokeStyle => unsupported();
  Color get strokeColor => unsupported();
  bool get hasStroke => unsupported();
  int get strokeDashCount => unsupported();
  double getStrokeDashAt(int index) => unsupported();
  void clearStroke() => unsupported();
  void setLinearGradient(Point start, Point end, List<GradientStop> stops) =>
      unsupported();
  void setRadialGradient(
    Point center,
    double startRadius,
    double endRadius,
    List<GradientStop> stops,
  ) => unsupported();
  void setAngularGradient(
    Point center,
    double startAngleDegrees,
    double endAngleDegrees,
    List<GradientStop> stops,
  ) => unsupported();
  bool setAntialiased(bool isAntialiased) => unsupported();
  bool get isAntialiased => unsupported();
  void clearDrawing() => unsupported();
}

class TaskbarFlashOptions {
  const TaskbarFlashOptions({
    required this.target,
    required this.count,
    required this.timeoutMs,
    required this.stopOnForeground,
  });

  final TaskbarFlashTarget target;
  final int count;
  final int timeoutMs;
  final bool stopOnForeground;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TaskbarFlashOptions &&
          other.target == target &&
          other.count == count &&
          other.timeoutMs == timeoutMs &&
          other.stopOnForeground == stopOnForeground);

  @override
  int get hashCode => Object.hash(target, count, timeoutMs, stopOnForeground);

  @override
  String toString() =>
      'TaskbarFlashOptions(target: $target, count: $count, timeoutMs: $timeoutMs, stopOnForeground: $stopOnForeground)';
}

sealed class TaskbarEvent {
  const TaskbarEvent();
}

final class TaskbarThumbnailButtonClickedEvent extends TaskbarEvent {
  const TaskbarThumbnailButtonClickedEvent({required this.buttonId});

  final TaskbarThumbnailButtonId buttonId;
}

class TaskbarThumbnailButton {
  TaskbarThumbnailButton.fromHandle(this.nativeHandle);
  TaskbarThumbnailButton.borrowed(this.nativeHandle);
  final int nativeHandle;
  void dispose() => unsupported();
  static TaskbarThumbnailButton? create(Image? icon, String tooltip) =>
      unsupported();
  TaskbarThumbnailButtonId get id => unsupported();
  set icon(Image? value) => unsupported();
  Image? get icon => unsupported();
  set tooltip(String value) => unsupported();
  String? get tooltip => unsupported();
  set isEnabled(bool value) => unsupported();
  bool get isEnabled => unsupported();
  set isVisible(bool value) => unsupported();
  bool get isVisible => unsupported();
  set isInteractive(bool value) => unsupported();
  bool get isInteractive => unsupported();
  set hasBackground(bool value) => unsupported();
  bool get hasBackground => unsupported();
  set isDismissOnClick(bool value) => unsupported();
  bool get isDismissOnClick => unsupported();
  ListenerId addListener(FutureOr<void> Function(TaskbarEvent) callback) =>
      unsupported();
  bool removeListener(ListenerId listenerId) => unsupported();
}

class WindowTaskbar {
  WindowTaskbar.fromHandle(this.nativeHandle);
  WindowTaskbar.borrowed(this.nativeHandle);
  final int nativeHandle;
  void dispose() => unsupported();
  static bool isSupported() => unsupported();
  static int getMaxThumbnailButtonCount() => unsupported();
  bool setProgressState(TaskbarProgressState state) => unsupported();
  TaskbarProgressState get progressState => unsupported();
  bool setProgressValue(double progress) => unsupported();
  double get progressValue => unsupported();
  bool setOverlayIcon(Image? icon, String description) => unsupported();
  Image? get overlayIcon => unsupported();
  String? get overlayIconDescription => unsupported();
  bool setThumbnail(Image? thumbnail) => unsupported();
  Image? get thumbnail => unsupported();
  bool resetThumbnail() => unsupported();
  bool addThumbnailButton(TaskbarThumbnailButton? button) => unsupported();
  bool insertThumbnailButton(int index, TaskbarThumbnailButton? button) =>
      unsupported();
  bool removeThumbnailButton(TaskbarThumbnailButton? button) => unsupported();
  bool removeThumbnailButtonById(TaskbarThumbnailButtonId buttonId) =>
      unsupported();
  bool removeThumbnailButtonAt(int index) => unsupported();
  void clearThumbnailButtons() => unsupported();
  int get thumbnailButtonCount => unsupported();
  TaskbarThumbnailButton? getThumbnailButtonAt(int index) => unsupported();
  TaskbarThumbnailButton? getThumbnailButtonById(
    TaskbarThumbnailButtonId buttonId,
  ) => unsupported();
  List<TaskbarThumbnailButton> get allThumbnailButtons => unsupported();
  bool startFlashing(TaskbarFlashOptions options) => unsupported();
  bool stopFlashing() => unsupported();
  ListenerId addListener(FutureOr<void> Function(TaskbarEvent) callback) =>
      unsupported();
  bool removeListener(ListenerId listenerId) => unsupported();
}

class PopupWindowOptions {
  const PopupWindowOptions({
    required this.nonActivating,
    required this.frameless,
    required this.visibleInTaskbar,
    required this.lightDismiss,
    required this.hasShadow,
    required this.level,
  });

  final bool nonActivating;
  final bool frameless;
  final bool visibleInTaskbar;
  final bool lightDismiss;
  final bool hasShadow;
  final WindowLevel level;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PopupWindowOptions &&
          other.nonActivating == nonActivating &&
          other.frameless == frameless &&
          other.visibleInTaskbar == visibleInTaskbar &&
          other.lightDismiss == lightDismiss &&
          other.hasShadow == hasShadow &&
          other.level == level);

  @override
  int get hashCode => Object.hash(
    nonActivating,
    frameless,
    visibleInTaskbar,
    lightDismiss,
    hasShadow,
    level,
  );

  @override
  String toString() =>
      'PopupWindowOptions(nonActivating: $nonActivating, frameless: $frameless, visibleInTaskbar: $visibleInTaskbar, lightDismiss: $lightDismiss, hasShadow: $hasShadow, level: $level)';
}

sealed class WindowEvent {
  const WindowEvent();

  WindowId get windowId;
}

final class WindowFocusedEvent extends WindowEvent {
  const WindowFocusedEvent({required this.windowId});

  @override
  final WindowId windowId;
}

final class WindowBlurredEvent extends WindowEvent {
  const WindowBlurredEvent({required this.windowId});

  @override
  final WindowId windowId;
}

final class WindowMinimizedEvent extends WindowEvent {
  const WindowMinimizedEvent({required this.windowId});

  @override
  final WindowId windowId;
}

final class WindowMaximizedEvent extends WindowEvent {
  const WindowMaximizedEvent({required this.windowId});

  @override
  final WindowId windowId;
}

final class WindowRestoredEvent extends WindowEvent {
  const WindowRestoredEvent({required this.windowId});

  @override
  final WindowId windowId;
}

final class WindowMovedEvent extends WindowEvent {
  const WindowMovedEvent({required this.windowId, required this.newPosition});

  @override
  final WindowId windowId;
  final Point newPosition;
}

final class WindowResizedEvent extends WindowEvent {
  const WindowResizedEvent({required this.windowId, required this.newSize});

  @override
  final WindowId windowId;
  final Size newSize;
}

final class WindowCreatedEvent extends WindowEvent {
  const WindowCreatedEvent({required this.windowId});

  @override
  final WindowId windowId;
}

final class WindowClosedEvent extends WindowEvent {
  const WindowClosedEvent({required this.windowId});

  @override
  final WindowId windowId;
}

final class WindowEnteredFullScreenEvent extends WindowEvent {
  const WindowEnteredFullScreenEvent({required this.windowId});

  @override
  final WindowId windowId;
}

final class WindowExitedFullScreenEvent extends WindowEvent {
  const WindowExitedFullScreenEvent({required this.windowId});

  @override
  final WindowId windowId;
}

final class WindowCloseRequestedEvent extends WindowEvent {
  const WindowCloseRequestedEvent({
    required this.windowId,
    required this.request,
  });

  @override
  final WindowId windowId;
  final EventRequest request;
}

final class WindowPropertyChangedEvent extends WindowEvent {
  const WindowPropertyChangedEvent({
    required this.windowId,
    required this.property,
  });

  @override
  final WindowId windowId;
  final WindowProperty property;
}

final class WindowOcclusionChangedEvent extends WindowEvent {
  const WindowOcclusionChangedEvent({
    required this.windowId,
    required this.occlusionState,
  });

  @override
  final WindowId windowId;
  final WindowOcclusionState occlusionState;
}

final class WindowDockedEvent extends WindowEvent {
  const WindowDockedEvent({required this.windowId, required this.side});

  @override
  final WindowId windowId;
  final WindowDockSide side;
}

final class WindowUndockedEvent extends WindowEvent {
  const WindowUndockedEvent({required this.windowId});

  @override
  final WindowId windowId;
}

final class WindowScaleFactorChangedEvent extends WindowEvent {
  const WindowScaleFactorChangedEvent({
    required this.windowId,
    required this.scaleFactor,
  });

  @override
  final WindowId windowId;
  final double scaleFactor;
}

final class WindowDismissRequestedEvent extends WindowEvent {
  const WindowDismissRequestedEvent({required this.windowId});

  @override
  final WindowId windowId;
}

final class WindowModifiersChangedEvent extends WindowEvent {
  const WindowModifiersChangedEvent({
    required this.windowId,
    required this.modifiers,
  });

  @override
  final WindowId windowId;
  final int modifiers;
}

final class WindowSafeAreaInsetsChangedEvent extends WindowEvent {
  const WindowSafeAreaInsetsChangedEvent({
    required this.windowId,
    required this.safeAreaInsets,
    required this.keyboardInsets,
  });

  @override
  final WindowId windowId;
  final EdgeInsets safeAreaInsets;
  final EdgeInsets keyboardInsets;
}

final class WindowBecameKeyEvent extends WindowEvent {
  const WindowBecameKeyEvent({required this.windowId});

  @override
  final WindowId windowId;
}

final class WindowResignedKeyEvent extends WindowEvent {
  const WindowResignedKeyEvent({required this.windowId});

  @override
  final WindowId windowId;
}

final class WindowBecameMainEvent extends WindowEvent {
  const WindowBecameMainEvent({required this.windowId});

  @override
  final WindowId windowId;
}

final class WindowResignedMainEvent extends WindowEvent {
  const WindowResignedMainEvent({required this.windowId});

  @override
  final WindowId windowId;
}

final class WindowPasteRequestedEvent extends WindowEvent {
  const WindowPasteRequestedEvent({required this.windowId});

  @override
  final WindowId windowId;
}

class Window {
  Window.fromHandle(this.nativeHandle);
  Window.borrowed(this.nativeHandle);
  final int nativeHandle;
  void dispose() => unsupported();
  static Window? create() => unsupported();
  static bool isCloseSupported() => unsupported();
  bool close() => unsupported();
  WindowId get id => unsupported();
  WindowNumber get nativeNumber => unsupported();
  View? get contentView => unsupported();
  Image? captureContentImage() => unsupported();
  void focus() => unsupported();
  void blur() => unsupported();
  bool get isFocused => unsupported();
  bool get isKeyWindow => unsupported();
  static bool isKeyWindowSupported() => unsupported();
  bool get isMainWindow => unsupported();
  static bool isMainWindowSupported() => unsupported();
  int get currentModifiers => unsupported();
  bool get isCapsLockOn => unsupported();
  WindowFocusId saveFocus() => unsupported();
  void clearFocus() => unsupported();
  bool restoreFocus(WindowFocusId focusId) => unsupported();
  bool discardSavedFocus(WindowFocusId focusId) => unsupported();
  bool get isTextComposing => unsupported();
  void show() => unsupported();
  void showInactive() => unsupported();
  void hide() => unsupported();
  bool get isVisible => unsupported();
  WindowOcclusionState get occlusionState => unsupported();
  static bool isOcclusionStateSupported() => unsupported();
  void maximize() => unsupported();
  bool setMaximizedVertically(bool isMaximizedVertically) => unsupported();
  bool get isMaximizedVertically => unsupported();
  static bool isVerticalMaximizeSupported() => unsupported();
  bool dock(WindowDockSide side, double width) => unsupported();
  bool undock() => unsupported();
  WindowDockSide get dockSide => unsupported();
  static bool isDockingSupported() => unsupported();
  void unmaximize() => unsupported();
  bool get isMaximized => unsupported();
  void minimize() => unsupported();
  void restore() => unsupported();
  bool get isMinimized => unsupported();
  set isFullScreen(bool value) => unsupported();
  bool get isFullScreen => unsupported();
  set bounds(Rectangle value) => unsupported();
  bool animateBounds(Rectangle bounds) => unsupported();
  static bool isBoundsAnimationSupported() => unsupported();
  Rectangle get bounds => unsupported();
  set contentBounds(Rectangle value) => unsupported();
  Rectangle get contentBounds => unsupported();
  Point clientToScreen(Point clientPoint) => unsupported();
  Point screenToClient(Point screenPoint) => unsupported();
  Rectangle clientRectToScreen(Rectangle clientRect) => unsupported();
  Rectangle screenRectToClient(Rectangle screenRect) => unsupported();
  EdgeInsets get frameInsets => unsupported();
  double get scaleFactor => unsupported();
  void setSize(Size size, bool animate) => unsupported();
  Size get size => unsupported();
  set contentSize(Size value) => unsupported();
  Size get contentSize => unsupported();
  set minimumSize(Size value) => unsupported();
  Size get minimumSize => unsupported();
  set maximumSize(Size value) => unsupported();
  Size get maximumSize => unsupported();
  set aspectRatio(double value) => unsupported();
  double get aspectRatio => unsupported();
  set isResizable(bool value) => unsupported();
  bool get isResizable => unsupported();
  set isMovable(bool value) => unsupported();
  bool get isMovable => unsupported();
  set isMinimizable(bool value) => unsupported();
  bool get isMinimizable => unsupported();
  set isMaximizable(bool value) => unsupported();
  bool get isMaximizable => unsupported();
  set isFullScreenable(bool value) => unsupported();
  bool get isFullScreenable => unsupported();
  set isClosable(bool value) => unsupported();
  bool get isClosable => unsupported();
  set isWindowControlButtonsVisible(bool value) => unsupported();
  bool get isWindowControlButtonsVisible => unsupported();
  set isAlwaysOnTop(bool value) => unsupported();
  bool get isAlwaysOnTop => unsupported();
  bool setLevel(WindowLevel level) => unsupported();
  WindowLevel get level => unsupported();
  set isAlwaysOnBottom(bool value) => unsupported();
  bool get isAlwaysOnBottom => unsupported();
  bool setParentWindow(Window? parent) => unsupported();
  Window? get parentWindow => unsupported();
  set isNonActivating(bool value) => unsupported();
  bool get isNonActivating => unsupported();
  bool setLightDismiss(bool isLightDismiss) => unsupported();
  bool get isLightDismiss => unsupported();
  bool setPopupWindow(Window? parent, PopupWindowOptions options) =>
      unsupported();
  bool get isPopupWindow => unsupported();
  PopupWindowOptions get popupWindowOptions => unsupported();
  set position(Point value) => unsupported();
  Point get position => unsupported();
  static bool isPositioningSupported() => unsupported();
  void center() => unsupported();
  void centerOnActiveDisplay() => unsupported();
  set title(String value) => unsupported();
  String? get title => unsupported();
  bool setTitleBarColors(Color background, Color foreground) => unsupported();
  bool resetTitleBarColors() => unsupported();
  bool setFrameless(bool isFrameless) => unsupported();
  bool get isFrameless => unsupported();
  set titleBarStyle(TitleBarStyle value) => unsupported();
  TitleBarStyle get titleBarStyle => unsupported();
  bool setCornerPreference(WindowCornerPreference preference) => unsupported();
  WindowCornerPreference get cornerPreference => unsupported();
  static bool isCornerPreferenceSupported() => unsupported();
  bool setCornerRadius(double radius) => unsupported();
  double get cornerRadius => unsupported();
  bool get hasAttachedSheet => unsupported();
  set accessibilityTitle(String value) => unsupported();
  String? get accessibilityTitle => unsupported();
  set closeButtonAccessibilityIdentifier(String value) => unsupported();
  String? get closeButtonAccessibilityIdentifier => unsupported();
  bool setContentUnderTitleBar(bool isContentUnderTitleBar) => unsupported();
  bool get isContentUnderTitleBar => unsupported();
  static bool isContentUnderTitleBarSupported() => unsupported();
  bool setContentProtection(bool isContentProtected) => unsupported();
  bool get isContentProtected => unsupported();
  static bool isContentProtectionSupported() => unsupported();
  set hasShadow(bool value) => unsupported();
  bool get hasShadow => unsupported();
  bool setCustomShadow(WindowShadow? shadow) => unsupported();
  WindowShadow? get customShadow => unsupported();
  set opacity(double value) => unsupported();
  double get opacity => unsupported();
  bool setVisualEffect(VisualEffect effect) => unsupported();
  VisualEffect get visualEffect => unsupported();
  static bool isVisualEffectSupported(VisualEffect effect) => unsupported();
  bool setBrightness(Brightness brightness) => unsupported();
  Brightness get brightness => unsupported();
  static bool isBrightnessSupported() => unsupported();
  bool get isStatusBarWindow => unsupported();
  bool setShape(WindowShape? shape) => unsupported();
  bool get isShaped => unsupported();
  static bool isShapeSupported() => unsupported();
  bool setInputShape(WindowShape? shape) => unsupported();
  bool get isInputShaped => unsupported();
  static bool isInputShapeSupported() => unsupported();
  set backgroundColor(Color value) => unsupported();
  Color get backgroundColor => unsupported();
  set isVisibleOnAllWorkspaces(bool value) => unsupported();
  bool get isVisibleOnAllWorkspaces => unsupported();
  bool setVisibleOnFullScreen(bool isVisibleOnFullScreen) => unsupported();
  bool get isVisibleOnFullScreen => unsupported();
  static bool isVisibleOnFullScreenSupported() => unsupported();
  bool grabKeyboard() => unsupported();
  bool ungrabKeyboard() => unsupported();
  bool get isKeyboardGrabbed => unsupported();
  static bool isKeyboardGrabSupported() => unsupported();
  set isVisibleInTaskbar(bool value) => unsupported();
  bool get isVisibleInTaskbar => unsupported();
  WindowTaskbar? get taskbar => unsupported();
  bool setIgnoreMouseEvents(bool isIgnoreMouseEvents, bool forward) =>
      unsupported();
  bool get isIgnoreMouseEvents => unsupported();
  bool get isMouseMoveForwardingEnabled => unsupported();
  static bool isMouseMoveForwardingSupported() => unsupported();
  set isFocusable(bool value) => unsupported();
  bool get isFocusable => unsupported();
  bool showSystemMenu(Point position) => unsupported();
  static bool isSystemMenuSupported() => unsupported();
  bool setMaximizeButtonBounds(Rectangle bounds) => unsupported();
  Rectangle get maximizeButtonBounds => unsupported();
  static bool isMaximizeButtonBoundsSupported() => unsupported();
  bool performTitleBarDoubleClick() => unsupported();
  void startDragging() => unsupported();
  void startResizing(ResizeEdge edge) => unsupported();
  EdgeInsets get safeAreaInsets => unsupported();
  EdgeInsets get keyboardInsets => unsupported();
  bool setEdgeToEdge(bool isEdgeToEdge) => unsupported();
  bool get isEdgeToEdge => unsupported();
  bool setSystemBarContentBrightness(Brightness brightness) => unsupported();
  Brightness get systemBarContentBrightness => unsupported();
  bool setKeepScreenOn(bool isKeepScreenOn) => unsupported();
  bool get isKeepScreenOn => unsupported();
  bool setPreferredOrientation(WindowOrientation orientation) => unsupported();
  WindowOrientation get preferredOrientation => unsupported();
  bool setScreenLuminance(double luminance) => unsupported();
  double get screenLuminance => unsupported();
  ListenerId addListener(FutureOr<void> Function(WindowEvent) callback) =>
      unsupported();
  bool removeListener(ListenerId listenerId) => unsupported();
}

class WebAuthResult {
  const WebAuthResult({
    required this.status,
    required this.callbackUrl,
    required this.errorMessage,
  });

  final WebAuthStatus status;
  final String? callbackUrl;
  final String? errorMessage;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is WebAuthResult &&
          other.status == status &&
          other.callbackUrl == callbackUrl &&
          other.errorMessage == errorMessage);

  @override
  int get hashCode => Object.hash(status, callbackUrl, errorMessage);

  @override
  String toString() =>
      'WebAuthResult(status: $status, callbackUrl: $callbackUrl, errorMessage: $errorMessage)';
}

class WebAuthSession {
  WebAuthSession.fromHandle(this.nativeHandle);
  WebAuthSession.borrowed(this.nativeHandle);
  final int nativeHandle;
  void dispose() => unsupported();
  static WebAuthSession? create(String authUrl, String callbackScheme) =>
      unsupported();
  static bool isSupported() => unsupported();
  static bool isEphemeralSupported() => unsupported();
  String? get authUrl => unsupported();
  String? get callbackScheme => unsupported();
  void setCallbackHttpsTarget(String host, String path) => unsupported();
  String? get callbackHttpsHost => unsupported();
  String? get callbackHttpsPath => unsupported();
  void setPrefersEphemeral(bool isEphemeral) => unsupported();
  bool prefersEphemeral() => unsupported();
  set parentWindow(Window? value) => unsupported();
  Window? get parentWindow => unsupported();
  bool get isActive => unsupported();
  bool start(void Function(WebAuthResult) callback) => unsupported();
  void cancel() => unsupported();
}

class WindowManager {
  const WindowManager._();
  static const WindowManager instance = WindowManager._();
  Window? get(WindowId id) => unsupported();
  List<Window> getAll() => unsupported();
  Window? getCurrent() => unsupported();
  Window? getFocused() => unsupported();
  Window? getKeyWindow() => unsupported();
  Window? getMainWindow() => unsupported();
  Window? getWindowAtPoint(Point point, WindowId excludedWindowId) =>
      unsupported();
  void setWillShowHook(void Function(int)? hook) => unsupported();
  void setWillHideHook(void Function(int)? hook) => unsupported();
  bool hasWillShowHook() => unsupported();
  bool hasWillHideHook() => unsupported();
  void handleWillShow(WindowId id) => unsupported();
  void handleWillHide(WindowId id) => unsupported();
  bool callOriginalShow(WindowId id) => unsupported();
  bool callOriginalHide(WindowId id) => unsupported();
  ListenerId addListener(FutureOr<void> Function(WindowEvent) callback) =>
      unsupported();
  bool removeListener(ListenerId listenerId) => unsupported();
}

sealed class WindowDragEvent {
  const WindowDragEvent();

  WindowId get windowId;
  Point get cursorPosition;
}

final class WindowDragMovedEvent extends WindowDragEvent {
  const WindowDragMovedEvent({
    required this.windowId,
    required this.cursorPosition,
  });

  @override
  final WindowId windowId;
  @override
  final Point cursorPosition;
}

final class WindowDragEndedEvent extends WindowDragEvent {
  const WindowDragEndedEvent({
    required this.windowId,
    required this.cursorPosition,
  });

  @override
  final WindowId windowId;
  @override
  final Point cursorPosition;
}

final class WindowDragCancelledEvent extends WindowDragEvent {
  const WindowDragCancelledEvent({
    required this.windowId,
    required this.cursorPosition,
  });

  @override
  final WindowId windowId;
  @override
  final Point cursorPosition;
}

class WindowDragSession {
  WindowDragSession.fromHandle(this.nativeHandle);
  WindowDragSession.borrowed(this.nativeHandle);
  final int nativeHandle;
  void dispose() => unsupported();
  static WindowDragSession? create() => unsupported();
  static bool isRecommendedForCapturedGesture() => unsupported();
  static Rectangle getResizeHandleBounds(
    Size size,
    double thickness,
    ResizeEdge edge,
  ) => unsupported();
  static bool hasReachedDragThreshold(Point displacement) => unsupported();
  bool start(Window? window, Point anchor) => unsupported();
  void cancel() => unsupported();
  bool get isActive => unsupported();
  WindowId get windowId => unsupported();
  Point get anchor => unsupported();
  ListenerId addListener(FutureOr<void> Function(WindowDragEvent) callback) =>
      unsupported();
  bool removeListener(ListenerId listenerId) => unsupported();
}

sealed class DragSourceEvent {
  const DragSourceEvent();

  WindowId get windowId;
  Point get position;
}

final class DragSourceEndedEvent extends DragSourceEvent {
  const DragSourceEndedEvent({
    required this.windowId,
    required this.position,
    required this.operation,
  });

  @override
  final WindowId windowId;
  @override
  final Point position;
  final DragOperation operation;
}

class DragSource {
  DragSource.fromHandle(this.nativeHandle);
  DragSource.borrowed(this.nativeHandle);
  final int nativeHandle;
  void dispose() => unsupported();
  static DragSource? create() => unsupported();
  static bool isSupported() => unsupported();
  static bool isPositionSupported() => unsupported();
  static bool isOperationSelectionSupported() => unsupported();
  set filePaths(List<String> value) => unsupported();
  List<String> get filePaths => unsupported();
  set text(String? value) => unsupported();
  String? get text => unsupported();
  set image(Image? value) => unsupported();
  Image? get image => unsupported();
  set dragOperation(DragOperation value) => unsupported();
  DragOperation get dragOperation => unsupported();
  bool startDragging(Window? window) => unsupported();
  bool get isDragging => unsupported();
  ListenerId addListener(FutureOr<void> Function(DragSourceEvent) callback) =>
      unsupported();
  bool removeListener(ListenerId listenerId) => unsupported();
}

sealed class DropTargetEvent {
  const DropTargetEvent();

  WindowId get windowId;
  Point get position;
}

final class DropTargetEnteredEvent extends DropTargetEvent {
  const DropTargetEnteredEvent({
    required this.windowId,
    required this.position,
  });

  @override
  final WindowId windowId;
  @override
  final Point position;
}

final class DropTargetMovedEvent extends DropTargetEvent {
  const DropTargetMovedEvent({required this.windowId, required this.position});

  @override
  final WindowId windowId;
  @override
  final Point position;
}

final class DropTargetExitedEvent extends DropTargetEvent {
  const DropTargetExitedEvent({required this.windowId, required this.position});

  @override
  final WindowId windowId;
  @override
  final Point position;
}

final class DropTargetDroppedEvent extends DropTargetEvent {
  const DropTargetDroppedEvent({
    required this.windowId,
    required this.position,
    required this.filePaths,
    required this.text,
  });

  @override
  final WindowId windowId;
  @override
  final Point position;
  final List<String> filePaths;
  final String? text;
}

final class DropTargetValidatingEvent extends DropTargetEvent {
  const DropTargetValidatingEvent({
    required this.windowId,
    required this.position,
  });

  @override
  final WindowId windowId;
  @override
  final Point position;
}

final class DropTargetReceivingEvent extends DropTargetEvent {
  const DropTargetReceivingEvent({
    required this.windowId,
    required this.position,
  });

  @override
  final WindowId windowId;
  @override
  final Point position;
}

final class DropTargetFailedEvent extends DropTargetEvent {
  const DropTargetFailedEvent({
    required this.windowId,
    required this.position,
    required this.message,
  });

  @override
  final WindowId windowId;
  @override
  final Point position;
  final String? message;
}

class DropTarget {
  DropTarget.fromHandle(this.nativeHandle);
  DropTarget.borrowed(this.nativeHandle);
  final int nativeHandle;
  void dispose() => unsupported();
  static DropTarget? create(Window? window) => unsupported();
  static bool isSupported() => unsupported();
  WindowId get windowId => unsupported();
  set dropOperation(DragOperation value) => unsupported();
  DragOperation get dropOperation => unsupported();
  set isEnabled(bool value) => unsupported();
  bool get isEnabled => unsupported();
  bool get isActive => unsupported();
  void releaseTemporaryFiles() => unsupported();
  ListenerId addListener(FutureOr<void> Function(DropTargetEvent) callback) =>
      unsupported();
  bool removeListener(ListenerId listenerId) => unsupported();
}

class PopupLayoutResult {
  const PopupLayoutResult({
    required this.bounds,
    required this.resolvedEdge,
    required this.arrowOffset,
    required this.flipped,
  });

  final Rectangle bounds;
  final Placement resolvedEdge;
  final double arrowOffset;
  final bool flipped;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PopupLayoutResult &&
          other.bounds == bounds &&
          other.resolvedEdge == resolvedEdge &&
          other.arrowOffset == arrowOffset &&
          other.flipped == flipped);

  @override
  int get hashCode => Object.hash(bounds, resolvedEdge, arrowOffset, flipped);

  @override
  String toString() =>
      'PopupLayoutResult(bounds: $bounds, resolvedEdge: $resolvedEdge, arrowOffset: $arrowOffset, flipped: $flipped)';
}

class PositioningStrategy {
  PositioningStrategy.fromHandle(this.nativeHandle);
  PositioningStrategy.borrowed(this.nativeHandle);
  final int nativeHandle;
  void dispose() => unsupported();
  static PositioningStrategy? absolute(Point point) => unsupported();
  static PositioningStrategy? cursorPosition() => unsupported();
  static PositioningStrategy? relativeWithRectAndOffset(
    Rectangle rect,
    Point offset,
  ) => unsupported();
  static PositioningStrategy? relativeWithWindowAndOffset(
    Window? window,
    Point offset,
  ) => unsupported();
  static PopupLayoutResult computeAnchoredPopupLayout(
    Rectangle anchorScreenRect,
    Size popupSize,
    Placement preferredPlacement,
    Rectangle workArea,
    double margin,
    double gap,
  ) => unsupported();
  PositioningStrategyType get type => unsupported();
  Point get absolutePosition => unsupported();
  Rectangle get relativeRectangle => unsupported();
  Point get relativeOffset => unsupported();
  Window? get relativeWindow => unsupported();
}

sealed class MenuEvent {
  const MenuEvent();
}

final class MenuOpenedEvent extends MenuEvent {
  const MenuOpenedEvent({required this.menuId});

  final MenuId menuId;
}

final class MenuClosedEvent extends MenuEvent {
  const MenuClosedEvent({required this.menuId});

  final MenuId menuId;
}

final class MenuItemClickedEvent extends MenuEvent {
  const MenuItemClickedEvent({required this.itemId});

  final MenuItemId itemId;
}

final class MenuItemSubmenuOpenedEvent extends MenuEvent {
  const MenuItemSubmenuOpenedEvent({required this.itemId});

  final MenuItemId itemId;
}

final class MenuItemSubmenuClosedEvent extends MenuEvent {
  const MenuItemSubmenuClosedEvent({required this.itemId});

  final MenuItemId itemId;
}

final class MenuItemValidatingEvent extends MenuEvent {
  const MenuItemValidatingEvent({required this.itemId});

  final MenuItemId itemId;
}

class MenuItem {
  MenuItem.fromHandle(this.nativeHandle);
  MenuItem.borrowed(this.nativeHandle);
  final int nativeHandle;
  void dispose() => unsupported();
  static MenuItem? createWithLabelAndType(String label, MenuItemType type) =>
      unsupported();
  MenuItemId get id => unsupported();
  MenuItemType get type => unsupported();
  set label(String? value) => unsupported();
  String? get label => unsupported();
  set icon(Image? value) => unsupported();
  Image? get icon => unsupported();
  set tooltip(String? value) => unsupported();
  String? get tooltip => unsupported();
  set accelerator(KeyboardAccelerator? value) => unsupported();
  KeyboardAccelerator get accelerator => unsupported();
  set isEnabled(bool value) => unsupported();
  bool get isEnabled => unsupported();
  bool setRole(MenuItemRole role) => unsupported();
  MenuItemRole get role => unsupported();
  set state(MenuItemState value) => unsupported();
  MenuItemState get state => unsupported();
  set radioGroup(int value) => unsupported();
  int get radioGroup => unsupported();
  set submenu(Menu? value) => unsupported();
  Menu? get submenu => unsupported();
  ListenerId addListener(FutureOr<void> Function(MenuEvent) callback) =>
      unsupported();
  bool removeListener(ListenerId listenerId) => unsupported();
}

class Menu {
  Menu.fromHandle(this.nativeHandle);
  Menu.borrowed(this.nativeHandle);
  final int nativeHandle;
  void dispose() => unsupported();
  static Menu? create() => unsupported();
  MenuId get id => unsupported();
  bool setBackend(MenuBackend backend) => unsupported();
  MenuBackend get backend => unsupported();
  static bool isBackendSupported(MenuBackend backend) => unsupported();
  void addItem(MenuItem? item) => unsupported();
  void insertItem(int index, MenuItem? item) => unsupported();
  bool removeItem(MenuItem? item) => unsupported();
  bool removeItemById(MenuItemId itemId) => unsupported();
  bool removeItemAt(int index) => unsupported();
  void clear() => unsupported();
  void addSeparator() => unsupported();
  void insertSeparator(int index) => unsupported();
  int get itemCount => unsupported();
  MenuItem? getItemAt(int index) => unsupported();
  MenuItem? getItemById(MenuItemId itemId) => unsupported();
  List<MenuItem> get allItems => unsupported();
  bool open(PositioningStrategy strategy, Placement placement) => unsupported();
  bool close() => unsupported();
  ListenerId addListener(FutureOr<void> Function(MenuEvent) callback) =>
      unsupported();
  bool removeListener(ListenerId listenerId) => unsupported();
}

sealed class TrayIconEvent {
  const TrayIconEvent();
}

final class TrayIconClickedEvent extends TrayIconEvent {
  const TrayIconClickedEvent({required this.trayIconId});

  final TrayIconId trayIconId;
}

final class TrayIconRightClickedEvent extends TrayIconEvent {
  const TrayIconRightClickedEvent({required this.trayIconId});

  final TrayIconId trayIconId;
}

final class TrayIconDoubleClickedEvent extends TrayIconEvent {
  const TrayIconDoubleClickedEvent({required this.trayIconId});

  final TrayIconId trayIconId;
}

class TrayIcon {
  TrayIcon.fromHandle(this.nativeHandle);
  TrayIcon.borrowed(this.nativeHandle);
  final int nativeHandle;
  void dispose() => unsupported();
  static TrayIcon? create() => unsupported();
  static TrayIcon? createWithIdentifier(String identifier) => unsupported();
  TrayIconId getId() => unsupported();
  String? get identifier => unsupported();
  set icon(Image? value) => unsupported();
  Image? get icon => unsupported();
  set isIconTemplate(bool value) => unsupported();
  bool get isIconTemplate => unsupported();
  set iconSize(Size value) => unsupported();
  Size get iconSize => unsupported();
  set iconPosition(TrayIconPosition value) => unsupported();
  TrayIconPosition get iconPosition => unsupported();
  void setTitle(String? title) => unsupported();
  String? getTitle() => unsupported();
  void setTooltip(String? tooltip) => unsupported();
  String? getTooltip() => unsupported();
  set contentView(View? value) => unsupported();
  View? get contentView => unsupported();
  void setContextMenu(Menu? menu) => unsupported();
  Menu? getContextMenu() => unsupported();
  void setContextMenuTrigger(ContextMenuTrigger trigger) => unsupported();
  ContextMenuTrigger getContextMenuTrigger() => unsupported();
  void configurePlatformDefaults() => unsupported();
  Rectangle getBounds() => unsupported();
  bool setVisible(bool visible) => unsupported();
  bool isVisible() => unsupported();
  bool openContextMenu() => unsupported();
  bool closeContextMenu() => unsupported();
  ListenerId addListener(FutureOr<void> Function(TrayIconEvent) callback) =>
      unsupported();
  bool removeListener(ListenerId listenerId) => unsupported();
}

class TrayManager {
  const TrayManager._();
  static const TrayManager instance = TrayManager._();
  bool isSupported() => unsupported();
  TrayIcon? get(TrayIconId id) => unsupported();
  List<TrayIcon> getAll() => unsupported();
}

class ShortcutOptions {
  const ShortcutOptions({
    required this.accelerator,
    this.callback,
    required this.description,
    required this.scope,
    required this.enabled,
  });

  final String? accelerator;
  final void Function()? callback;
  final String? description;
  final ShortcutScope scope;
  final bool enabled;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ShortcutOptions &&
          other.accelerator == accelerator &&
          other.description == description &&
          other.scope == scope &&
          other.enabled == enabled);

  @override
  int get hashCode => Object.hash(accelerator, description, scope, enabled);

  @override
  String toString() =>
      'ShortcutOptions(accelerator: $accelerator, description: $description, scope: $scope, enabled: $enabled)';
}

sealed class ShortcutEvent {
  const ShortcutEvent();

  ShortcutId get shortcutId;
  String? get accelerator;
}

final class ShortcutActivatedEvent extends ShortcutEvent {
  const ShortcutActivatedEvent({
    required this.shortcutId,
    required this.accelerator,
  });

  @override
  final ShortcutId shortcutId;
  @override
  final String? accelerator;
}

final class ShortcutRegisteredEvent extends ShortcutEvent {
  const ShortcutRegisteredEvent({
    required this.shortcutId,
    required this.accelerator,
  });

  @override
  final ShortcutId shortcutId;
  @override
  final String? accelerator;
}

final class ShortcutUnregisteredEvent extends ShortcutEvent {
  const ShortcutUnregisteredEvent({
    required this.shortcutId,
    required this.accelerator,
  });

  @override
  final ShortcutId shortcutId;
  @override
  final String? accelerator;
}

final class ShortcutRegistrationFailedEvent extends ShortcutEvent {
  const ShortcutRegistrationFailedEvent({
    required this.shortcutId,
    required this.accelerator,
    required this.errorMessage,
  });

  @override
  final ShortcutId shortcutId;
  @override
  final String? accelerator;
  final String? errorMessage;
}

final class ShortcutReleasedEvent extends ShortcutEvent {
  const ShortcutReleasedEvent({
    required this.shortcutId,
    required this.accelerator,
  });

  @override
  final ShortcutId shortcutId;
  @override
  final String? accelerator;
}

class Shortcut {
  Shortcut.fromHandle(this.nativeHandle);
  Shortcut.borrowed(this.nativeHandle);
  final int nativeHandle;
  void dispose() => unsupported();
  static Shortcut? createWithIdAndOptions(
    ShortcutId id,
    ShortcutOptions options,
  ) => unsupported();
  static Shortcut? createWithIdAndAcceleratorAndCallback(
    ShortcutId id,
    String accelerator,
    void Function() callback,
  ) => unsupported();
  ShortcutId get id => unsupported();
  String? get accelerator => unsupported();
  String? get registrationKey => unsupported();
  String? get triggerDescription => unsupported();
  String? get description => unsupported();
  set description(String value) => unsupported();
  ShortcutScope get scope => unsupported();
  set isEnabled(bool value) => unsupported();
  bool get isEnabled => unsupported();
  void invoke() => unsupported();
  void setCallback(void Function() callback) => unsupported();
}

class ShortcutManager {
  const ShortcutManager._();
  static const ShortcutManager instance = ShortcutManager._();
  bool isSupported() => unsupported();
  Shortcut? registerWithAcceleratorAndCallback(
    String accelerator,
    void Function() callback,
  ) => unsupported();
  Shortcut? registerWithOptions(ShortcutOptions options) => unsupported();
  ShortcutId requestRegistration(
    ShortcutOptions options,
    String registrationKey,
  ) => unsupported();
  bool cancelRegistration(ShortcutId requestId) => unsupported();
  int cancelPendingRegistrations(String registrationKeyPrefix) => unsupported();
  bool isRegistrationPending(ShortcutId requestId) => unsupported();
  bool unregisterWithId(ShortcutId id) => unsupported();
  bool unregisterWithAccelerator(String accelerator) => unsupported();
  int unregisterAll() => unsupported();
  Shortcut? getWithId(ShortcutId id) => unsupported();
  Shortcut? getWithAccelerator(String accelerator) => unsupported();
  List<Shortcut> getAll() => unsupported();
  List<Shortcut> getByScope(ShortcutScope scope) => unsupported();
  bool isAvailable(String accelerator) => unsupported();
  bool isValidAccelerator(String accelerator) => unsupported();
  void setEnabled(bool enabled) => unsupported();
  bool isEnabled() => unsupported();
  void emitShortcutActivated(ShortcutId id, String accelerator) =>
      unsupported();
  ListenerId addListener(FutureOr<void> Function(ShortcutEvent) callback) =>
      unsupported();
  bool removeListener(ListenerId listenerId) => unsupported();
}

class KeyboardMonitor {
  KeyboardMonitor.fromHandle(this.nativeHandle);
  KeyboardMonitor.borrowed(this.nativeHandle);
  final int nativeHandle;
  void dispose() => unsupported();
  static KeyboardMonitor? create() => unsupported();
  void start() => unsupported();
  void stop() => unsupported();
  bool get isMonitoring => unsupported();
  ListenerId addListener(FutureOr<void> Function(KeyboardEvent) callback) =>
      unsupported();
  bool removeListener(ListenerId listenerId) => unsupported();
}

class ApplicationMetadata {
  const ApplicationMetadata({
    required this.identifier,
    required this.name,
    this.icon,
  });

  final String? identifier;
  final String? name;
  final Image? icon;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ApplicationMetadata &&
          other.identifier == identifier &&
          other.name == name &&
          other.icon == icon);

  @override
  int get hashCode => Object.hash(identifier, name, icon);

  @override
  String toString() =>
      'ApplicationMetadata(identifier: $identifier, name: $name, icon: $icon)';
}

class FrontmostApplication {
  const FrontmostApplication({
    required this.processId,
    required this.identifier,
    required this.name,
  });

  final int processId;
  final String? identifier;
  final String? name;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FrontmostApplication &&
          other.processId == processId &&
          other.identifier == identifier &&
          other.name == name);

  @override
  int get hashCode => Object.hash(processId, identifier, name);

  @override
  String toString() =>
      'FrontmostApplication(processId: $processId, identifier: $identifier, name: $name)';
}

sealed class ApplicationEvent {
  const ApplicationEvent();
}

final class ApplicationStartedEvent extends ApplicationEvent {
  const ApplicationStartedEvent();
}

final class ApplicationExitingEvent extends ApplicationEvent {
  const ApplicationExitingEvent({required this.exitCode});

  final int exitCode;
}

final class ApplicationActivatedEvent extends ApplicationEvent {
  const ApplicationActivatedEvent();
}

final class ApplicationDeactivatedEvent extends ApplicationEvent {
  const ApplicationDeactivatedEvent();
}

final class ApplicationQuitRequestedEvent extends ApplicationEvent {
  const ApplicationQuitRequestedEvent({required this.request});

  final EventRequest request;
}

final class ApplicationSystemBrightnessChangedEvent extends ApplicationEvent {
  const ApplicationSystemBrightnessChangedEvent({required this.brightness});

  final Brightness brightness;
}

final class ApplicationSecondInstanceEvent extends ApplicationEvent {
  const ApplicationSecondInstanceEvent({
    required this.arguments,
    required this.workingDirectory,
  });

  final List<String> arguments;
  final String? workingDirectory;
}

final class ApplicationReopenedEvent extends ApplicationEvent {
  const ApplicationReopenedEvent({required this.hasVisibleWindows});

  final bool hasVisibleWindows;
}

final class ApplicationSystemShutdownEvent extends ApplicationEvent {
  const ApplicationSystemShutdownEvent({required this.shutdownReason});

  final SystemShutdownReason shutdownReason;
}

final class ApplicationSystemSessionChangedEvent extends ApplicationEvent {
  const ApplicationSystemSessionChangedEvent({
    required this.sessionChangeReason,
    required this.sessionId,
  });

  final SystemSessionChangeReason sessionChangeReason;
  final int sessionId;
}

final class RunningApplicationLaunchedEvent extends ApplicationEvent {
  const RunningApplicationLaunchedEvent({required this.application});

  final RunningApplication application;
}

final class RunningApplicationTerminatedEvent extends ApplicationEvent {
  const RunningApplicationTerminatedEvent({required this.application});

  final RunningApplication application;
}

final class ApplicationLifecyclePhaseChangedEvent extends ApplicationEvent {
  const ApplicationLifecyclePhaseChangedEvent({required this.phase});

  final ApplicationLifecyclePhase phase;
}

final class ApplicationMemoryWarningEvent extends ApplicationEvent {
  const ApplicationMemoryWarningEvent({required this.level});

  final MemoryPressureLevel level;
}

final class ApplicationLocaleChangedEvent extends ApplicationEvent {
  const ApplicationLocaleChangedEvent({required this.locale});

  final String? locale;
}

class RunningApplication {
  RunningApplication.fromHandle(this.nativeHandle);
  RunningApplication.borrowed(this.nativeHandle);
  final int nativeHandle;
  void dispose() => unsupported();
  int get processId => unsupported();
  String? get identifier => unsupported();
  String? get name => unsupported();
  Image? get icon => unsupported();
  bool get isFrontmost => unsupported();
}

class Application {
  const Application._();
  static const Application instance = Application._();
  String? getEnvironmentValue(String name) => unsupported();
  bool setIdentifier(String identifier) => unsupported();
  String? getIdentifier() => unsupported();
  int run() => unsupported();
  int runWithWindow(Window? window) => unsupported();
  void quit(int exitCode) => unsupported();
  bool isRunning() => unsupported();
  bool isSingleInstance() => unsupported();
  bool requestSingleInstanceLock(String identifier, List<String> arguments) =>
      unsupported();
  bool hasSingleInstanceLock() => unsupported();
  void releaseSingleInstanceLock() => unsupported();
  bool show() => unsupported();
  bool hide() => unsupported();
  bool isVisible() => unsupported();
  bool setIcon(String iconPath) => unsupported();
  bool setIconImage(Image? image) => unsupported();
  bool resetIcon() => unsupported();
  bool setTerminateAfterLastWindowClosed(bool isEnabled) => unsupported();
  bool shouldTerminateAfterLastWindowClosed() => unsupported();
  bool isActive() => unsupported();
  ApplicationLifecyclePhase getLifecyclePhase() => unsupported();
  bool deactivate() => unsupported();
  bool setDockIconVisible(bool visible) => unsupported();
  bool setProgressBar(double progress) => unsupported();
  bool setBadgeLabel(String label) => unsupported();
  String? getBadgeLabel() => unsupported();
  bool setBrightness(Brightness brightness) => unsupported();
  Brightness getSystemBrightness() => unsupported();
  String? getSystemLocale() => unsupported();
  List<String> getPreferredLanguages() => unsupported();
  bool setMenuBar(Menu? menu) => unsupported();
  Window? getPrimaryWindow() => unsupported();
  void setPrimaryWindow(Window? window) => unsupported();
  List<Window> getAllWindows() => unsupported();
  FrontmostApplication getFrontmostApplication() => unsupported();
  List<RunningApplication> getRunningApplications() => unsupported();
  ApplicationMetadata resolveAppMetadata(String identifierOrPath) =>
      unsupported();
  void setLogLevel(LogLevel level) => unsupported();
  LogLevel getLogLevel() => unsupported();
  bool setLogFile(String path) => unsupported();
  String? getLogFile() => unsupported();
  ListenerId addListener(FutureOr<void> Function(ApplicationEvent) callback) =>
      unsupported();
  bool removeListener(ListenerId listenerId) => unsupported();
}
