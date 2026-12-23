// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

// ignore_for_file: unused_import, unnecessary_import

import 'dart:ffi' as ffi;

import 'package:cnativeapi/cnativeapi.dart' as c;
import 'package:ffi/ffi.dart' as pkg_ffi;

import 'foundation/color.dart';
import 'foundation/geometry.dart';
import 'view.dart';

import 'shared_types.dart';
import 'callbacks.dart';

/// One vector path command consumed by CanvasView::SetPath().
///
/// Operation codes (`op`):
/// - `0`: MoveTo `(x1, y1)`
/// - `1`: LineTo `(x1, y1)`
/// - `2`: CubicTo control `(x1, y1)`, control `(x2, y2)`, end `(x3, y3)`
/// - `3`: ClosePath (coordinates ignored)
///
/// All coordinates are logical points relative to the CanvasView's top-left corner (x increasing right, y increasing down).
class PathCommand {
  /// Creates a [PathCommand] value.
  const PathCommand({
    required this.op,
    required this.x1,
    required this.y1,
    required this.x2,
    required this.y2,
    required this.x3,
    required this.y3,
  });

  /// Path operation code (`0`=Move, `1`=Line, `2`=Cubic, `3`=Close).
  final int op;

  /// First x coordinate in logical points (target x for Move/Line, control 1 x for Cubic).
  final double x1;

  /// First y coordinate in logical points (target y for Move/Line, control 1 y for Cubic).
  final double y1;

  /// Second control point x coordinate for Cubic commands, in logical points.
  final double x2;

  /// Second control point y coordinate for Cubic commands, in logical points.
  final double y2;

  /// End point x coordinate for Cubic commands, in logical points.
  final double x3;

  /// End point y coordinate for Cubic commands, in logical points.
  final double y3;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PathCommand &&
          other.op == op &&
          other.x1 == x1 &&
          other.y1 == y1 &&
          other.x2 == x2 &&
          other.y2 == y2 &&
          other.x3 == x3 &&
          other.y3 == y3);

  @override
  int get hashCode => Object.hash(op, x1, y1, x2, y2, x3, y3);

  @override
  String toString() =>
      'PathCommand(op: $op, x1: $x1, y1: $y1, x2: $x2, y2: $y2, x3: $x3, y3: $y3)';

  /// Reads a [PathCommand] from its native C form.
  factory PathCommand.fromNative(c.native_path_command_t raw) => PathCommand(
    op: raw.op,
    x1: raw.x1,
    y1: raw.y1,
    x2: raw.x2,
    y2: raw.y2,
    x3: raw.x3,
    y3: raw.y3,
  );

  /// Allocates the C form; free it with [freeNative].
  ffi.Pointer<c.native_path_command_t> allocNative() {
    final pointer = pkg_ffi.calloc<c.native_path_command_t>();
    pointer.ref.op = op;
    pointer.ref.x1 = x1;
    pointer.ref.y1 = y1;
    pointer.ref.x2 = x2;
    pointer.ref.y2 = y2;
    pointer.ref.x3 = x3;
    pointer.ref.y3 = y3;
    return pointer;
  }

  /// Frees a native C struct previously allocated by [allocNative].
  static void freeNative(ffi.Pointer<c.native_path_command_t> pointer) {
    pkg_ffi.calloc.free(pointer);
  }
}

/// One colour stop along a CanvasView gradient.
class GradientStop {
  /// Creates a [GradientStop] value.
  const GradientStop({required this.color, required this.location});

  /// RGBA colour at this stop.
  final Color color;

  /// Normalized stop position clamped to the range `[0.0, 1.0]`.
  final double location;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is GradientStop &&
          other.color == color &&
          other.location == location);

  @override
  int get hashCode => Object.hash(color, location);

  @override
  String toString() => 'GradientStop(color: $color, location: $location)';

  /// Reads a [GradientStop] from its native C form.
  factory GradientStop.fromNative(c.native_gradient_stop_t raw) =>
      GradientStop(color: Color.fromNative(raw.color), location: raw.location);

  /// Allocates the C form; free it with [freeNative].
  ffi.Pointer<c.native_gradient_stop_t> allocNative() {
    final pointer = pkg_ffi.calloc<c.native_gradient_stop_t>();
    final colorPointer = color.allocNative();
    pointer.ref.color = colorPointer.ref;
    pkg_ffi.calloc.free(colorPointer);
    pointer.ref.location = location;
    return pointer;
  }

  /// Frees a native C struct previously allocated by [allocNative].
  static void freeNative(ffi.Pointer<c.native_gradient_stop_t> pointer) {
    pkg_ffi.calloc.free(pointer);
  }
}

/// A vector path and gradient drawing surface subclassing View.
///
/// CanvasView draws an optional path filled with a solid colour or a linear, radial, or angular gradient, and optionally stroked with a solid colour. When no path commands are set, fill and gradient operations cover the full bounds of the view.
///
/// All coordinates and widths are in logical points with a top-left origin (x increasing right, y increasing down). Every method must be called on the main thread.
///
/// **Note:** Platform availability:
/// - macOS: ✅ Fully supported - CoreGraphics (`CGContext`) path, stroke, and linear/radial/angular gradients.
/// - Windows: ✅ Fully supported - GDI+ vector rendering (and WinUI 3 XAML surface when `NATIVEAPI_ENABLE_WINUI3` is enabled).
/// - Linux: ✅ Fully supported - Cairo rendering on `GtkDrawingArea` (GTK 4 and GTK 3).
/// - Android: ❌ Not applicable - State is recorded; no native drawing surface is created.
/// - iOS: ❌ Not applicable - State is recorded; no native drawing surface is created.
/// - OpenHarmony: ⚠️ Recorded state on an ArkUI container node; custom drawing is not rendered natively.
class CanvasView extends View {
  /// Adopts a handle returned by the C API and releases it when this
  /// object becomes unreachable.
  CanvasView.fromHandle(super.nativeHandle) : super.fromHandle();

  /// Wraps a handle owned elsewhere; releasing it stays the owner's job.
  CanvasView.borrowed(super.nativeHandle) : super.borrowed();

  /// Creates an empty CanvasView.
  ///
  /// Returns `null` if the native side failed.
  static CanvasView? create() {
    final handle = c.native_canvas_view_create();
    if (handle == 0) return null;
    return CanvasView.fromHandle(handle);
  }

  /// Replaces the vector path geometry and requests a redraw.
  ///
  /// Passing an empty list clears the explicit path so fills cover the view's bounding rectangle.
  ///
  /// - `commands`: Sequence of PathCommand entries in local logical points.
  /// - `evenOdd`: True to use the even-odd fill rule; false for non-zero winding.
  void setPath(List<PathCommand> commands, bool evenOdd) {
    final commandsItemPointers = [
      for (final item in commands) item.allocNative(),
    ];
    final commandsBuffer = commands.isEmpty
        ? ffi.nullptr.cast<c.native_path_command_t>()
        : pkg_ffi.calloc<c.native_path_command_t>(commands.length);
    for (var i = 0; i < commands.length; i++) {
      commandsBuffer[i] = commandsItemPointers[i].ref;
    }
    c.native_canvas_view_set_path(
      nativeHandle,
      commandsBuffer,
      commands.length,
      evenOdd,
    );
    for (final itemPointer in commandsItemPointers) {
      PathCommand.freeNative(itemPointer);
    }
    if (commandsBuffer != ffi.nullptr) {
      pkg_ffi.calloc.free(commandsBuffer);
    }
  }

  /// Sets a solid fill colour, replacing any active gradient, and requests a redraw.
  ///
  /// - `color`: Solid RGBA fill colour.
  void setFillColor(Color color) {
    final colorPointer = color.allocNative();
    c.native_canvas_view_set_fill_color(nativeHandle, colorPointer.ref);
    Color.freeNative(colorPointer);
  }

  /// Clears any active solid fill or gradient and requests a redraw.
  void clearFill() {
    c.native_canvas_view_clear_fill(nativeHandle);
  }

  /// Sets the stroke colour and width and requests a redraw.
  ///
  /// Non-positive widths clear the stroke.
  ///
  /// - `color`: Stroke RGBA colour.
  /// - `width`: Stroke width in logical points.
  void setStroke(Color color, double width) {
    final colorPointer = color.allocNative();
    c.native_canvas_view_set_stroke(nativeHandle, colorPointer.ref, width);
    Color.freeNative(colorPointer);
  }

  /// Clears the active stroke and requests a redraw.
  void clearStroke() {
    c.native_canvas_view_clear_stroke(nativeHandle);
  }

  /// Sets a linear gradient fill, replacing any active fill, and requests a redraw.
  ///
  /// - `start`: Gradient start point in local logical points.
  /// - `end`: Gradient end point in local logical points.
  /// - `stops`: Ordered colour stops (locations clamped to `[0.0, 1.0]` and sorted).
  void setLinearGradient(Point start, Point end, List<GradientStop> stops) {
    final startPointer = start.allocNative();
    final endPointer = end.allocNative();
    final stopsItemPointers = [for (final item in stops) item.allocNative()];
    final stopsBuffer = stops.isEmpty
        ? ffi.nullptr.cast<c.native_gradient_stop_t>()
        : pkg_ffi.calloc<c.native_gradient_stop_t>(stops.length);
    for (var i = 0; i < stops.length; i++) {
      stopsBuffer[i] = stopsItemPointers[i].ref;
    }
    c.native_canvas_view_set_linear_gradient(
      nativeHandle,
      startPointer.ref,
      endPointer.ref,
      stopsBuffer,
      stops.length,
    );
    Point.freeNative(startPointer);
    Point.freeNative(endPointer);
    for (final itemPointer in stopsItemPointers) {
      GradientStop.freeNative(itemPointer);
    }
    if (stopsBuffer != ffi.nullptr) {
      pkg_ffi.calloc.free(stopsBuffer);
    }
  }

  /// Sets a radial gradient fill, replacing any active fill, and requests a redraw.
  ///
  /// - `center`: Gradient center point in local logical points.
  /// - `startRadius`: Inner radius in logical points (clamped to `>= 0`).
  /// - `endRadius`: Outer radius in logical points (clamped to `>= 0`).
  /// - `stops`: Ordered colour stops (locations clamped to `[0.0, 1.0]` and sorted).
  void setRadialGradient(
    Point center,
    double startRadius,
    double endRadius,
    List<GradientStop> stops,
  ) {
    final centerPointer = center.allocNative();
    final stopsItemPointers = [for (final item in stops) item.allocNative()];
    final stopsBuffer = stops.isEmpty
        ? ffi.nullptr.cast<c.native_gradient_stop_t>()
        : pkg_ffi.calloc<c.native_gradient_stop_t>(stops.length);
    for (var i = 0; i < stops.length; i++) {
      stopsBuffer[i] = stopsItemPointers[i].ref;
    }
    c.native_canvas_view_set_radial_gradient(
      nativeHandle,
      centerPointer.ref,
      startRadius,
      endRadius,
      stopsBuffer,
      stops.length,
    );
    Point.freeNative(centerPointer);
    for (final itemPointer in stopsItemPointers) {
      GradientStop.freeNative(itemPointer);
    }
    if (stopsBuffer != ffi.nullptr) {
      pkg_ffi.calloc.free(stopsBuffer);
    }
  }

  /// Sets an angular (conic) gradient fill, replacing any active fill, and requests a redraw.
  ///
  /// Angles are measured in degrees clockwise from the positive x-axis (`+x`).
  ///
  /// - `center`: Gradient center point in local logical points.
  /// - `startAngleDegrees`: Starting angle in degrees.
  /// - `endAngleDegrees`: Ending angle in degrees.
  /// - `stops`: Ordered colour stops (locations clamped to `[0.0, 1.0]` and sorted).
  void setAngularGradient(
    Point center,
    double startAngleDegrees,
    double endAngleDegrees,
    List<GradientStop> stops,
  ) {
    final centerPointer = center.allocNative();
    final stopsItemPointers = [for (final item in stops) item.allocNative()];
    final stopsBuffer = stops.isEmpty
        ? ffi.nullptr.cast<c.native_gradient_stop_t>()
        : pkg_ffi.calloc<c.native_gradient_stop_t>(stops.length);
    for (var i = 0; i < stops.length; i++) {
      stopsBuffer[i] = stopsItemPointers[i].ref;
    }
    c.native_canvas_view_set_angular_gradient(
      nativeHandle,
      centerPointer.ref,
      startAngleDegrees,
      endAngleDegrees,
      stopsBuffer,
      stops.length,
    );
    Point.freeNative(centerPointer);
    for (final itemPointer in stopsItemPointers) {
      GradientStop.freeNative(itemPointer);
    }
    if (stopsBuffer != ffi.nullptr) {
      pkg_ffi.calloc.free(stopsBuffer);
    }
  }

  /// Clears the path, fill, gradient, and stroke and requests a redraw.
  void clearDrawing() {
    c.native_canvas_view_clear_drawing(nativeHandle);
  }
}
