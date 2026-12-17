// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

// ignore_for_file: unused_import, unnecessary_import

import 'capture_source.dart';
import 'foundation/geometry.dart';
import 'image.dart';
import 'window.dart';
import 'unsupported.dart';

/// Allowed source types and the owner of the system selection UI.
class CaptureSourceSelectionOptions {
  /// Creates a [CaptureSourceSelectionOptions] value.
  const CaptureSourceSelectionOptions({
    required this.allowDisplays,
    required this.allowWindows,
    this.parentWindow,
  });

  /// Allow a display; at least one source type must be allowed.
  final bool allowDisplays;

  /// Allow a window, including other applications' windows.
  final bool allowWindows;

  /// Owner of the picker, not the captured window; nullptr uses the current window.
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

/// Shared screenshot and recording configuration, copied when submitted.
class ScreenCaptureOptions {
  /// Creates a [ScreenCaptureOptions] value.
  const ScreenCaptureOptions({
    required this.includeCursor,
    required this.excludeOwnWindows,
    required this.cropEnabled,
    required this.crop,
  });

  /// Include the pointer in the captured pixels; unsupported modes fail.
  final bool includeCursor;

  /// Exclude this application's own windows from display captures when supported.
  final bool excludeOwnWindows;

  /// Apply crop; when false the rectangle is ignored.
  final bool cropEnabled;

  /// Source-local physical pixels, top-left origin, not global logical coordinates. All components must be finite integers, x/y &gt;= 0, width/height &gt; 0, in bounds.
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

/// Asynchronously selects capture targets and obtains independent SDR images.
///
/// Calls use the host UI thread and require a running event loop. Completions run on a later UI-loop turn exactly once. Without a dispatcher, failure is delivered synchronously on the caller thread. An empty callback does nothing. Runtime shutdown can revoke pending deliveries. Queries never prompt for permission.
///
/// ```cpp
/// auto source = CaptureSource::FromDisplay(DisplayManager::GetInstance().GetPrimary());
/// ScreenCapturer::Capture(source, {}, [](bool ok, std::shared_ptr<Image> image) {
///   if (ok) image->SaveToFile("/tmp/screenshot.png");
/// });
/// ```
///
/// **Note:** Platform availability:
/// - macOS: ⚠️ ScreenCaptureKit on macOS 14+; selection uses the system sharing picker
/// - Windows: ⚠️ Windows 10 2004+; picker needs an owner window and both source types enabled; system-selected sources have type Unknown
/// - Linux: ❌ Not implemented - Queries return false and operations fail
/// - Android: ❌ Not implemented - Queries return false and operations fail
/// - iOS: ❌ Not implemented - Queries return false and operations fail
/// - OpenHarmony: ❌ Not implemented - Queries return false and operations fail
class ScreenCapturer {
  const ScreenCapturer._();

  /// The shared instance backed by the native singleton.
  static const ScreenCapturer instance = ScreenCapturer._();

  /// Checks for a usable capture backend, not permission or target validity.
  static bool isSupported() => unsupported();

  /// Checks screen and system audio capture access without prompting.
  ///
  /// Returns: false for denied, undetermined or unavailable permission.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Screen Recording preflight, independent of Accessibility.
  /// - Windows: ⚠️ No shared grant. Returns false, check backend support separately.
  /// - Linux: ⚠️ No shared grant. Returns false, portal grants are per session.
  /// - Android: ❌ Unsupported.
  /// - iOS: ❌ Unsupported.
  /// - OpenHarmony: ❌ Unsupported.
  static bool hasPermission() => unsupported();

  /// Requests system capture permission from the UI thread.
  ///
  /// Returns: false when not granted or no shared permission exists.
  ///
  /// **See also:** HasPermission() for platform availability.
  static bool requestPermission() => unsupported();

  /// Opens the system recording privacy settings.
  ///
  /// Returns: false when no corresponding page exists or opening it failed.
  ///
  /// **See also:** HasPermission() for platform availability.
  static bool openPermissionSettings() => unsupported();

  /// Checks for an available interactive source selection backend.
  static bool isSourceSelectionSupported() => unsupported();

  /// Checks whether a target kind can be specified without the picker.
  ///
  /// - `type`: Kind to test; None always returns false.
  static bool isDirectCaptureSupported(CaptureSourceType type) => unsupported();

  /// Selects exactly one source in system UI; only one picker may be pending.
  ///
  /// - `options`: Allowed types and picker owner.
  /// - `callback`: (true, source) on selection, (true, nullptr) on user cancellation, (false, nullptr) on invalid input, denial, unsupported operation or failure.
  static void selectSource(
    CaptureSourceSelectionOptions options,
    void Function(bool, CaptureSource?) callback,
  ) => unsupported();

  /// Captures a new frame, optionally cropping it, without saving a file.
  ///
  /// - `source`: Target retained until completion; null or busy sources fail.
  /// - `options`: Physical-pixel crop and cursor policy.
  /// - `callback`: (true, independent image) on success, (false, nullptr) on failure. A returned image remains usable after the source and native frame are released.
  static void capture(
    CaptureSource? source,
    ScreenCaptureOptions options,
    void Function(bool, Image?) callback,
  ) => unsupported();
}
