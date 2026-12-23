// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

// ignore_for_file: unused_import, unnecessary_import

import 'dart:ffi' as ffi;

import 'package:cnativeapi/cnativeapi.dart' as c;
import 'package:ffi/ffi.dart' as pkg_ffi;

import '../shared_types.dart';
import '../callbacks.dart';

/// Point is a 2D point in the coordinate system.
class Point {
  /// Creates a [Point] value.
  const Point({required this.x, required this.y});

  /// Horizontal coordinate, in logical pixels.
  final double x;

  /// Vertical coordinate, in logical pixels.
  final double y;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Point && other.x == x && other.y == y);

  @override
  int get hashCode => Object.hash(x, y);

  @override
  String toString() => 'Point(x: $x, y: $y)';

  /// Reads a [Point] from its native C form.
  factory Point.fromNative(c.native_point_t raw) => Point(x: raw.x, y: raw.y);

  /// Allocates the C form; free it with [freeNative].
  ffi.Pointer<c.native_point_t> allocNative() {
    final pointer = pkg_ffi.calloc<c.native_point_t>();
    pointer.ref.x = x;
    pointer.ref.y = y;
    return pointer;
  }

  /// Frees a native C struct previously allocated by [allocNative].
  static void freeNative(ffi.Pointer<c.native_point_t> pointer) {
    pkg_ffi.calloc.free(pointer);
  }
}

/// Size is a 2D size in the coordinate system.
class Size {
  /// Creates a [Size] value.
  const Size({required this.width, required this.height});

  /// Horizontal extent, in logical pixels.
  final double width;

  /// Vertical extent, in logical pixels.
  final double height;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Size && other.width == width && other.height == height);

  @override
  int get hashCode => Object.hash(width, height);

  @override
  String toString() => 'Size(width: $width, height: $height)';

  /// Reads a [Size] from its native C form.
  factory Size.fromNative(c.native_size_t raw) =>
      Size(width: raw.width, height: raw.height);

  /// Allocates the C form; free it with [freeNative].
  ffi.Pointer<c.native_size_t> allocNative() {
    final pointer = pkg_ffi.calloc<c.native_size_t>();
    pointer.ref.width = width;
    pointer.ref.height = height;
    return pointer;
  }

  /// Frees a native C struct previously allocated by [allocNative].
  static void freeNative(ffi.Pointer<c.native_size_t> pointer) {
    pkg_ffi.calloc.free(pointer);
  }
}

/// Rectangle is a 2D rectangle in the coordinate system.
class Rectangle {
  /// Creates a [Rectangle] value.
  const Rectangle({
    required this.x,
    required this.y,
    required this.width,
    required this.height,
  });

  /// Horizontal coordinate of the top-left corner, in logical pixels.
  final double x;

  /// Vertical coordinate of the top-left corner, in logical pixels.
  final double y;

  /// Width of the rectangle, in logical pixels.
  final double width;

  /// Height of the rectangle, in logical pixels.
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

  /// Reads a [Rectangle] from its native C form.
  factory Rectangle.fromNative(c.native_rectangle_t raw) =>
      Rectangle(x: raw.x, y: raw.y, width: raw.width, height: raw.height);

  /// Allocates the C form; free it with [freeNative].
  ffi.Pointer<c.native_rectangle_t> allocNative() {
    final pointer = pkg_ffi.calloc<c.native_rectangle_t>();
    pointer.ref.x = x;
    pointer.ref.y = y;
    pointer.ref.width = width;
    pointer.ref.height = height;
    return pointer;
  }

  /// Frees a native C struct previously allocated by [allocNative].
  static void freeNative(ffi.Pointer<c.native_rectangle_t> pointer) {
    pkg_ffi.calloc.free(pointer);
  }
}

/// EdgeInsets are distances from the four edges of a rectangle, in logical points: the space a View keeps between its edges and its content.
class EdgeInsets {
  /// Creates a [EdgeInsets] value.
  const EdgeInsets({
    required this.top,
    required this.right,
    required this.bottom,
    required this.left,
  });

  /// Distance from the top edge, in logical points.
  final double top;

  /// Distance from the right edge, in logical points.
  final double right;

  /// Distance from the bottom edge, in logical points.
  final double bottom;

  /// Distance from the left edge, in logical points.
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

  /// Reads a [EdgeInsets] from its native C form.
  factory EdgeInsets.fromNative(c.native_edge_insets_t raw) => EdgeInsets(
    top: raw.top,
    right: raw.right,
    bottom: raw.bottom,
    left: raw.left,
  );

  /// Allocates the C form; free it with [freeNative].
  ffi.Pointer<c.native_edge_insets_t> allocNative() {
    final pointer = pkg_ffi.calloc<c.native_edge_insets_t>();
    pointer.ref.top = top;
    pointer.ref.right = right;
    pointer.ref.bottom = bottom;
    pointer.ref.left = left;
    return pointer;
  }

  /// Frees a native C struct previously allocated by [allocNative].
  static void freeNative(ffi.Pointer<c.native_edge_insets_t> pointer) {
    pkg_ffi.calloc.free(pointer);
  }
}
