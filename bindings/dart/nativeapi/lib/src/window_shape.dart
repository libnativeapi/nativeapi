// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

// ignore_for_file: unused_import, unnecessary_import

import 'dart:ffi' as ffi;

import 'package:cnativeapi/cnativeapi.dart' as c;
import 'package:ffi/ffi.dart' as pkg_ffi;

import 'foundation/geometry.dart';

/// A reusable polygon describing a window's visible region.
///
/// Points use logical pixels from the content's top-left corner. The last point is joined to the first automatically; intersections use the even-odd rule. Approximate curves with short line segments. This is a copyable value object, carried by a handle across the C ABI, like PositioningStrategy.
///
/// ```cpp
/// auto shape = std::make_shared<WindowShape>();
/// shape->AddPoint({0, 0});
/// shape->AddPoint({200, 0});
/// shape->AddPoint({100, 200});
/// window->SetShape(shape);
/// ```
class WindowShape implements ffi.Finalizable {
  /// Adopts a handle returned by the C API and releases it when this
  /// object becomes unreachable.
  WindowShape.fromHandle(this.nativeHandle) {
    _finalizer.attach(
      this,
      ffi.Pointer<ffi.Void>.fromAddress(nativeHandle),
      detach: this,
    );
  }

  /// Wraps a handle owned elsewhere; releasing it stays the owner's job.
  WindowShape.borrowed(this.nativeHandle);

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
    c.native_window_shape_free(nativeHandle);
  }

  /// Creates a new `WindowShape`; returns null if the native side failed.
  static WindowShape? create() {
    final handle = c.native_window_shape_create();
    if (handle == 0) return null;
    return WindowShape.fromHandle(handle);
  }

  /// Adds a vertex in logical pixels.
  ///
  /// - `point`: A finite coordinate in \[0, 16384\] on each axis.
  ///
  /// Returns: False for invalid coordinates or more than 4096 vertices.
  bool addPoint(Point point) {
    final pointPointer = point.allocNative();
    final result = c.native_window_shape_add_point(
      nativeHandle,
      pointPointer.ref,
    );
    Point.freeNative(pointPointer);
    return result;
  }

  /// Removes all vertices. An empty shape cannot be applied.
  void clear() {
    c.native_window_shape_clear(nativeHandle);
  }

  /// Gets the number of vertices.
  int get pointCount {
    return c.native_window_shape_get_point_count(nativeHandle);
  }

  /// Gets a vertex; an out-of-range index returns the origin.
  Point getPointAt(int index) {
    final raw = c.native_window_shape_get_point_at(nativeHandle, index);
    return Point.fromNative(raw);
  }
}
