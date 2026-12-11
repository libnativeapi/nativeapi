// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

// ignore_for_file: unused_import, unnecessary_import

import 'foundation/color.dart';
import 'foundation/geometry.dart';
import 'unsupported.dart';

/// Copyable custom window shadow configuration, carried by a C ABI handle.
///
/// Distances are logical pixels. The blur radius is the finite support radius of a three-pass box approximation to a Gaussian. Zero draws a hard shadow. Defaults: black at 30% opacity, radius 18, offset (0, 6). Applying or retrieving a configuration copies it; subsequent edits have no effect until SetCustomShadow() is called again.
class WindowShadow {
  /// Adopts a handle returned by the C API and releases it when this
  /// object becomes unreachable.
  WindowShadow.fromHandle(this.nativeHandle);

  /// Wraps a handle owned elsewhere; releasing it stays the owner's job.
  WindowShadow.borrowed(this.nativeHandle);

  /// The underlying handle-table entry.
  final int nativeHandle;

  /// Releases the handle now instead of at collection.
  void dispose() => unsupported();

  /// Creates a new `WindowShadow`; returns null if the native side failed.
  static WindowShadow? create() => unsupported();

  /// Sets the shadow color, including its opacity.
  set color(Color value) => unsupported();

  /// Gets the shadow color.
  Color get color => unsupported();

  /// Sets the blur radius; false for non-finite values or outside \[0, 64\].
  bool setBlurRadius(double radius) => unsupported();

  /// Gets the blur radius in logical pixels.
  double get blurRadius => unsupported();

  /// Sets the offset; false for non-finite coordinates or outside \[-64, 64\].
  bool setOffset(Point offset) => unsupported();

  /// Gets the offset; positive x is right and positive y is down.
  Point get offset => unsupported();
}
