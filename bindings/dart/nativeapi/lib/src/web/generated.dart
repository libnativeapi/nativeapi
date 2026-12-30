// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

// ignore_for_file: unused_import, unnecessary_import

import 'dart:async';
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
  bool isDiskSpaceSupported() => unsupported();
  List<String> getDiskMountPoints() => unsupported();
  DiskSpace getDiskSpaceForPath(String path) => unsupported();
  bool isDirectoryWatchingSupported() => unsupported();
  bool reveal(String path) => unsupported();
  bool openPath(String path) => unsupported();
  FileWatchId watchDirectory(String path) => unsupported();
  bool unwatchDirectory(FileWatchId watchId) => unsupported();
  bool isWatchingDirectory(FileWatchId watchId) => unsupported();
  FileReadTextResult readUtf8TextFile(String path, int maxBytes) =>
      unsupported();
  String? getUserConfigDirectory() => unsupported();
  String? getUserStateDirectory() => unsupported();
  ListenerId addListener(FutureOr<void> Function(FileWatchEvent) callback) =>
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
  List<String> getFamilies() => unsupported();
  Map<String, String> getFamilyDisplayNames() => unsupported();
  FontFamilyInfo getFamilyInfo(String familyName) => unsupported();
  bool hasFamily(String familyName) => unsupported();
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

class Image {
  Image.fromHandle(this.nativeHandle);
  Image.borrowed(this.nativeHandle);
  final int nativeHandle;
  void dispose() => unsupported();
  static Image? fromFile(String filePath) => unsupported();
  static Image? fromBase64(String base64Data) => unsupported();
  Size get size => unsupported();
  String? get format => unsupported();
  String? toBase64() => unsupported();
  bool saveToFile(String filePath) => unsupported();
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
  bool start(int processId, bool excludeOwnAudio) => unsupported();
  bool pause() => unsupported();
  bool resume() => unsupported();
  bool stop() => unsupported();
  bool get isActive => unsupported();
  bool get isPaused => unsupported();
  ListenerId addListener(FutureOr<void> Function(AudioCaptureEvent) callback) =>
      unsupported();
  bool removeListener(ListenerId listenerId) => unsupported();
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
  });

  final String? fontFamily;
  final double fontSize;
  final int fontWeight;
  final bool italic;
  final double maxWidth;
  final int lineLimit;
  final double lineSpacing;
  final double tracking;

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
          other.tracking == tracking);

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
  );

  @override
  String toString() =>
      'TextMeasureOptions(fontFamily: $fontFamily, fontSize: $fontSize, fontWeight: $fontWeight, italic: $italic, maxWidth: $maxWidth, lineLimit: $lineLimit, lineSpacing: $lineSpacing, tracking: $tracking)';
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
  static void beginUpdates() => unsupported();
  static void endUpdates(bool redraw) => unsupported();
  static bool isUpdating() => unsupported();
  static void setFrames(List<ViewFrameUpdate> updates) => unsupported();
  static Size measureText(String text, TextMeasureOptions options) =>
      unsupported();
  static FontMetrics measureFontMetrics(FontMetricsOptions options) =>
      unsupported();
  bool requestUpdate() => unsupported();
  void cancelUpdate() => unsupported();
  bool get isUpdatePending => unsupported();
  ViewId get id => unsupported();
  ViewBackend get backend => unsupported();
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
  set lineLimit(int value) => unsupported();
  int get lineLimit => unsupported();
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

class CanvasView extends View {
  CanvasView.fromHandle(super.nativeHandle) : super.fromHandle();
  CanvasView.borrowed(super.nativeHandle) : super.borrowed();
  static CanvasView? create() => unsupported();
  void setPath(List<PathCommand> commands, bool evenOdd) => unsupported();
  void setFillColor(Color color) => unsupported();
  void clearFill() => unsupported();
  void setStroke(Color color, double width) => unsupported();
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
  void focus() => unsupported();
  void blur() => unsupported();
  bool get isFocused => unsupported();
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
  EdgeInsets get frameInsets => unsupported();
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
  set position(Point value) => unsupported();
  Point get position => unsupported();
  void center() => unsupported();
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

class Application {
  const Application._();
  static const Application instance = Application._();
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
  bool setTerminateAfterLastWindowClosed(bool isEnabled) => unsupported();
  bool shouldTerminateAfterLastWindowClosed() => unsupported();
  bool isActive() => unsupported();
  bool deactivate() => unsupported();
  bool setDockIconVisible(bool visible) => unsupported();
  bool setProgressBar(double progress) => unsupported();
  bool setBadgeLabel(String label) => unsupported();
  bool setBrightness(Brightness brightness) => unsupported();
  Brightness getSystemBrightness() => unsupported();
  bool setMenuBar(Menu? menu) => unsupported();
  Window? getPrimaryWindow() => unsupported();
  void setPrimaryWindow(Window? window) => unsupported();
  List<Window> getAllWindows() => unsupported();
  FrontmostApplication getFrontmostApplication() => unsupported();
  void setLogLevel(LogLevel level) => unsupported();
  LogLevel getLogLevel() => unsupported();
  bool setLogFile(String path) => unsupported();
  String? getLogFile() => unsupported();
  ListenerId addListener(FutureOr<void> Function(ApplicationEvent) callback) =>
      unsupported();
  bool removeListener(ListenerId listenerId) => unsupported();
}
