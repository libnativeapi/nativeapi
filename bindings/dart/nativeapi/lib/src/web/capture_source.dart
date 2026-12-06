// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

// ignore_for_file: unused_import, unnecessary_import

import 'display.dart';
import 'window.dart';
import 'unsupported.dart';

/// The kind of content bound to a capture source.
enum CaptureSourceType {
  /// No live target.
  none(0),

  /// One display.
  display(1),

  /// One application window.
  window(2),

  /// A valid system-selected source whose kind is not disclosed by the platform.
  unknown(3);

  /// Creates a [CaptureSourceType] with its native integer [value].
  const CaptureSourceType(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [CaptureSourceType] matching [value], falling back to [CaptureSourceType.none].
  static CaptureSourceType fromValue(int value) => switch (value) {
    0 => CaptureSourceType.none,
    1 => CaptureSourceType.display,
    2 => CaptureSourceType.window,
    3 => CaptureSourceType.unknown,
    _ => CaptureSourceType.none,
  };
}

/// A capture target and its optional system authorization session.
///
/// Sources are shared identity objects, not persistent permission tokens. A source accepts only one in-flight screenshot or recording. Destroying the last reference releases its authorization resources. A disappearing target is never replaced. Factories only describe targets; permission may be requested during capture. Obtain other applications' windows through ScreenCapturer::SelectSource().
///
/// ```cpp
/// auto source = CaptureSource::FromDisplay(DisplayManager::GetInstance().GetPrimary());
/// ```
///
/// **Note:** Platform availability:
/// - macOS: ⚠️ ScreenCaptureKit on macOS 14+; system permission required
/// - Windows: ⚠️ Windows Graphics Capture on Windows 10 2004+; desktop session required
/// - Linux: ❌ Not implemented - Factories return nullptr
/// - Android: ❌ Not implemented - Factories return nullptr
/// - iOS: ❌ Not implemented - Factories return nullptr
/// - OpenHarmony: ❌ Not implemented - Factories return nullptr
class CaptureSource {
  /// Adopts a handle returned by the C API and releases it when this
  /// object becomes unreachable.
  CaptureSource.fromHandle(this.nativeHandle);

  /// Wraps a handle owned elsewhere; releasing it stays the owner's job.
  CaptureSource.borrowed(this.nativeHandle);

  /// The underlying handle-table entry.
  final int nativeHandle;

  /// Releases the handle now instead of at collection.
  void dispose() => unsupported();

  /// Describes a display without prompting or starting capture.
  ///
  /// - `display`: Target display.
  ///
  /// Returns: nullptr for null, unavailable or unsupported targets.
  static CaptureSource? fromDisplay(Display? display) => unsupported();

  /// Describes a window without prompting or starting capture.
  ///
  /// - `window`: Target window.
  ///
  /// Returns: nullptr for null, unavailable or unsupported targets.
  static CaptureSource? fromWindow(Window? window) => unsupported();

  /// Gets the target kind, or None when known to be unavailable.
  CaptureSourceType get type => unsupported();

  /// Gets the current display name, or an empty string when unavailable.
  String? get name => unsupported();
}
