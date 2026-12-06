// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

// ignore_for_file: unused_import, unnecessary_import

/// Represents an RGBA color.
///
/// This structure defines a color using red, green, blue, and alpha (transparency) components. Each component is represented as an unsigned byte (0-255).
///
/// **Note:** Alpha value: 0 = fully transparent, 255 = fully opaque
class Color {
  /// Creates a [Color] value.
  const Color({
    required this.r,
    required this.g,
    required this.b,
    required this.a,
  });

  /// Red component (0-255)
  final int r;

  /// Green component (0-255)
  final int g;

  /// Blue component (0-255)
  final int b;

  /// Alpha component (0-255)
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
