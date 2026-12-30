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

/// Raw C enum conversion for [StrokeLineCap].
extension StrokeLineCapNativeRaw on StrokeLineCap {
  /// The corresponding raw C enum value.
  c.native_stroke_line_cap_t get raw =>
      c.native_stroke_line_cap_t.fromValue(value);
}

/// Raw C enum conversion for [StrokeLineJoin].
extension StrokeLineJoinNativeRaw on StrokeLineJoin {
  /// The corresponding raw C enum value.
  c.native_stroke_line_join_t get raw =>
      c.native_stroke_line_join_t.fromValue(value);
}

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

/// One alternating dash or gap length in a CanvasView stroke dash pattern.
///
/// Even-indexed entries define painted dash lengths and odd-indexed entries define unpainted gap lengths, both in logical points. Odd-length valid sequences are duplicated once internally so the repeating cycle alternates cleanly.
class StrokeDash {
  /// Creates a [StrokeDash] value.
  const StrokeDash({required this.length});

  /// Length of this dash or gap segment in logical points (`>= 0`).
  final double length;

  @override
  bool operator ==(Object other) =>
      identical(this, other) || (other is StrokeDash && other.length == length);

  @override
  int get hashCode => length.hashCode;

  @override
  String toString() => 'StrokeDash(length: $length)';

  /// Reads a [StrokeDash] from its native C form.
  factory StrokeDash.fromNative(c.native_stroke_dash_t raw) =>
      StrokeDash(length: raw.length);

  /// Allocates the C form; free it with [freeNative].
  ffi.Pointer<c.native_stroke_dash_t> allocNative() {
    final pointer = pkg_ffi.calloc<c.native_stroke_dash_t>();
    pointer.ref.length = length;
    return pointer;
  }

  /// Frees a native C struct previously allocated by [allocNative].
  static void freeNative(ffi.Pointer<c.native_stroke_dash_t> pointer) {
    pkg_ffi.calloc.free(pointer);
  }
}

/// Stroke geometry and styling parameters consumed by CanvasView::SetStrokeStyle().
///
/// Units:
/// - `width`, `dash_phase`, and every `StrokeDash::length` are in logical points (pt on macOS, DIPs at 96 DPI on Windows, logical pixels on Linux), matching CanvasView::SetPath() coordinates.
/// - `miter_limit` is the dimensionless ratio `miter_length / width` (equivalently `1 / sin(theta / 2)` for interior join angle `theta`).
///
/// Normalization and edge-case semantics:
/// - `width`: non-finite (`NaN`, `±Inf`) or `<= 0.0` clears the active stroke (same as `CanvasView::ClearStroke()`).
/// - `line_cap` / `line_join`: unrecognized values fall back to `StrokeLineCap::Butt` / `StrokeLineJoin::Miter`.
/// - `miter_limit`: non-finite values fall back to `10.0`; finite values `< 1.0` are clamped to `1.0`. When a miter join exceeds `miter_limit`, CoreGraphics, Cairo, and Win32 GDI+ (`LineJoinMiterClipped`) fall back to a bevel join; WinUI 3 XAML `Shapes::Path` applies `PenLineJoin::Miter` with `StrokeMiterLimit` (Direct2D miter clamping).
/// - `dashes` (passed to `SetStrokeStyle()`): an empty sequence produces a solid stroke. Any sequence containing a negative or non-finite length, or whose total repeating cycle length is non-finite or `< 0.05` logical points (including all-zero sequences), falls back to a solid stroke to prevent backend errors or infinite drawing. Zero-length dashes paired with a positive gap (for example `{0.0, 8.0}` with `StrokeLineCap::Round`) are preserved. Odd-length valid sequences are duplicated once to form an even repeating cycle.
/// - `dash_phase`: non-finite values are treated as `0.0`. When a dash pattern is active, `dash_phase` is normalized modulo the full repeating cycle length into `[0.0, cycle_length)`. For solid strokes, `dash_phase` is normalized to `0.0`.
class CanvasStrokeStyle {
  /// Creates a [CanvasStrokeStyle] value.
  const CanvasStrokeStyle({
    required this.width,
    required this.lineCap,
    required this.lineJoin,
    required this.miterLimit,
    required this.dashPhase,
  });

  /// Stroke width in logical points; values `<= 0.0` or non-finite clear the stroke.
  final double width;

  /// Cap style for open path endpoints and dash segments.
  final StrokeLineCap lineCap;

  /// Join style for corners between connected path segments.
  final StrokeLineJoin lineJoin;

  /// Maximum miter-to-width ratio before beveling/clamping (`>= 1.0`, default `10.0`).
  final double miterLimit;

  /// Starting offset into the dash pattern in logical points (default `0.0`).
  final double dashPhase;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CanvasStrokeStyle &&
          other.width == width &&
          other.lineCap == lineCap &&
          other.lineJoin == lineJoin &&
          other.miterLimit == miterLimit &&
          other.dashPhase == dashPhase);

  @override
  int get hashCode =>
      Object.hash(width, lineCap, lineJoin, miterLimit, dashPhase);

  @override
  String toString() =>
      'CanvasStrokeStyle(width: $width, lineCap: $lineCap, lineJoin: $lineJoin, miterLimit: $miterLimit, dashPhase: $dashPhase)';

  /// Reads a [CanvasStrokeStyle] from its native C form.
  factory CanvasStrokeStyle.fromNative(c.native_canvas_stroke_style_t raw) =>
      CanvasStrokeStyle(
        width: raw.width,
        lineCap: StrokeLineCap.fromValue(raw.line_capAsInt),
        lineJoin: StrokeLineJoin.fromValue(raw.line_joinAsInt),
        miterLimit: raw.miter_limit,
        dashPhase: raw.dash_phase,
      );

  /// Allocates the C form; free it with [freeNative].
  ffi.Pointer<c.native_canvas_stroke_style_t> allocNative() {
    final pointer = pkg_ffi.calloc<c.native_canvas_stroke_style_t>();
    pointer.ref.width = width;
    pointer.ref.line_capAsInt = lineCap.value;
    pointer.ref.line_joinAsInt = lineJoin.value;
    pointer.ref.miter_limit = miterLimit;
    pointer.ref.dash_phase = dashPhase;
    return pointer;
  }

  /// Frees a native C struct previously allocated by [allocNative].
  static void freeNative(ffi.Pointer<c.native_canvas_stroke_style_t> pointer) {
    pkg_ffi.calloc.free(pointer);
  }
}

/// A vector path and gradient drawing surface subclassing View.
///
/// CanvasView draws an optional path filled with a solid colour or a linear, radial, or angular gradient, and optionally stroked with a solid colour. When no path commands are set, fill and gradient operations cover the full bounds of the view.
///
/// All coordinates and widths are in logical points with a top-left origin (x increasing right, y increasing down). Every method must be called on the main thread.
///
/// Inherited View appearance and boundary properties apply as follows:
/// - SetBackgroundColor(), SetBorder(), and SetCornerRadius() round the canvas background and inset border using the clamped corner radius `min(radius, min(width, height) / 2)`.
/// - SetClipToBounds(true) clips drawn vector fills, gradients, and strokes to the effective rounded or rectangular bounds while keeping the border outer edge visible. On macOS, classic Win32, and Linux, the canvas backing surface itself is inherently bounded by the CanvasView's own frame rect; when hosted inside a parent View, parent SetClipToBounds() controls whether an overflowing CanvasView is clipped to the parent's bounds.
/// - SetOpacity() composites the entire CanvasView once without double-applying alpha to fills, gradients, or strokes.
/// - SetTransform() scales then rotates the CanvasView around its centre after local clipping on backends that support view transforms.
///
/// **Note:** Platform availability:
/// - macOS: ✅ Fully supported - CoreGraphics (`CGContext`) path, stroke, and linear/radial/angular gradients; CoreAnimation cornerRadius/masksToBounds/ transform/alphaValue.
/// - Windows: ✅ WinUI 3: XAML Path / WriteableBitmap with Grid background, cornerRadius, top border overlay, Composition rounded clip, RenderTransform, and Opacity. Classic Win32: GDI+ vector rendering with rounded background, border, rounded path clipping, and single-pass group opacity (no 2D transform on Win32 child HWNDs).
/// - Linux: ✅ Fully supported - Cairo rendering on `GtkDrawingArea` (GTK 4 and GTK 3) with rounded background/border/clip and single-pass widget opacity; GTK 4 also applies CSS transform.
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

  /// Checks if this platform supports explicitly controlling CanvasView path fill and stroke anti-aliasing.
  ///
  /// Returns: true on platforms with a native CanvasView rendering backend that supports toggling anti-aliasing on and off (macOS, Windows Win32 and WinUI 3, Linux); false on platforms without native CanvasView drawing (Android, iOS, OpenHarmony).
  ///
  /// **See also:** SetAntialiased() for per-platform rendering details.
  static bool isAntialiasingControlSupported() {
    return c.native_canvas_view_is_antialiasing_control_supported();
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

  /// Sets a solid stroke with default style parameters and requests a redraw.
  ///
  /// Equivalent to calling SetStrokeStyle() with `StrokeLineCap::Butt`, `StrokeLineJoin::Miter`, `miter_limit = 10.0`, no dash pattern, and `dash_phase = 0.0`, resetting any previously configured stroke style or dashes. Non-positive or non-finite widths clear the stroke.
  ///
  /// - `color`: Stroke RGBA colour.
  /// - `width`: Stroke width in logical points.
  void setStroke(Color color, double width) {
    final colorPointer = color.allocNative();
    c.native_canvas_view_set_stroke(nativeHandle, colorPointer.ref, width);
    Color.freeNative(colorPointer);
  }

  /// Sets the stroke colour, cap/join/miter style, and optional dash pattern, and requests a redraw.
  ///
  /// All lengths (`style.width`, `style.dash_phase`, and `StrokeDash::length`) are in logical points. Non-positive or non-finite `style.width` clears the active stroke (equivalent to ClearStroke()). See CanvasStrokeStyle for full normalization rules for empty, zero, negative, non-finite, and micro-cycle dash sequences as well as miter limit handling.
  ///
  /// - `color`: Stroke RGBA colour.
  /// - `style`: Stroke width, line cap, line join, miter limit, and dash phase.
  /// - `dashes`: Alternating dash and gap lengths in logical points; empty for a solid stroke.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported - CoreGraphics (`CGContext`) native line cap, join, miter limit, and dash pattern.
  /// - Windows: ✅ Fully supported - Classic Win32 uses GDI+ `Pen` (`LineJoinMiterClipped` for bevel fallback; note GDI+ has no `DashCapSquare`, so interior dash ends use flat caps when `StrokeLineCap::Square` is combined with dashes while open path endpoints stay square, and zero-length dash entries use a 1e-4 width epsilon). WinUI 3 uses XAML `Shapes::Path` (`StrokeStartLineCap`, `StrokeEndLineCap`, `StrokeDashCap`, `StrokeLineJoin`, `StrokeMiterLimit`, `StrokeDashArray`, and `StrokeDashOffset` converted to thickness multiples; `PenLineJoin::Miter` uses Direct2D miter limit clamping).
  /// - Linux: ✅ Fully supported - Cairo (`cairo_t`) native line cap, join, miter limit, and dash pattern (GTK 4 and GTK 3).
  /// - Android: ❌ Not applicable - Normalized stroke state is recorded; no native drawing surface is created.
  /// - iOS: ❌ Not applicable - Normalized stroke state is recorded; no native drawing surface is created.
  /// - OpenHarmony: ⚠️ Normalized stroke state is recorded on an ArkUI container node; custom drawing is not rendered natively.
  void setStrokeStyle(
    Color color,
    CanvasStrokeStyle style,
    List<StrokeDash> dashes,
  ) {
    final colorPointer = color.allocNative();
    final stylePointer = style.allocNative();
    final dashesItemPointers = [for (final item in dashes) item.allocNative()];
    final dashesBuffer = dashes.isEmpty
        ? ffi.nullptr.cast<c.native_stroke_dash_t>()
        : pkg_ffi.calloc<c.native_stroke_dash_t>(dashes.length);
    for (var i = 0; i < dashes.length; i++) {
      dashesBuffer[i] = dashesItemPointers[i].ref;
    }
    c.native_canvas_view_set_stroke_style(
      nativeHandle,
      colorPointer.ref,
      stylePointer.ref,
      dashesBuffer,
      dashes.length,
    );
    Color.freeNative(colorPointer);
    CanvasStrokeStyle.freeNative(stylePointer);
    for (final itemPointer in dashesItemPointers) {
      StrokeDash.freeNative(itemPointer);
    }
    if (dashesBuffer != ffi.nullptr) {
      pkg_ffi.calloc.free(dashesBuffer);
    }
  }

  /// Gets the normalized stroke geometry and style parameters.
  ///
  /// Returns default style values with `width == 0.0` when no stroke is active.
  ///
  /// Returns: Normalized CanvasStrokeStyle.
  ///
  /// **See also:** SetStrokeStyle() for platform availability and normalization rules.
  CanvasStrokeStyle get strokeStyle {
    final raw = c.native_canvas_view_get_stroke_style(nativeHandle);
    return CanvasStrokeStyle.fromNative(raw);
  }

  /// Gets the active stroke RGBA colour (transparent black when no stroke is active).
  ///
  /// Returns: Current stroke colour.
  Color get strokeColor {
    final raw = c.native_canvas_view_get_stroke_color(nativeHandle);
    return Color.fromNative(raw);
  }

  /// Checks if an active stroke is currently configured.
  ///
  /// Returns: True when a positive-width stroke is active; false after ClearStroke() or ClearDrawing().
  bool get hasStroke {
    return c.native_canvas_view_has_stroke(nativeHandle);
  }

  /// Gets the number of entries in the normalized repeating dash pattern.
  ///
  /// Returns `0` for solid strokes (including empty or invalid dash sequences) and when no stroke is active. Valid odd-length sequences are doubled to an even count.
  ///
  /// Returns: Number of normalized dash and gap entries.
  int get strokeDashCount {
    return c.native_canvas_view_get_stroke_dash_count(nativeHandle);
  }

  /// Gets one length from the normalized repeating dash pattern in logical points.
  ///
  /// - `index`: Zero-based index into the normalized dash sequence.
  ///
  /// Returns: Length in logical points, or `0.0` when `index` is out of range.
  double getStrokeDashAt(int index) {
    return c.native_canvas_view_get_stroke_dash_at(nativeHandle, index);
  }

  /// Clears the active stroke, resets stroke style and dashes to defaults, and requests a redraw.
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

  /// Sets whether path fill, gradient clip, and stroke edges are anti-aliased, and requests a redraw.
  ///
  /// Anti-aliasing is enabled by default (`true`) so existing callers retain smooth edge rendering. Toggling this option never alters, rounds, or snaps the path coordinates passed to SetPath(); it controls only whether the rendering backend applies edge anti-aliasing during rasterization.
  ///
  /// The setting applies to all vector drawing operations on this CanvasView: solid fills (SetFillColor()), linear/radial/angular gradient fills clipped to the path, and strokes (SetStroke()), for both straight segments and cubic Bézier curves as well as the default full-bounds fill when no path is set. It persists across path/fill/stroke updates, redraws, and ClearDrawing() until changed again.
  ///
  /// When the active backend or platform cannot control or disable anti-aliasing (or the native canvas surface is unavailable), this method returns `false` and leaves IsAntialiased() unchanged (`true`).
  ///
  /// - `isAntialiased`: true to enable edge anti-aliasing (default); false to rasterize path fill and stroke edges without anti-aliasing (binary edge coverage, no extra edge blending).
  ///
  /// Returns: true if the setting was applied (including when the requested value matches the current state on a supported backend); false if anti-aliasing control is unsupported on this platform/backend or the native canvas is unavailable.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported - CoreGraphics `CGContextSetShouldAntialias` applied to path fills, gradient clips, and strokes.
  /// - Windows: ✅ Fully supported - Classic Win32 uses GDI+ `SmoothingModeAntiAlias` / `SmoothingModeNone` (with `PixelOffsetModeHighQuality`); WinUI 3 uses XAML `Shapes::Path` when enabled and a `RasterizationScale`-matched aliased `WriteableBitmap` rasterization path when disabled.
  /// - Linux: ✅ Fully supported - Cairo `CAIRO_ANTIALIAS_DEFAULT` / `CAIRO_ANTIALIAS_NONE` on `GtkDrawingArea` (GTK 4 and GTK 3).
  /// - Android: ❌ Not applicable - Always returns false; IsAntialiased() remains true.
  /// - iOS: ❌ Not applicable - Always returns false; IsAntialiased() remains true.
  /// - OpenHarmony: ❌ Not applicable - Always returns false; IsAntialiased() remains true.
  bool setAntialiased(bool isAntialiased) {
    return c.native_canvas_view_set_antialiased(nativeHandle, isAntialiased);
  }

  /// Checks if edge anti-aliasing is enabled for path fills and strokes.
  ///
  /// Returns: true when anti-aliasing is enabled (the default, and always true when disabling anti-aliasing is unsupported); false after a successful SetAntialiased(false).
  ///
  /// **See also:** SetAntialiased() for scope and platform availability.
  bool get isAntialiased {
    return c.native_canvas_view_is_antialiased(nativeHandle);
  }

  /// Clears the path, fill, gradient, and stroke and requests a redraw.
  ///
  /// The anti-aliasing preference configured via SetAntialiased() is preserved.
  void clearDrawing() {
    c.native_canvas_view_clear_drawing(nativeHandle);
  }
}
