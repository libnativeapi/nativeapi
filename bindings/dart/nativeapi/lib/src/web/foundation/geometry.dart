// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

// ignore_for_file: unused_import, unnecessary_import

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
}
