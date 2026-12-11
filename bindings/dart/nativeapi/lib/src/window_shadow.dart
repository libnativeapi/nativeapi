// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

// ignore_for_file: unused_import, unnecessary_import

import 'dart:ffi' as ffi;

import 'package:cnativeapi/cnativeapi.dart' as c;
import 'package:ffi/ffi.dart' as pkg_ffi;

import 'foundation/color.dart';
import 'foundation/geometry.dart';

/// Copyable custom window shadow configuration, carried by a C ABI handle.
///
/// Distances are logical pixels. The blur radius is the finite support radius of a three-pass box approximation to a Gaussian. Zero draws a hard shadow. Defaults: black at 30% opacity, radius 18, offset (0, 6). Applying or retrieving a configuration copies it; subsequent edits have no effect until SetCustomShadow() is called again.
class WindowShadow implements ffi.Finalizable {
  /// Adopts a handle returned by the C API and releases it when this
  /// object becomes unreachable.
  WindowShadow.fromHandle(this.nativeHandle) {
    _finalizer.attach(
      this,
      ffi.Pointer<ffi.Void>.fromAddress(nativeHandle),
      detach: this,
    );
  }

  /// Wraps a handle owned elsewhere; releasing it stays the owner's job.
  WindowShadow.borrowed(this.nativeHandle);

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
    c.native_window_shadow_free(nativeHandle);
  }

  /// Creates a new `WindowShadow`; returns null if the native side failed.
  static WindowShadow? create() {
    final handle = c.native_window_shadow_create();
    if (handle == 0) return null;
    return WindowShadow.fromHandle(handle);
  }

  /// Sets the shadow color, including its opacity.
  set color(Color value) {
    final valuePointer = value.allocNative();
    c.native_window_shadow_set_color(nativeHandle, valuePointer.ref);
    Color.freeNative(valuePointer);
  }

  /// Gets the shadow color.
  Color get color {
    final raw = c.native_window_shadow_get_color(nativeHandle);
    return Color.fromNative(raw);
  }

  /// Sets the blur radius; false for non-finite values or outside \[0, 64\].
  bool setBlurRadius(double radius) {
    return c.native_window_shadow_set_blur_radius(nativeHandle, radius);
  }

  /// Gets the blur radius in logical pixels.
  double get blurRadius {
    return c.native_window_shadow_get_blur_radius(nativeHandle);
  }

  /// Sets the offset; false for non-finite coordinates or outside \[-64, 64\].
  bool setOffset(Point offset) {
    final offsetPointer = offset.allocNative();
    final result = c.native_window_shadow_set_offset(
      nativeHandle,
      offsetPointer.ref,
    );
    Point.freeNative(offsetPointer);
    return result;
  }

  /// Gets the offset; positive x is right and positive y is down.
  Point get offset {
    final raw = c.native_window_shadow_get_offset(nativeHandle);
    return Point.fromNative(raw);
  }
}
