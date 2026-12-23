// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

// ignore_for_file: unused_import, unnecessary_import

import 'dart:ffi' as ffi;

import 'package:cnativeapi/cnativeapi.dart' as c;
import 'package:ffi/ffi.dart' as pkg_ffi;

import '../shared_types.dart';
import '../callbacks.dart';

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

  /// Reads a [Color] from its native C form.
  factory Color.fromNative(c.native_color_t raw) =>
      Color(r: raw.r, g: raw.g, b: raw.b, a: raw.a);

  /// Allocates the C form; free it with [freeNative].
  ffi.Pointer<c.native_color_t> allocNative() {
    final pointer = pkg_ffi.calloc<c.native_color_t>();
    pointer.ref.r = r;
    pointer.ref.g = g;
    pointer.ref.b = b;
    pointer.ref.a = a;
    return pointer;
  }

  /// Frees a native C struct previously allocated by [allocNative].
  static void freeNative(ffi.Pointer<c.native_color_t> pointer) {
    pkg_ffi.calloc.free(pointer);
  }
}
