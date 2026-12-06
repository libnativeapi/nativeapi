// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

// ignore_for_file: unused_import, unnecessary_import

import 'foundation/geometry.dart';
import 'unsupported.dart';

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
class WindowShape {
  /// Adopts a handle returned by the C API and releases it when this
  /// object becomes unreachable.
  WindowShape.fromHandle(this.nativeHandle);

  /// Wraps a handle owned elsewhere; releasing it stays the owner's job.
  WindowShape.borrowed(this.nativeHandle);

  /// The underlying handle-table entry.
  final int nativeHandle;

  /// Releases the handle now instead of at collection.
  void dispose() => unsupported();

  /// Creates a new `WindowShape`; returns null if the native side failed.
  static WindowShape? create() => unsupported();

  /// Adds a vertex in logical pixels.
  ///
  /// - `point`: A finite coordinate in \[0, 16384\] on each axis.
  ///
  /// Returns: False for invalid coordinates or more than 4096 vertices.
  bool addPoint(Point point) => unsupported();

  /// Removes all vertices. An empty shape cannot be applied.
  void clear() => unsupported();

  /// Gets the number of vertices.
  int get pointCount => unsupported();

  /// Gets a vertex; an out-of-range index returns the origin.
  Point getPointAt(int index) => unsupported();
}
