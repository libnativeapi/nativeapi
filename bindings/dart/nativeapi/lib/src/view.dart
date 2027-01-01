// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

// ignore_for_file: unused_import, unnecessary_import

import 'dart:async' hide Timer;
import 'dart:ffi' as ffi;

import 'package:cnativeapi/cnativeapi.dart' as c;
import 'package:ffi/ffi.dart' as pkg_ffi;

import 'foundation/color.dart';
import 'foundation/event_request.dart';
import 'foundation/geometry.dart';
import 'image.dart';
import 'window.dart';

import 'shared_types.dart';
import 'callbacks.dart';
import 'support.dart';

/// Raw C enum conversion for [ViewLayout].
extension ViewLayoutNativeRaw on ViewLayout {
  /// The corresponding raw C enum value.
  c.native_view_layout_t get raw => c.native_view_layout_t.fromValue(value);
}

/// Raw C enum conversion for [ViewAlignment].
extension ViewAlignmentNativeRaw on ViewAlignment {
  /// The corresponding raw C enum value.
  c.native_view_alignment_t get raw =>
      c.native_view_alignment_t.fromValue(value);
}

/// Raw C enum conversion for [TextAlignment].
extension TextAlignmentNativeRaw on TextAlignment {
  /// The corresponding raw C enum value.
  c.native_text_alignment_t get raw =>
      c.native_text_alignment_t.fromValue(value);
}

/// Raw C enum conversion for [TextVerticalAlignment].
extension TextVerticalAlignmentNativeRaw on TextVerticalAlignment {
  /// The corresponding raw C enum value.
  c.native_text_vertical_alignment_t get raw =>
      c.native_text_vertical_alignment_t.fromValue(value);
}

/// Raw C enum conversion for [TextTruncationMode].
extension TextTruncationModeNativeRaw on TextTruncationMode {
  /// The corresponding raw C enum value.
  c.native_text_truncation_mode_t get raw =>
      c.native_text_truncation_mode_t.fromValue(value);
}

/// Raw C enum conversion for [ViewCursor].
extension ViewCursorNativeRaw on ViewCursor {
  /// The corresponding raw C enum value.
  c.native_view_cursor_t get raw => c.native_view_cursor_t.fromValue(value);
}

/// Raw C enum conversion for [ViewBackend].
extension ViewBackendNativeRaw on ViewBackend {
  /// The corresponding raw C enum value.
  c.native_view_backend_t get raw => c.native_view_backend_t.fromValue(value);
}

/// Raw C enum conversion for [TextInkMetricsSource].
extension TextInkMetricsSourceNativeRaw on TextInkMetricsSource {
  /// The corresponding raw C enum value.
  c.native_text_ink_metrics_source_t get raw =>
      c.native_text_ink_metrics_source_t.fromValue(value);
}

/// Raw C enum conversion for [ViewFeature].
extension ViewFeatureNativeRaw on ViewFeature {
  /// The corresponding raw C enum value.
  c.native_view_feature_t get raw => c.native_view_feature_t.fromValue(value);
}

/// Raw C enum conversion for [ViewFeatureSupport].
extension ViewFeatureSupportNativeRaw on ViewFeatureSupport {
  /// The corresponding raw C enum value.
  c.native_view_feature_support_t get raw =>
      c.native_view_feature_support_t.fromValue(value);
}

/// Raw C enum conversion for [ControlKind].
extension ControlKindNativeRaw on ControlKind {
  /// The corresponding raw C enum value.
  c.native_control_kind_t get raw => c.native_control_kind_t.fromValue(value);
}

/// Raw C enum conversion for [ViewPointerEventKind].
extension ViewPointerEventKindNativeRaw on ViewPointerEventKind {
  /// The corresponding raw C enum value.
  c.native_view_pointer_event_kind_t get raw =>
      c.native_view_pointer_event_kind_t.fromValue(value);
}

/// Raw C enum conversion for [ViewStateValue].
extension ViewStateValueNativeRaw on ViewStateValue {
  /// The corresponding raw C enum value.
  c.native_view_state_value_t get raw =>
      c.native_view_state_value_t.fromValue(value);
}

/// Raw C enum conversion for [TextViewSubmitMode].
extension TextViewSubmitModeNativeRaw on TextViewSubmitMode {
  /// The corresponding raw C enum value.
  c.native_text_view_submit_mode_t get raw =>
      c.native_text_view_submit_mode_t.fromValue(value);
}

/// Raw C enum conversion for [ViewFrameStage].
extension ViewFrameStageNativeRaw on ViewFrameStage {
  /// The corresponding raw C enum value.
  c.native_view_frame_stage_t get raw =>
      c.native_view_frame_stage_t.fromValue(value);
}

/// Raw C enum conversion for [ViewFrameNotificationStatus].
extension ViewFrameNotificationStatusNativeRaw on ViewFrameNotificationStatus {
  /// The corresponding raw C enum value.
  c.native_view_frame_notification_status_t get raw =>
      c.native_view_frame_notification_status_t.fromValue(value);
}

/// A UTF-16 code-unit selection or caret range inside a TextField.
///
/// `start` is the zero-based offset from the beginning of the text and `length` is the number of selected code units (0 for a collapsed caret).
class TextRange {
  /// Creates a [TextRange] value.
  const TextRange({required this.start, required this.length});

  /// Zero-based start offset in UTF-16 code units.
  final int start;

  /// Number of selected UTF-16 code units; 0 represents a caret.
  final int length;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TextRange && other.start == start && other.length == length);

  @override
  int get hashCode => Object.hash(start, length);

  @override
  String toString() => 'TextRange(start: $start, length: $length)';

  /// Reads a [TextRange] from its native C form.
  factory TextRange.fromNative(c.native_text_range_t raw) =>
      TextRange(start: raw.start, length: raw.length);

  /// Allocates the C form; free it with [freeNative].
  ffi.Pointer<c.native_text_range_t> allocNative() {
    final pointer = pkg_ffi.calloc<c.native_text_range_t>();
    pointer.ref.start = start;
    pointer.ref.length = length;
    return pointer;
  }

  /// Frees a native C struct previously allocated by [allocNative].
  static void freeNative(ffi.Pointer<c.native_text_range_t> pointer) {
    pkg_ffi.calloc.free(pointer);
  }
}

/// Options for measuring formatted text with View::MeasureText().
///
/// All dimensions are in logical points. Non-positive values for `font_size`, `font_weight`, `max_width`, or `line_limit` select platform defaults or unconstrained layout.
class TextMeasureOptions {
  /// Creates a [TextMeasureOptions] value.
  const TextMeasureOptions({
    required this.fontFamily,
    required this.fontSize,
    required this.fontWeight,
    required this.italic,
    required this.maxWidth,
    required this.lineLimit,
    required this.lineSpacing,
    required this.tracking,
    required this.truncationMode,
  });

  /// Font family name; empty string selects the platform default system font.
  final String? fontFamily;

  /// Font size in logical points; values &lt;= 0 use the platform default size.
  final double fontSize;

  /// Numeric font weight (100-900); values &lt;= 0 use normal weight (400).
  final int fontWeight;

  /// Whether italic or oblique slant is applied.
  final bool italic;

  /// Maximum line width in logical points; values &lt;= 0 disable wrapping.
  final double maxWidth;

  /// Maximum number of lines; values &lt;= 0 allow unlimited lines.
  final int lineLimit;

  /// Additional vertical spacing between lines in logical points.
  final double lineSpacing;

  /// Additional horizontal character spacing (tracking) in logical points.
  final double tracking;

  /// Where an ellipsis is inserted when text overflows `line_limit` and `max_width` (`TextTruncationMode::Tail` by default). Ignored when `line_limit <= 0`.
  final TextTruncationMode truncationMode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TextMeasureOptions &&
          other.fontFamily == fontFamily &&
          other.fontSize == fontSize &&
          other.fontWeight == fontWeight &&
          other.italic == italic &&
          other.maxWidth == maxWidth &&
          other.lineLimit == lineLimit &&
          other.lineSpacing == lineSpacing &&
          other.tracking == tracking &&
          other.truncationMode == truncationMode);

  @override
  int get hashCode => Object.hash(
    fontFamily,
    fontSize,
    fontWeight,
    italic,
    maxWidth,
    lineLimit,
    lineSpacing,
    tracking,
    truncationMode,
  );

  @override
  String toString() =>
      'TextMeasureOptions(fontFamily: $fontFamily, fontSize: $fontSize, fontWeight: $fontWeight, italic: $italic, maxWidth: $maxWidth, lineLimit: $lineLimit, lineSpacing: $lineSpacing, tracking: $tracking, truncationMode: $truncationMode)';

  /// Reads a [TextMeasureOptions] from its native C form.
  factory TextMeasureOptions.fromNative(c.native_text_measure_options_t raw) =>
      TextMeasureOptions(
        fontFamily: NativeFfi.fromCString(raw.font_family),
        fontSize: raw.font_size,
        fontWeight: raw.font_weight,
        italic: raw.italic,
        maxWidth: raw.max_width,
        lineLimit: raw.line_limit,
        lineSpacing: raw.line_spacing,
        tracking: raw.tracking,
        truncationMode: TextTruncationMode.fromValue(raw.truncation_modeAsInt),
      );

  /// Allocates the C form; free it with [freeNative].
  ffi.Pointer<c.native_text_measure_options_t> allocNative() {
    final pointer = pkg_ffi.calloc<c.native_text_measure_options_t>();
    pointer.ref.font_family = fontFamily == null
        ? ffi.nullptr
        : fontFamily!.toNativeUtf8().cast<ffi.Char>();
    pointer.ref.font_size = fontSize;
    pointer.ref.font_weight = fontWeight;
    pointer.ref.italic = italic;
    pointer.ref.max_width = maxWidth;
    pointer.ref.line_limit = lineLimit;
    pointer.ref.line_spacing = lineSpacing;
    pointer.ref.tracking = tracking;
    pointer.ref.truncation_modeAsInt = truncationMode.value;
    return pointer;
  }

  /// Frees a native C struct previously allocated by [allocNative].
  static void freeNative(ffi.Pointer<c.native_text_measure_options_t> pointer) {
    if (pointer.ref.font_family != ffi.nullptr) {
      pkg_ffi.calloc.free(pointer.ref.font_family);
    }
    pkg_ffi.calloc.free(pointer);
  }
}

/// Options for querying font typography metrics with View::MeasureFontMetrics().
///
/// All dimensions are in logical points, matching TextMeasureOptions and View::MeasureText(). Non-positive `font_size` selects the platform default system font size; non-positive `font_weight` selects normal weight (400).
class FontMetricsOptions {
  /// Creates a [FontMetricsOptions] value.
  const FontMetricsOptions({
    required this.fontFamily,
    required this.fontSize,
    required this.fontWeight,
    required this.italic,
  });

  /// Font family name; empty string, "system-ui", or "sans-serif" selects the platform default system font; "monospace" or "ui-monospace" selects the system monospace font; "serif" or "ui-serif" selects the serif font.
  final String? fontFamily;

  /// Font size in logical points; values &lt;= 0 use the platform default size.
  final double fontSize;

  /// Numeric font weight (100-900); values &lt;= 0 use normal weight (400).
  final int fontWeight;

  /// Whether italic or oblique slant is applied.
  final bool italic;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FontMetricsOptions &&
          other.fontFamily == fontFamily &&
          other.fontSize == fontSize &&
          other.fontWeight == fontWeight &&
          other.italic == italic);

  @override
  int get hashCode => Object.hash(fontFamily, fontSize, fontWeight, italic);

  @override
  String toString() =>
      'FontMetricsOptions(fontFamily: $fontFamily, fontSize: $fontSize, fontWeight: $fontWeight, italic: $italic)';

  /// Reads a [FontMetricsOptions] from its native C form.
  factory FontMetricsOptions.fromNative(c.native_font_metrics_options_t raw) =>
      FontMetricsOptions(
        fontFamily: NativeFfi.fromCString(raw.font_family),
        fontSize: raw.font_size,
        fontWeight: raw.font_weight,
        italic: raw.italic,
      );

  /// Allocates the C form; free it with [freeNative].
  ffi.Pointer<c.native_font_metrics_options_t> allocNative() {
    final pointer = pkg_ffi.calloc<c.native_font_metrics_options_t>();
    pointer.ref.font_family = fontFamily == null
        ? ffi.nullptr
        : fontFamily!.toNativeUtf8().cast<ffi.Char>();
    pointer.ref.font_size = fontSize;
    pointer.ref.font_weight = fontWeight;
    pointer.ref.italic = italic;
    return pointer;
  }

  /// Frees a native C struct previously allocated by [allocNative].
  static void freeNative(ffi.Pointer<c.native_font_metrics_options_t> pointer) {
    if (pointer.ref.font_family != ffi.nullptr) {
      pkg_ffi.calloc.free(pointer.ref.font_family);
    }
    pkg_ffi.calloc.free(pointer);
  }
}

/// Vertical typography metrics for a resolved font, returned by View::MeasureFontMetrics().
///
/// Units, sign, rounding, and natural line height:
/// - All metric values are in unrounded logical points (pt / DIPs), matching View::MeasureText(). Callers aligning to an integer pixel grid should apply rounding (such as `std::ceil(line_height)`) explicitly.
/// - `ascent`, `descent`, `leading`, `line_height`, `cap_height`, and `x_height` are all non-negative magnitudes (`>= 0.0`). In a top-down coordinate space (y down), the text baseline sits at `y = ascent` from the top of the line box and the bottom of descenders sits at `y = ascent + descent`.
/// - Natural single-line height is `line_height = ascent + descent + leading`.
/// - When an explicit (non-empty, non-generic) `font_family` is not installed and the platform substitutes another font, `valid` is `true`, `is_fallback` is `true`, and `resolved_family` holds the actually resolved family name. When the backend cannot resolve metrics at all, `valid` is `false`.
class FontMetrics {
  /// Creates a [FontMetrics] value.
  const FontMetrics({
    required this.valid,
    required this.isFallback,
    required this.resolvedFamily,
    required this.fontSize,
    required this.ascent,
    required this.descent,
    required this.leading,
    required this.lineHeight,
    required this.capHeight,
    required this.xHeight,
  });

  /// Whether native font metrics were successfully resolved.
  final bool valid;

  /// True when an explicit requested `font_family` was not found and the platform substituted a fallback font.
  final bool isFallback;

  /// Actual font family name resolved by the platform (empty if invalid).
  final String? resolvedFamily;

  /// Effective font size in logical points.
  final double fontSize;

  /// Distance from baseline to top of ascenders in logical points (&gt;= 0).
  final double ascent;

  /// Distance from baseline to bottom of descenders in logical points (&gt;= 0).
  final double descent;

  /// Recommended inter-line gap (leading) in logical points (&gt;= 0).
  final double leading;

  /// Natural single-line height (`ascent + descent + leading`) in logical points.
  final double lineHeight;

  /// Height of uppercase letters above the baseline in logical points (&gt;= 0, 0 if unavailable).
  final double capHeight;

  /// Height of lowercase 'x' above the baseline in logical points (&gt;= 0, 0 if unavailable).
  final double xHeight;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FontMetrics &&
          other.valid == valid &&
          other.isFallback == isFallback &&
          other.resolvedFamily == resolvedFamily &&
          other.fontSize == fontSize &&
          other.ascent == ascent &&
          other.descent == descent &&
          other.leading == leading &&
          other.lineHeight == lineHeight &&
          other.capHeight == capHeight &&
          other.xHeight == xHeight);

  @override
  int get hashCode => Object.hash(
    valid,
    isFallback,
    resolvedFamily,
    fontSize,
    ascent,
    descent,
    leading,
    lineHeight,
    capHeight,
    xHeight,
  );

  @override
  String toString() =>
      'FontMetrics(valid: $valid, isFallback: $isFallback, resolvedFamily: $resolvedFamily, fontSize: $fontSize, ascent: $ascent, descent: $descent, leading: $leading, lineHeight: $lineHeight, capHeight: $capHeight, xHeight: $xHeight)';

  /// Reads a [FontMetrics] from its native C form.
  factory FontMetrics.fromNative(c.native_font_metrics_t raw) => FontMetrics(
    valid: raw.valid,
    isFallback: raw.is_fallback,
    resolvedFamily: NativeFfi.fromCString(raw.resolved_family),
    fontSize: raw.font_size,
    ascent: raw.ascent,
    descent: raw.descent,
    leading: raw.leading,
    lineHeight: raw.line_height,
    capHeight: raw.cap_height,
    xHeight: raw.x_height,
  );

  /// Allocates the C form; free it with [freeNative].
  ffi.Pointer<c.native_font_metrics_t> allocNative() {
    final pointer = pkg_ffi.calloc<c.native_font_metrics_t>();
    pointer.ref.valid = valid;
    pointer.ref.is_fallback = isFallback;
    pointer.ref.resolved_family = resolvedFamily == null
        ? ffi.nullptr
        : resolvedFamily!.toNativeUtf8().cast<ffi.Char>();
    pointer.ref.font_size = fontSize;
    pointer.ref.ascent = ascent;
    pointer.ref.descent = descent;
    pointer.ref.leading = leading;
    pointer.ref.line_height = lineHeight;
    pointer.ref.cap_height = capHeight;
    pointer.ref.x_height = xHeight;
    return pointer;
  }

  /// Frees a native C struct previously allocated by [allocNative].
  static void freeNative(ffi.Pointer<c.native_font_metrics_t> pointer) {
    if (pointer.ref.resolved_family != ffi.nullptr) {
      pkg_ffi.calloc.free(pointer.ref.resolved_family);
    }
    pkg_ffi.calloc.free(pointer);
  }
}

/// A single view frame update entry for View::SetFrames().
class ViewFrameUpdate {
  /// Creates a [ViewFrameUpdate] value.
  const ViewFrameUpdate({required this.viewId, required this.frame});

  /// Identifier of the target view (from View::GetId()).
  final ViewId viewId;

  /// Target frame in logical points relative to the view's parent top-left.
  final Rectangle frame;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ViewFrameUpdate &&
          other.viewId == viewId &&
          other.frame == frame);

  @override
  int get hashCode => Object.hash(viewId, frame);

  @override
  String toString() => 'ViewFrameUpdate(viewId: $viewId, frame: $frame)';

  /// Reads a [ViewFrameUpdate] from its native C form.
  factory ViewFrameUpdate.fromNative(c.native_view_frame_update_t raw) =>
      ViewFrameUpdate(
        viewId: raw.view_id,
        frame: Rectangle.fromNative(raw.frame),
      );

  /// Allocates the C form; free it with [freeNative].
  ffi.Pointer<c.native_view_frame_update_t> allocNative() {
    final pointer = pkg_ffi.calloc<c.native_view_frame_update_t>();
    pointer.ref.view_id = viewId;
    final framePointer = frame.allocNative();
    pointer.ref.frame = framePointer.ref;
    pkg_ffi.calloc.free(framePointer);
    return pointer;
  }

  /// Frees a native C struct previously allocated by [allocNative].
  static void freeNative(ffi.Pointer<c.native_view_frame_update_t> pointer) {
    pkg_ffi.calloc.free(pointer);
  }
}

/// A styled segment of rich text for Label::SetTextRuns().
class TextRun {
  /// Creates a [TextRun] value.
  const TextRun({
    required this.text,
    required this.fontFamily,
    required this.fontSize,
    required this.fontWeight,
    required this.italic,
    required this.underline,
    required this.strikethrough,
    required this.hasForeground,
    required this.foreground,
    required this.tracking,
    required this.linkIndex,
  });

  /// UTF-8 text content of this segment.
  final String? text;

  /// Font family name; empty string inherits the label's font family.
  final String? fontFamily;

  /// Font size in logical points; values &lt;= 0 inherit the label's font size.
  final double fontSize;

  /// Numeric font weight (100-900); values &lt;= 0 use normal weight (400).
  final int fontWeight;

  /// Whether italic or oblique slant is applied.
  final bool italic;

  /// Whether a single underline is drawn under this segment.
  final bool underline;

  /// Whether a strikethrough line is drawn through this segment.
  final bool strikethrough;

  /// Whether `foreground` overrides the label's text colour.
  final bool hasForeground;

  /// Segment text colour, applied only when `has_foreground` is true.
  final Color foreground;

  /// Additional character spacing (tracking) in logical points.
  final double tracking;

  /// Optional caller-defined link identifier; &lt; 0 means not a link.
  final int linkIndex;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TextRun &&
          other.text == text &&
          other.fontFamily == fontFamily &&
          other.fontSize == fontSize &&
          other.fontWeight == fontWeight &&
          other.italic == italic &&
          other.underline == underline &&
          other.strikethrough == strikethrough &&
          other.hasForeground == hasForeground &&
          other.foreground == foreground &&
          other.tracking == tracking &&
          other.linkIndex == linkIndex);

  @override
  int get hashCode => Object.hash(
    text,
    fontFamily,
    fontSize,
    fontWeight,
    italic,
    underline,
    strikethrough,
    hasForeground,
    foreground,
    tracking,
    linkIndex,
  );

  @override
  String toString() =>
      'TextRun(text: $text, fontFamily: $fontFamily, fontSize: $fontSize, fontWeight: $fontWeight, italic: $italic, underline: $underline, strikethrough: $strikethrough, hasForeground: $hasForeground, foreground: $foreground, tracking: $tracking, linkIndex: $linkIndex)';

  /// Reads a [TextRun] from its native C form.
  factory TextRun.fromNative(c.native_text_run_t raw) => TextRun(
    text: NativeFfi.fromCString(raw.text),
    fontFamily: NativeFfi.fromCString(raw.font_family),
    fontSize: raw.font_size,
    fontWeight: raw.font_weight,
    italic: raw.italic,
    underline: raw.underline,
    strikethrough: raw.strikethrough,
    hasForeground: raw.has_foreground,
    foreground: Color.fromNative(raw.foreground),
    tracking: raw.tracking,
    linkIndex: raw.link_index,
  );

  /// Allocates the C form; free it with [freeNative].
  ffi.Pointer<c.native_text_run_t> allocNative() {
    final pointer = pkg_ffi.calloc<c.native_text_run_t>();
    pointer.ref.text = text == null
        ? ffi.nullptr
        : text!.toNativeUtf8().cast<ffi.Char>();
    pointer.ref.font_family = fontFamily == null
        ? ffi.nullptr
        : fontFamily!.toNativeUtf8().cast<ffi.Char>();
    pointer.ref.font_size = fontSize;
    pointer.ref.font_weight = fontWeight;
    pointer.ref.italic = italic;
    pointer.ref.underline = underline;
    pointer.ref.strikethrough = strikethrough;
    pointer.ref.has_foreground = hasForeground;
    final foregroundPointer = foreground.allocNative();
    pointer.ref.foreground = foregroundPointer.ref;
    pkg_ffi.calloc.free(foregroundPointer);
    pointer.ref.tracking = tracking;
    pointer.ref.link_index = linkIndex;
    return pointer;
  }

  /// Frees a native C struct previously allocated by [allocNative].
  static void freeNative(ffi.Pointer<c.native_text_run_t> pointer) {
    if (pointer.ref.text != ffi.nullptr) {
      pkg_ffi.calloc.free(pointer.ref.text);
    }
    if (pointer.ref.font_family != ffi.nullptr) {
      pkg_ffi.calloc.free(pointer.ref.font_family);
    }
    pkg_ffi.calloc.free(pointer);
  }
}

/// Options for backend-consistent text layout measurement with View::MeasureTextLayout() and View::MeasureTextRunsLayout().
///
/// Units and defaults:
/// - All spatial values (`font_size`, `max_width`, `line_height`, `line_spacing`, `tracking`) are in logical points (pt on macOS, DIPs at 96 DPI on Windows, logical pixels on Linux).
/// - Non-positive or non-finite values for `font_size`, `font_weight`, `max_width`, `line_limit`, `line_height`, or `scale_factor` select platform defaults or unconstrained layout.
/// - When passed to View::MeasureTextRunsLayout(), `font_family`, `font_size`, `font_weight`, `italic`, and `tracking` provide the inherited base style for any TextRun field left empty or non-positive, matching Label::SetTextRuns().
class TextLayoutOptions {
  /// Creates a [TextLayoutOptions] value.
  const TextLayoutOptions({
    required this.fontFamily,
    required this.fontSize,
    required this.fontWeight,
    required this.italic,
    required this.maxWidth,
    required this.lineLimit,
    required this.lineHeight,
    required this.lineSpacing,
    required this.tracking,
    required this.scaleFactor,
    required this.textAlignment,
  });

  /// Base font family name; empty string selects the platform default system font.
  final String? fontFamily;

  /// Base font size in logical points; values &lt;= 0 use the platform default size.
  final double fontSize;

  /// Base numeric font weight (100-900); values &lt;= 0 use normal weight (400).
  final int fontWeight;

  /// Base italic or oblique slant applied when a run does not override it.
  final bool italic;

  /// Maximum wrapping width in logical points; values &lt;= 0 disable wrapping.
  final double maxWidth;

  /// Maximum number of lines; values &lt;= 0 allow unlimited lines.
  final int lineLimit;

  /// Fixed line height in logical points before `line_spacing`; values &lt;= 0 use natural height.
  final double lineHeight;

  /// Additional vertical spacing between lines in logical points.
  final double lineSpacing;

  /// Base additional horizontal character spacing (tracking) in logical points.
  final double tracking;

  /// Target window backing scale factor (for example 1.0, 1.25, 1.5, or 2.0) used by scale-sensitive backends (such as classic Win32/GDI HFONT hinting and WinUI 3 layout rounding); values &lt;= 0 use the primary display scale.
  final double scaleFactor;

  /// Horizontal text alignment applied when `max_width` is positive.
  final TextAlignment textAlignment;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TextLayoutOptions &&
          other.fontFamily == fontFamily &&
          other.fontSize == fontSize &&
          other.fontWeight == fontWeight &&
          other.italic == italic &&
          other.maxWidth == maxWidth &&
          other.lineLimit == lineLimit &&
          other.lineHeight == lineHeight &&
          other.lineSpacing == lineSpacing &&
          other.tracking == tracking &&
          other.scaleFactor == scaleFactor &&
          other.textAlignment == textAlignment);

  @override
  int get hashCode => Object.hash(
    fontFamily,
    fontSize,
    fontWeight,
    italic,
    maxWidth,
    lineLimit,
    lineHeight,
    lineSpacing,
    tracking,
    scaleFactor,
    textAlignment,
  );

  @override
  String toString() =>
      'TextLayoutOptions(fontFamily: $fontFamily, fontSize: $fontSize, fontWeight: $fontWeight, italic: $italic, maxWidth: $maxWidth, lineLimit: $lineLimit, lineHeight: $lineHeight, lineSpacing: $lineSpacing, tracking: $tracking, scaleFactor: $scaleFactor, textAlignment: $textAlignment)';

  /// Reads a [TextLayoutOptions] from its native C form.
  factory TextLayoutOptions.fromNative(c.native_text_layout_options_t raw) =>
      TextLayoutOptions(
        fontFamily: NativeFfi.fromCString(raw.font_family),
        fontSize: raw.font_size,
        fontWeight: raw.font_weight,
        italic: raw.italic,
        maxWidth: raw.max_width,
        lineLimit: raw.line_limit,
        lineHeight: raw.line_height,
        lineSpacing: raw.line_spacing,
        tracking: raw.tracking,
        scaleFactor: raw.scale_factor,
        textAlignment: TextAlignment.fromValue(raw.text_alignmentAsInt),
      );

  /// Allocates the C form; free it with [freeNative].
  ffi.Pointer<c.native_text_layout_options_t> allocNative() {
    final pointer = pkg_ffi.calloc<c.native_text_layout_options_t>();
    pointer.ref.font_family = fontFamily == null
        ? ffi.nullptr
        : fontFamily!.toNativeUtf8().cast<ffi.Char>();
    pointer.ref.font_size = fontSize;
    pointer.ref.font_weight = fontWeight;
    pointer.ref.italic = italic;
    pointer.ref.max_width = maxWidth;
    pointer.ref.line_limit = lineLimit;
    pointer.ref.line_height = lineHeight;
    pointer.ref.line_spacing = lineSpacing;
    pointer.ref.tracking = tracking;
    pointer.ref.scale_factor = scaleFactor;
    pointer.ref.text_alignmentAsInt = textAlignment.value;
    return pointer;
  }

  /// Frees a native C struct previously allocated by [allocNative].
  static void freeNative(ffi.Pointer<c.native_text_layout_options_t> pointer) {
    if (pointer.ref.font_family != ffi.nullptr) {
      pkg_ffi.calloc.free(pointer.ref.font_family);
    }
    pkg_ffi.calloc.free(pointer);
  }
}

/// Backend-consistent text layout, baseline, and ink overhang metrics returned by View::MeasureTextLayout(), View::MeasureTextRunsLayout(), and Label::GetTextLayoutMetrics().
///
/// Units, coordinate origin, rounding, and failure semantics:
/// - **Units**: Every spatial field (`size`, `first_baseline`, `last_baseline`, `logical_bounds`, `ink_bounds`, `content_insets`, `clip_margins`) is in logical points (pt on macOS, DIPs at 96 DPI on Windows, logical pixels on Linux).
/// - **Coordinate origin**: Top-left corner with x growing right and y growing downwards. For static View::MeasureTextLayout() and View::MeasureTextRunsLayout(), `(0, 0)` is the top-left of the laid-out text block (`content_insets` is zero). For Label::GetTextLayoutMetrics(), `(0, 0)` is the top-left of the Label's frame, so `logical_bounds`, `ink_bounds`, `first_baseline`, and `last_baseline` include `content_insets`, horizontal `TextAlignment`, and `TextVerticalAlignment`.
/// - **Rounding**: Values reflect the actual rendering backend's coordinate grid without synthetic inflation — unrounded floating-point logical points on macOS (CoreText / TextKit) and Linux (Pango / `PANGO_SCALE`), exact device-pixel metrics divided by `scale_factor` on classic Win32/GDI, and WinUI 3 TextBlock / DirectWrite DIPs on WinUI 3.
/// - **Clipping margins**: `clip_margins` reports the non-negative distance (&gt;= 0) on each edge by which actual glyph ink (`ink_bounds`) extends beyond `logical_bounds` (for example italic slant, tall accents, fallback glyph descenders, or GDI overhang). Normal upright text at natural line height has zero bottom descender clipping within `logical_bounds`.
/// - **Failure behavior**: Never throws. On unsupported backends (Android, iOS, OpenHarmony) or when native layout resolution fails, `valid` is `false` and all numeric fields are zeroed; fallback heuristics are never substituted as valid native metrics. For empty text on a supported backend, `valid` is `true`, `line_count` is `0`, and `size` / baselines are `0.0`.
class TextLayoutMetrics {
  /// Creates a [TextLayoutMetrics] value.
  const TextLayoutMetrics({
    required this.valid,
    required this.backend,
    required this.scaleFactor,
    required this.size,
    required this.lineCount,
    required this.firstBaseline,
    required this.lastBaseline,
    required this.logicalBounds,
    required this.inkBounds,
    required this.contentInsets,
    required this.clipMargins,
  });

  /// Whether native layout metrics were resolved by the actual rendering backend.
  final bool valid;

  /// Actual rendering backend that produced these metrics.
  final ViewBackend backend;

  /// Effective backing scale factor used during layout (&gt; 0 when valid).
  final double scaleFactor;

  /// Natural logical layout size (width, height) of the text block in logical points.
  final Size size;

  /// Number of laid-out lines (0 when text is empty or invalid).
  final int lineCount;

  /// Y coordinate of the first line's baseline from origin (y down) in logical points.
  final double firstBaseline;

  /// Y coordinate of the last line's baseline from origin (y down) in logical points.
  final double lastBaseline;

  /// Logical bounding rectangle of the laid-out text block in query coordinates.
  final Rectangle logicalBounds;

  /// Tight painted glyph ink bounding rectangle in query coordinates.
  final Rectangle inkBounds;

  /// Control-internal insets between the frame and the text alignment reference box.
  final EdgeInsets contentInsets;

  /// Non-negative per-edge overhang of glyph ink beyond `logical_bounds` in logical points.
  final EdgeInsets clipMargins;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TextLayoutMetrics &&
          other.valid == valid &&
          other.backend == backend &&
          other.scaleFactor == scaleFactor &&
          other.size == size &&
          other.lineCount == lineCount &&
          other.firstBaseline == firstBaseline &&
          other.lastBaseline == lastBaseline &&
          other.logicalBounds == logicalBounds &&
          other.inkBounds == inkBounds &&
          other.contentInsets == contentInsets &&
          other.clipMargins == clipMargins);

  @override
  int get hashCode => Object.hash(
    valid,
    backend,
    scaleFactor,
    size,
    lineCount,
    firstBaseline,
    lastBaseline,
    logicalBounds,
    inkBounds,
    contentInsets,
    clipMargins,
  );

  @override
  String toString() =>
      'TextLayoutMetrics(valid: $valid, backend: $backend, scaleFactor: $scaleFactor, size: $size, lineCount: $lineCount, firstBaseline: $firstBaseline, lastBaseline: $lastBaseline, logicalBounds: $logicalBounds, inkBounds: $inkBounds, contentInsets: $contentInsets, clipMargins: $clipMargins)';

  /// Reads a [TextLayoutMetrics] from its native C form.
  factory TextLayoutMetrics.fromNative(c.native_text_layout_metrics_t raw) =>
      TextLayoutMetrics(
        valid: raw.valid,
        backend: ViewBackend.fromValue(raw.backendAsInt),
        scaleFactor: raw.scale_factor,
        size: Size.fromNative(raw.size),
        lineCount: raw.line_count,
        firstBaseline: raw.first_baseline,
        lastBaseline: raw.last_baseline,
        logicalBounds: Rectangle.fromNative(raw.logical_bounds),
        inkBounds: Rectangle.fromNative(raw.ink_bounds),
        contentInsets: EdgeInsets.fromNative(raw.content_insets),
        clipMargins: EdgeInsets.fromNative(raw.clip_margins),
      );

  /// Allocates the C form; free it with [freeNative].
  ffi.Pointer<c.native_text_layout_metrics_t> allocNative() {
    final pointer = pkg_ffi.calloc<c.native_text_layout_metrics_t>();
    pointer.ref.valid = valid;
    pointer.ref.backendAsInt = backend.value;
    pointer.ref.scale_factor = scaleFactor;
    final sizePointer = size.allocNative();
    pointer.ref.size = sizePointer.ref;
    pkg_ffi.calloc.free(sizePointer);
    pointer.ref.line_count = lineCount;
    pointer.ref.first_baseline = firstBaseline;
    pointer.ref.last_baseline = lastBaseline;
    final logicalBoundsPointer = logicalBounds.allocNative();
    pointer.ref.logical_bounds = logicalBoundsPointer.ref;
    pkg_ffi.calloc.free(logicalBoundsPointer);
    final inkBoundsPointer = inkBounds.allocNative();
    pointer.ref.ink_bounds = inkBoundsPointer.ref;
    pkg_ffi.calloc.free(inkBoundsPointer);
    final contentInsetsPointer = contentInsets.allocNative();
    pointer.ref.content_insets = contentInsetsPointer.ref;
    pkg_ffi.calloc.free(contentInsetsPointer);
    final clipMarginsPointer = clipMargins.allocNative();
    pointer.ref.clip_margins = clipMarginsPointer.ref;
    pkg_ffi.calloc.free(clipMarginsPointer);
    return pointer;
  }

  /// Frees a native C struct previously allocated by [allocNative].
  static void freeNative(ffi.Pointer<c.native_text_layout_metrics_t> pointer) {
    pkg_ffi.calloc.free(pointer);
  }
}

/// Separate text layout box, glyph ink bounds, and anti-clipping safety margin returned by View::MeasureTextMetrics().
///
/// Coordinate system and logical units:
/// - All coordinates, sizes, baselines, and insets are in unrounded logical points (pt on macOS, DIPs at 96 DPI on Windows, logical pixels on Linux), matching View::MeasureText() and View::MeasureFontMetrics().
/// - The coordinate origin `(0, 0)` is the top-left corner of the laid-out text layout box, with `+x` increasing to the right and `+y` increasing downward.
/// - `layout_bounds` always has `x == 0.0`, `y == 0.0`, `width >= 0.0`, and `height >= 0.0`. It represents the unrounded native typographic layout box (including leading/trailing spaces on unwrapped lines, line height, and inter-line `line_spacing`) without backend control protection padding.
///
/// Ink bounds, negative offsets, and whitespace:
/// - `ink_bounds` is the unrounded tight bounding box of visible glyph ink in the same layout-box coordinate space, BEFORE control-frame clipping.
/// - Negative offsets are preserved: `ink_bounds.x < 0.0` when glyphs overhang to the left of the layout origin (for example italic `f` or `j`), and `ink_bounds.y < 0.0` when glyphs rise above the top edge of the layout box.
/// - Similarly, `ink_bounds.x + ink_bounds.width > layout_bounds.width` and `ink_bounds.y + ink_bounds.height > layout_bounds.height` indicate right and bottom (descender) overhang beyond the layout box.
/// - Text that occupies layout space without drawing visible ink (such as `"   "`, tabs, or empty strings) reports `has_ink == false` and `ink_bounds == {0, 0, 0, 0}` while preserving the non-zero `layout_bounds` for whitespace-only strings.
/// - When glyph ink cannot be measured natively on the active platform/backend, `ink_source == TextInkMetricsSource::Unavailable`, `has_ink == false`, and `ink_bounds == {0, 0, 0, 0}`.
///
/// Pre-draw vs post-draw clipping semantics:
/// - `ink_bounds` reports pre-clip glyph ink of the laid-out lines after applying `max_width` wrapping and `line_limit` truncation (glyphs on lines dropped by `line_limit` are excluded).
/// - `ink_overhang` reports the non-negative protrusion of `ink_bounds` outside `layout_bounds` on each edge (`top`, `right`, `bottom`, `left`). If a control clips strictly to `layout_bounds`, clipping occurs iff any edge of `ink_overhang` is greater than zero, and `clipped_ink_bounds` is the post-clip intersection of `ink_bounds` with `layout_bounds`.
/// - `safety_margin` reports the recommended non-negative extra anti-clipping insets around `layout_bounds` (`ink_overhang` plus the active backend's control protection cushion: `{0, 2, 1, 0}` on classic Win32/GDI, `{0, 0.5, 0, 0}` on active WinUI 3 XAML TextBlock, `{0, 0, 0, 0}` on pure DirectWrite and macOS, `{0, 3, 0, 0}` on Linux Pango/GTK; zero for empty text).
///
/// Rounding rules and MeasureText() compatibility:
/// - `layout_bounds`, `ink_bounds`, `clipped_ink_bounds`, `ink_overhang`, `first_baseline`, and `last_baseline` are unrounded logical-point values.
/// - `measured_size` holds the exact rounded/padded size returned by View::MeasureText() for the same inputs (`ceil(w) + 3` on Linux Pango, `ceil(w) + 2` / `ceil(h) + 1` on classic Win32/GDI, `ceil(w + 0.5)` / `ceil(h)` on WinUI 3 XAML, unrounded `usedRect` on macOS, each clamped to `max_width` when `max_width > 0`).
///
/// Rasterization tolerances:
/// - Independent pixel scanning of rendered glyphs may differ from analytical outline/metric `ink_bounds` by ~0.5-1.5 device pixels (typically up to 1-2 logical points at 1x scale, smaller at 2x HiDPI) due to anti-aliasing fringes, ClearType subpixel filtering, hinting, and synthetic oblique/bold rasterization.
class TextMetrics {
  /// Creates a [TextMetrics] value.
  const TextMetrics({
    required this.valid,
    required this.backend,
    required this.inkSource,
    required this.hasInk,
    required this.isTruncated,
    required this.lineCount,
    required this.firstBaseline,
    required this.lastBaseline,
    required this.layoutBounds,
    required this.inkBounds,
    required this.clippedInkBounds,
    required this.inkOverhang,
    required this.safetyMargin,
    required this.measuredSize,
  });

  /// Whether native text layout measurement succeeded.
  final bool valid;

  /// Actual view backend that produced these metrics (Native vs WinUI3).
  final ViewBackend backend;

  /// Provenance of `ink_bounds` (Unavailable when native ink metrics are unsupported).
  final TextInkMetricsSource inkSource;

  /// True when at least one visible glyph produced non-empty ink bounds.
  final bool hasInk;

  /// True when `options.line_limit` truncated one or more laid-out lines.
  final bool isTruncated;

  /// Number of laid-out lines included in the measurement (0 for empty text).
  final int lineCount;

  /// First laid-out line baseline offset below `layout_bounds.y` in logical points (&gt;= 0).
  final double firstBaseline;

  /// Last laid-out line baseline offset below `layout_bounds.y` in logical points (&gt;= 0).
  final double lastBaseline;

  /// Unrounded native typographic layout box in logical points (`x == 0`, `y == 0`).
  final Rectangle layoutBounds;

  /// Unrounded pre-clip visible glyph ink bounds in layout-box coordinates (may carry negative `x`/`y` or extend past `layout_bounds`). Zero when `!has_ink`.
  final Rectangle inkBounds;

  /// Post-clip visible glyph ink bounds intersected with `layout_bounds`. Zero when `!has_ink` or when ink lies entirely outside `layout_bounds`.
  final Rectangle clippedInkBounds;

  /// Non-negative protrusion of `ink_bounds` outside `layout_bounds` on each edge (`top`, `right`, `bottom`, `left`) in logical points.
  final EdgeInsets inkOverhang;

  /// Recommended non-negative anti-clipping extra protection margin around `layout_bounds` (`ink_overhang` + active backend control protection cushion) in logical points.
  final EdgeInsets safetyMargin;

  /// Rounded/padded size matching View::MeasureText() for backward-compatibility comparison.
  final Size measuredSize;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TextMetrics &&
          other.valid == valid &&
          other.backend == backend &&
          other.inkSource == inkSource &&
          other.hasInk == hasInk &&
          other.isTruncated == isTruncated &&
          other.lineCount == lineCount &&
          other.firstBaseline == firstBaseline &&
          other.lastBaseline == lastBaseline &&
          other.layoutBounds == layoutBounds &&
          other.inkBounds == inkBounds &&
          other.clippedInkBounds == clippedInkBounds &&
          other.inkOverhang == inkOverhang &&
          other.safetyMargin == safetyMargin &&
          other.measuredSize == measuredSize);

  @override
  int get hashCode => Object.hash(
    valid,
    backend,
    inkSource,
    hasInk,
    isTruncated,
    lineCount,
    firstBaseline,
    lastBaseline,
    layoutBounds,
    inkBounds,
    clippedInkBounds,
    inkOverhang,
    safetyMargin,
    measuredSize,
  );

  @override
  String toString() =>
      'TextMetrics(valid: $valid, backend: $backend, inkSource: $inkSource, hasInk: $hasInk, isTruncated: $isTruncated, lineCount: $lineCount, firstBaseline: $firstBaseline, lastBaseline: $lastBaseline, layoutBounds: $layoutBounds, inkBounds: $inkBounds, clippedInkBounds: $clippedInkBounds, inkOverhang: $inkOverhang, safetyMargin: $safetyMargin, measuredSize: $measuredSize)';

  /// Reads a [TextMetrics] from its native C form.
  factory TextMetrics.fromNative(c.native_text_metrics_t raw) => TextMetrics(
    valid: raw.valid,
    backend: ViewBackend.fromValue(raw.backendAsInt),
    inkSource: TextInkMetricsSource.fromValue(raw.ink_sourceAsInt),
    hasInk: raw.has_ink,
    isTruncated: raw.is_truncated,
    lineCount: raw.line_count,
    firstBaseline: raw.first_baseline,
    lastBaseline: raw.last_baseline,
    layoutBounds: Rectangle.fromNative(raw.layout_bounds),
    inkBounds: Rectangle.fromNative(raw.ink_bounds),
    clippedInkBounds: Rectangle.fromNative(raw.clipped_ink_bounds),
    inkOverhang: EdgeInsets.fromNative(raw.ink_overhang),
    safetyMargin: EdgeInsets.fromNative(raw.safety_margin),
    measuredSize: Size.fromNative(raw.measured_size),
  );

  /// Allocates the C form; free it with [freeNative].
  ffi.Pointer<c.native_text_metrics_t> allocNative() {
    final pointer = pkg_ffi.calloc<c.native_text_metrics_t>();
    pointer.ref.valid = valid;
    pointer.ref.backendAsInt = backend.value;
    pointer.ref.ink_sourceAsInt = inkSource.value;
    pointer.ref.has_ink = hasInk;
    pointer.ref.is_truncated = isTruncated;
    pointer.ref.line_count = lineCount;
    pointer.ref.first_baseline = firstBaseline;
    pointer.ref.last_baseline = lastBaseline;
    final layoutBoundsPointer = layoutBounds.allocNative();
    pointer.ref.layout_bounds = layoutBoundsPointer.ref;
    pkg_ffi.calloc.free(layoutBoundsPointer);
    final inkBoundsPointer = inkBounds.allocNative();
    pointer.ref.ink_bounds = inkBoundsPointer.ref;
    pkg_ffi.calloc.free(inkBoundsPointer);
    final clippedInkBoundsPointer = clippedInkBounds.allocNative();
    pointer.ref.clipped_ink_bounds = clippedInkBoundsPointer.ref;
    pkg_ffi.calloc.free(clippedInkBoundsPointer);
    final inkOverhangPointer = inkOverhang.allocNative();
    pointer.ref.ink_overhang = inkOverhangPointer.ref;
    pkg_ffi.calloc.free(inkOverhangPointer);
    final safetyMarginPointer = safetyMargin.allocNative();
    pointer.ref.safety_margin = safetyMarginPointer.ref;
    pkg_ffi.calloc.free(safetyMarginPointer);
    final measuredSizePointer = measuredSize.allocNative();
    pointer.ref.measured_size = measuredSizePointer.ref;
    pkg_ffi.calloc.free(measuredSizePointer);
    return pointer;
  }

  /// Frees a native C struct previously allocated by [allocNative].
  static void freeNative(ffi.Pointer<c.native_text_metrics_t> pointer) {
    pkg_ffi.calloc.free(pointer);
  }
}

/// Runtime text layout and resolved font diagnostics for a text-bearing View.
///
/// Populated by View::GetDiagnostics() for text controls (Label, Button, TextField, TextView) when native inspection is available. Raw text content, user input, and password values are never included in diagnostics.
///
/// Coordinate space and units:
/// - All lengths, baselines, and rectangles are in logical points (pt on macOS/iOS, DIPs at 96 DPI on Windows, logical pixels on Linux, vp on OpenHarmony) with y growing downwards.
/// - `first_baseline`, `last_baseline`, `ink_bounds`, and `layout_bounds` are relative to the view's own top-left corner (`{0, 0}`). Add `ViewDiagnostics::bounds_in_root` or `ViewDiagnostics::screen_bounds` origins to place them in root or screen space.
/// - Every metric group has an explicit `has_*` availability flag. When a platform backend does not expose a native metric (or masks a secure field), the flag is `false` and the field stays at its neutral default.
class ViewTextDiagnostics {
  /// Creates a [ViewTextDiagnostics] value.
  const ViewTextDiagnostics({
    required this.isTextControl,
    required this.available,
    required this.isSecure,
    required this.requestedFontFamily,
    required this.hasActualFontFamily,
    required this.actualFontFamily,
    required this.hasFontFallback,
    required this.isFontFallback,
    required this.hasActualFontWeight,
    required this.actualFontWeight,
    required this.hasActualFontSize,
    required this.actualFontSize,
    required this.hasLineCount,
    required this.lineCount,
    required this.hasBaselines,
    required this.firstBaseline,
    required this.lastBaseline,
    required this.hasInkBounds,
    required this.inkBounds,
    required this.hasLayoutBounds,
    required this.layoutBounds,
    required this.hasTruncation,
    required this.isTruncated,
  });

  /// True when this view is a text-bearing control (Label, Button, TextField, TextView).
  final bool isTextControl;

  /// True when native text/font diagnostics were queried from the control.
  final bool available;

  /// True when the control masks sensitive input (e.g. a secure TextField). Secure controls never report input content or glyph/line/ink geometry.
  final bool isSecure;

  /// Requested font family name, or empty string when using the platform default font.
  final String? requestedFontFamily;

  /// True when `actual_font_family` was read from the native font/text engine.
  final bool hasActualFontFamily;

  /// Actual resolved font family name used by the native renderer (empty if unavailable).
  final String? actualFontFamily;

  /// True when font fallback status was determined natively.
  final bool hasFontFallback;

  /// True when an explicit requested font family fell back to another family or glyph fallback occurred.
  final bool isFontFallback;

  /// True when `actual_font_weight` was read from the native font/text engine.
  final bool hasActualFontWeight;

  /// Actual resolved numeric font weight in 100..900 (0 if unavailable).
  final int actualFontWeight;

  /// True when `actual_font_size` was read from the native font/text engine.
  final bool hasActualFontSize;

  /// Actual effective font size in logical points (0.0 if unavailable).
  final double actualFontSize;

  /// True when `line_count` was read natively.
  final bool hasLineCount;

  /// Number of laid-out visual lines (0 when empty or unavailable).
  final int lineCount;

  /// True when `first_baseline` and `last_baseline` were read natively.
  final bool hasBaselines;

  /// Distance from the view's top edge to the first line's baseline in logical points.
  final double firstBaseline;

  /// Distance from the view's top edge to the last line's baseline in logical points.
  final double lastBaseline;

  /// True when `ink_bounds` (tight glyph ink bounding box) was read natively.
  final bool hasInkBounds;

  /// Tight glyph ink bounding box relative to the view's top-left corner in logical points.
  final Rectangle inkBounds;

  /// True when `layout_bounds` (typographic text layout box) was read natively.
  final bool hasLayoutBounds;

  /// Typographic text layout bounds relative to the view's top-left corner in logical points.
  final Rectangle layoutBounds;

  /// True when `is_truncated` was determined natively.
  final bool hasTruncation;

  /// True when laid-out text is truncated by line limit, ellipsization, or view bounds clipping.
  final bool isTruncated;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ViewTextDiagnostics &&
          other.isTextControl == isTextControl &&
          other.available == available &&
          other.isSecure == isSecure &&
          other.requestedFontFamily == requestedFontFamily &&
          other.hasActualFontFamily == hasActualFontFamily &&
          other.actualFontFamily == actualFontFamily &&
          other.hasFontFallback == hasFontFallback &&
          other.isFontFallback == isFontFallback &&
          other.hasActualFontWeight == hasActualFontWeight &&
          other.actualFontWeight == actualFontWeight &&
          other.hasActualFontSize == hasActualFontSize &&
          other.actualFontSize == actualFontSize &&
          other.hasLineCount == hasLineCount &&
          other.lineCount == lineCount &&
          other.hasBaselines == hasBaselines &&
          other.firstBaseline == firstBaseline &&
          other.lastBaseline == lastBaseline &&
          other.hasInkBounds == hasInkBounds &&
          other.inkBounds == inkBounds &&
          other.hasLayoutBounds == hasLayoutBounds &&
          other.layoutBounds == layoutBounds &&
          other.hasTruncation == hasTruncation &&
          other.isTruncated == isTruncated);

  @override
  int get hashCode => Object.hashAll([
    isTextControl,
    available,
    isSecure,
    requestedFontFamily,
    hasActualFontFamily,
    actualFontFamily,
    hasFontFallback,
    isFontFallback,
    hasActualFontWeight,
    actualFontWeight,
    hasActualFontSize,
    actualFontSize,
    hasLineCount,
    lineCount,
    hasBaselines,
    firstBaseline,
    lastBaseline,
    hasInkBounds,
    inkBounds,
    hasLayoutBounds,
    layoutBounds,
    hasTruncation,
    isTruncated,
  ]);

  @override
  String toString() =>
      'ViewTextDiagnostics(isTextControl: $isTextControl, available: $available, isSecure: $isSecure, requestedFontFamily: $requestedFontFamily, hasActualFontFamily: $hasActualFontFamily, actualFontFamily: $actualFontFamily, hasFontFallback: $hasFontFallback, isFontFallback: $isFontFallback, hasActualFontWeight: $hasActualFontWeight, actualFontWeight: $actualFontWeight, hasActualFontSize: $hasActualFontSize, actualFontSize: $actualFontSize, hasLineCount: $hasLineCount, lineCount: $lineCount, hasBaselines: $hasBaselines, firstBaseline: $firstBaseline, lastBaseline: $lastBaseline, hasInkBounds: $hasInkBounds, inkBounds: $inkBounds, hasLayoutBounds: $hasLayoutBounds, layoutBounds: $layoutBounds, hasTruncation: $hasTruncation, isTruncated: $isTruncated)';

  /// Reads a [ViewTextDiagnostics] from its native C form.
  factory ViewTextDiagnostics.fromNative(
    c.native_view_text_diagnostics_t raw,
  ) => ViewTextDiagnostics(
    isTextControl: raw.is_text_control,
    available: raw.available,
    isSecure: raw.is_secure,
    requestedFontFamily: NativeFfi.fromCString(raw.requested_font_family),
    hasActualFontFamily: raw.has_actual_font_family,
    actualFontFamily: NativeFfi.fromCString(raw.actual_font_family),
    hasFontFallback: raw.has_font_fallback,
    isFontFallback: raw.is_font_fallback,
    hasActualFontWeight: raw.has_actual_font_weight,
    actualFontWeight: raw.actual_font_weight,
    hasActualFontSize: raw.has_actual_font_size,
    actualFontSize: raw.actual_font_size,
    hasLineCount: raw.has_line_count,
    lineCount: raw.line_count,
    hasBaselines: raw.has_baselines,
    firstBaseline: raw.first_baseline,
    lastBaseline: raw.last_baseline,
    hasInkBounds: raw.has_ink_bounds,
    inkBounds: Rectangle.fromNative(raw.ink_bounds),
    hasLayoutBounds: raw.has_layout_bounds,
    layoutBounds: Rectangle.fromNative(raw.layout_bounds),
    hasTruncation: raw.has_truncation,
    isTruncated: raw.is_truncated,
  );

  /// Allocates the C form; free it with [freeNative].
  ffi.Pointer<c.native_view_text_diagnostics_t> allocNative() {
    final pointer = pkg_ffi.calloc<c.native_view_text_diagnostics_t>();
    pointer.ref.is_text_control = isTextControl;
    pointer.ref.available = available;
    pointer.ref.is_secure = isSecure;
    pointer.ref.requested_font_family = requestedFontFamily == null
        ? ffi.nullptr
        : requestedFontFamily!.toNativeUtf8().cast<ffi.Char>();
    pointer.ref.has_actual_font_family = hasActualFontFamily;
    pointer.ref.actual_font_family = actualFontFamily == null
        ? ffi.nullptr
        : actualFontFamily!.toNativeUtf8().cast<ffi.Char>();
    pointer.ref.has_font_fallback = hasFontFallback;
    pointer.ref.is_font_fallback = isFontFallback;
    pointer.ref.has_actual_font_weight = hasActualFontWeight;
    pointer.ref.actual_font_weight = actualFontWeight;
    pointer.ref.has_actual_font_size = hasActualFontSize;
    pointer.ref.actual_font_size = actualFontSize;
    pointer.ref.has_line_count = hasLineCount;
    pointer.ref.line_count = lineCount;
    pointer.ref.has_baselines = hasBaselines;
    pointer.ref.first_baseline = firstBaseline;
    pointer.ref.last_baseline = lastBaseline;
    pointer.ref.has_ink_bounds = hasInkBounds;
    final inkBoundsPointer = inkBounds.allocNative();
    pointer.ref.ink_bounds = inkBoundsPointer.ref;
    pkg_ffi.calloc.free(inkBoundsPointer);
    pointer.ref.has_layout_bounds = hasLayoutBounds;
    final layoutBoundsPointer = layoutBounds.allocNative();
    pointer.ref.layout_bounds = layoutBoundsPointer.ref;
    pkg_ffi.calloc.free(layoutBoundsPointer);
    pointer.ref.has_truncation = hasTruncation;
    pointer.ref.is_truncated = isTruncated;
    return pointer;
  }

  /// Frees a native C struct previously allocated by [allocNative].
  static void freeNative(
    ffi.Pointer<c.native_view_text_diagnostics_t> pointer,
  ) {
    if (pointer.ref.requested_font_family != ffi.nullptr) {
      pkg_ffi.calloc.free(pointer.ref.requested_font_family);
    }
    if (pointer.ref.actual_font_family != ffi.nullptr) {
      pkg_ffi.calloc.free(pointer.ref.actual_font_family);
    }
    pkg_ffi.calloc.free(pointer);
  }
}

/// Runtime geometry, backend, clipping, and text diagnostics for a View.
///
/// Returned by View::GetDiagnostics(). Captures a read-only snapshot without triggering native layout, focus changes, or input events.
///
/// Coordinate origins and units:
/// - All coordinates and sizes are in logical points (pt on macOS/iOS, DIPs at 96 DPI on Windows, logical pixels on Linux, vp on OpenHarmony) with y growing downwards.
/// - `requested_frame` and `actual_frame`: origin at the parent view's top-left corner (matching View::GetFrame()).
/// - `bounds_in_root`, `visible_bounds_in_root`, `parent_clip_bounds_in_root`, and `scroll_viewport_bounds_in_root`: origin at the owning window's content area top-left corner (matching View::GetBoundsInRoot()).
/// - `screen_bounds` and `visible_screen_bounds`: origin at the primary display's top-left corner in virtual-desktop logical coordinates (matching Window::ClientToScreen()).
/// - `text` baselines and ink/layout rectangles: origin at this view's own top-left corner.
///
/// Clipping attribution:
/// - `clipped_by_parent`: trimmed by a non-scroll clipping ancestor (such as SetClipToBounds(true), Win32 parent HWND client bounds, or window content bounds).
/// - `clipped_by_scroll_viewport`: trimmed by one or more enclosing scroll viewports (including nested ScrollView containers).
/// - `clipped_by_self_overflow`: this view's own content (such as height-limited text or scrollable content) exceeds `actual_frame`.
///
/// Windows backend separation:
/// - `requested_backend` records the default backend active when the view was created; `actual_backend` records the backend actually backing the view. If WinUI 3 initialization failed and fell back to Win32/GDI, `backend_fell_back` is `true`, `actual_backend` is `ViewBackend::Native`, `backend_name` is `"Win32/GDI"`, and all diagnostics reflect the Win32/GDI path rather than WinUI 3.
class ViewDiagnostics {
  /// Creates a [ViewDiagnostics] value.
  const ViewDiagnostics({
    required this.valid,
    required this.mounted,
    required this.isVisible,
    required this.viewId,
    required this.requestedBackend,
    required this.actualBackend,
    required this.backendFellBack,
    required this.backendName,
    required this.hasWindowScaleFactor,
    required this.windowScaleFactor,
    required this.hasRequestedFrame,
    required this.requestedFrame,
    required this.hasActualFrame,
    required this.actualFrame,
    required this.hasBoundsInRoot,
    required this.boundsInRoot,
    required this.hasVisibleBounds,
    required this.visibleBoundsInRoot,
    required this.hasScreenBounds,
    required this.screenBounds,
    required this.hasVisibleScreenBounds,
    required this.visibleScreenBounds,
    required this.clippedByParent,
    required this.hasParentClipBounds,
    required this.parentClipBoundsInRoot,
    required this.insideScrollViewport,
    required this.scrollViewportDepth,
    required this.clippedByScrollViewport,
    required this.hasScrollViewportBounds,
    required this.scrollViewportBoundsInRoot,
    required this.hasContentOverflow,
    required this.clippedBySelfOverflow,
    required this.overflowsHorizontally,
    required this.overflowsVertically,
    required this.text,
  });

  /// True when the view currently wraps a live native object.
  final bool valid;

  /// True when the view is mounted inside a live window hierarchy (including inside scroll views).
  final bool mounted;

  /// True when this view and its ancestors in the window are visible.
  final bool isVisible;

  /// Unique identifier of the inspected view.
  final ViewId viewId;

  /// Backend requested when this view was created.
  final ViewBackend requestedBackend;

  /// Backend actually backing this view at runtime.
  final ViewBackend actualBackend;

  /// True when `requested_backend != actual_backend` (for example WinUI 3 fell back to Win32).
  final bool backendFellBack;

  /// Concrete native rendering path name: `"AppKit"`, `"Win32/GDI"`, `"WinUI3"`, `"GTK4"`, `"GTK3"`, `"ArkUI"`, or `"Unsupported"`.
  final String? backendName;

  /// True when `window_scale_factor` was read from the owning window.
  final bool hasWindowScaleFactor;

  /// Backing display scale factor of the owning window (e.g. 2.0 on Retina, 1.5 at 150% DPI; 0.0 if unmounted).
  final double windowScaleFactor;

  /// True when `requested_frame` is known (from SetFrame(), Row/Column layout, or root content size).
  final bool hasRequestedFrame;

  /// Last requested frame in parent-local logical points (parent top-left origin, y down).
  final Rectangle requestedFrame;

  /// True when `actual_frame` was read from the native view.
  final bool hasActualFrame;

  /// Actual placed frame in parent-local logical points (parent top-left origin, y down).
  final Rectangle actualFrame;

  /// True when `bounds_in_root` was resolved relative to the root view.
  final bool hasBoundsInRoot;

  /// Actual drawn bounds in window content-root logical points (root top-left origin, y down).
  final Rectangle boundsInRoot;

  /// True when `visible_bounds_in_root` was computed.
  final bool hasVisibleBounds;

  /// Visible portion of `bounds_in_root` after parent and scroll viewport clipping (root top-left origin, y down).
  final Rectangle visibleBoundsInRoot;

  /// True when `screen_bounds` was mapped via the owning window.
  final bool hasScreenBounds;

  /// Actual drawn bounds in virtual-desktop screen logical coordinates (primary display top-left, y down).
  final Rectangle screenBounds;

  /// True when `visible_screen_bounds` was mapped via the owning window.
  final bool hasVisibleScreenBounds;

  /// Visible region in virtual-desktop screen logical coordinates (primary display top-left, y down).
  final Rectangle visibleScreenBounds;

  /// True when a non-scroll clipping ancestor or the window content area trims `bounds_in_root`.
  final bool clippedByParent;

  /// True when `parent_clip_bounds_in_root` is populated.
  final bool hasParentClipBounds;

  /// Intersection of enclosing non-scroll clipping ancestors in root logical points.
  final Rectangle parentClipBoundsInRoot;

  /// True when this view lies inside one or more scroll viewports.
  final bool insideScrollViewport;

  /// Number of enclosing scroll viewports (for example 2 inside nested ScrollViews).
  final int scrollViewportDepth;

  /// True when enclosing scroll viewport(s) trim `bounds_in_root`.
  final bool clippedByScrollViewport;

  /// True when `scroll_viewport_bounds_in_root` is populated.
  final bool hasScrollViewportBounds;

  /// Intersection of all enclosing scroll viewports in root logical points.
  final Rectangle scrollViewportBoundsInRoot;

  /// True when self content overflow could be evaluated for this view.
  final bool hasContentOverflow;

  /// True when this view's own content overflows its own `actual_frame` horizontally or vertically.
  final bool clippedBySelfOverflow;

  /// True when this view's own content exceeds `actual_frame.width`.
  final bool overflowsHorizontally;

  /// True when this view's own content exceeds `actual_frame.height`.
  final bool overflowsVertically;

  /// Runtime text layout and resolved font diagnostics (populated for text controls).
  final ViewTextDiagnostics text;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ViewDiagnostics &&
          other.valid == valid &&
          other.mounted == mounted &&
          other.isVisible == isVisible &&
          other.viewId == viewId &&
          other.requestedBackend == requestedBackend &&
          other.actualBackend == actualBackend &&
          other.backendFellBack == backendFellBack &&
          other.backendName == backendName &&
          other.hasWindowScaleFactor == hasWindowScaleFactor &&
          other.windowScaleFactor == windowScaleFactor &&
          other.hasRequestedFrame == hasRequestedFrame &&
          other.requestedFrame == requestedFrame &&
          other.hasActualFrame == hasActualFrame &&
          other.actualFrame == actualFrame &&
          other.hasBoundsInRoot == hasBoundsInRoot &&
          other.boundsInRoot == boundsInRoot &&
          other.hasVisibleBounds == hasVisibleBounds &&
          other.visibleBoundsInRoot == visibleBoundsInRoot &&
          other.hasScreenBounds == hasScreenBounds &&
          other.screenBounds == screenBounds &&
          other.hasVisibleScreenBounds == hasVisibleScreenBounds &&
          other.visibleScreenBounds == visibleScreenBounds &&
          other.clippedByParent == clippedByParent &&
          other.hasParentClipBounds == hasParentClipBounds &&
          other.parentClipBoundsInRoot == parentClipBoundsInRoot &&
          other.insideScrollViewport == insideScrollViewport &&
          other.scrollViewportDepth == scrollViewportDepth &&
          other.clippedByScrollViewport == clippedByScrollViewport &&
          other.hasScrollViewportBounds == hasScrollViewportBounds &&
          other.scrollViewportBoundsInRoot == scrollViewportBoundsInRoot &&
          other.hasContentOverflow == hasContentOverflow &&
          other.clippedBySelfOverflow == clippedBySelfOverflow &&
          other.overflowsHorizontally == overflowsHorizontally &&
          other.overflowsVertically == overflowsVertically &&
          other.text == text);

  @override
  int get hashCode => Object.hashAll([
    valid,
    mounted,
    isVisible,
    viewId,
    requestedBackend,
    actualBackend,
    backendFellBack,
    backendName,
    hasWindowScaleFactor,
    windowScaleFactor,
    hasRequestedFrame,
    requestedFrame,
    hasActualFrame,
    actualFrame,
    hasBoundsInRoot,
    boundsInRoot,
    hasVisibleBounds,
    visibleBoundsInRoot,
    hasScreenBounds,
    screenBounds,
    hasVisibleScreenBounds,
    visibleScreenBounds,
    clippedByParent,
    hasParentClipBounds,
    parentClipBoundsInRoot,
    insideScrollViewport,
    scrollViewportDepth,
    clippedByScrollViewport,
    hasScrollViewportBounds,
    scrollViewportBoundsInRoot,
    hasContentOverflow,
    clippedBySelfOverflow,
    overflowsHorizontally,
    overflowsVertically,
    text,
  ]);

  @override
  String toString() =>
      'ViewDiagnostics(valid: $valid, mounted: $mounted, isVisible: $isVisible, viewId: $viewId, requestedBackend: $requestedBackend, actualBackend: $actualBackend, backendFellBack: $backendFellBack, backendName: $backendName, hasWindowScaleFactor: $hasWindowScaleFactor, windowScaleFactor: $windowScaleFactor, hasRequestedFrame: $hasRequestedFrame, requestedFrame: $requestedFrame, hasActualFrame: $hasActualFrame, actualFrame: $actualFrame, hasBoundsInRoot: $hasBoundsInRoot, boundsInRoot: $boundsInRoot, hasVisibleBounds: $hasVisibleBounds, visibleBoundsInRoot: $visibleBoundsInRoot, hasScreenBounds: $hasScreenBounds, screenBounds: $screenBounds, hasVisibleScreenBounds: $hasVisibleScreenBounds, visibleScreenBounds: $visibleScreenBounds, clippedByParent: $clippedByParent, hasParentClipBounds: $hasParentClipBounds, parentClipBoundsInRoot: $parentClipBoundsInRoot, insideScrollViewport: $insideScrollViewport, scrollViewportDepth: $scrollViewportDepth, clippedByScrollViewport: $clippedByScrollViewport, hasScrollViewportBounds: $hasScrollViewportBounds, scrollViewportBoundsInRoot: $scrollViewportBoundsInRoot, hasContentOverflow: $hasContentOverflow, clippedBySelfOverflow: $clippedBySelfOverflow, overflowsHorizontally: $overflowsHorizontally, overflowsVertically: $overflowsVertically, text: $text)';

  /// Reads a [ViewDiagnostics] from its native C form.
  factory ViewDiagnostics.fromNative(c.native_view_diagnostics_t raw) =>
      ViewDiagnostics(
        valid: raw.valid,
        mounted: raw.mounted,
        isVisible: raw.is_visible,
        viewId: raw.view_id,
        requestedBackend: ViewBackend.fromValue(raw.requested_backendAsInt),
        actualBackend: ViewBackend.fromValue(raw.actual_backendAsInt),
        backendFellBack: raw.backend_fell_back,
        backendName: NativeFfi.fromCString(raw.backend_name),
        hasWindowScaleFactor: raw.has_window_scale_factor,
        windowScaleFactor: raw.window_scale_factor,
        hasRequestedFrame: raw.has_requested_frame,
        requestedFrame: Rectangle.fromNative(raw.requested_frame),
        hasActualFrame: raw.has_actual_frame,
        actualFrame: Rectangle.fromNative(raw.actual_frame),
        hasBoundsInRoot: raw.has_bounds_in_root,
        boundsInRoot: Rectangle.fromNative(raw.bounds_in_root),
        hasVisibleBounds: raw.has_visible_bounds,
        visibleBoundsInRoot: Rectangle.fromNative(raw.visible_bounds_in_root),
        hasScreenBounds: raw.has_screen_bounds,
        screenBounds: Rectangle.fromNative(raw.screen_bounds),
        hasVisibleScreenBounds: raw.has_visible_screen_bounds,
        visibleScreenBounds: Rectangle.fromNative(raw.visible_screen_bounds),
        clippedByParent: raw.clipped_by_parent,
        hasParentClipBounds: raw.has_parent_clip_bounds,
        parentClipBoundsInRoot: Rectangle.fromNative(
          raw.parent_clip_bounds_in_root,
        ),
        insideScrollViewport: raw.inside_scroll_viewport,
        scrollViewportDepth: raw.scroll_viewport_depth,
        clippedByScrollViewport: raw.clipped_by_scroll_viewport,
        hasScrollViewportBounds: raw.has_scroll_viewport_bounds,
        scrollViewportBoundsInRoot: Rectangle.fromNative(
          raw.scroll_viewport_bounds_in_root,
        ),
        hasContentOverflow: raw.has_content_overflow,
        clippedBySelfOverflow: raw.clipped_by_self_overflow,
        overflowsHorizontally: raw.overflows_horizontally,
        overflowsVertically: raw.overflows_vertically,
        text: ViewTextDiagnostics.fromNative(raw.text),
      );

  /// Allocates the C form; free it with [freeNative].
  ffi.Pointer<c.native_view_diagnostics_t> allocNative() {
    final pointer = pkg_ffi.calloc<c.native_view_diagnostics_t>();
    pointer.ref.valid = valid;
    pointer.ref.mounted = mounted;
    pointer.ref.is_visible = isVisible;
    pointer.ref.view_id = viewId;
    pointer.ref.requested_backendAsInt = requestedBackend.value;
    pointer.ref.actual_backendAsInt = actualBackend.value;
    pointer.ref.backend_fell_back = backendFellBack;
    pointer.ref.backend_name = backendName == null
        ? ffi.nullptr
        : backendName!.toNativeUtf8().cast<ffi.Char>();
    pointer.ref.has_window_scale_factor = hasWindowScaleFactor;
    pointer.ref.window_scale_factor = windowScaleFactor;
    pointer.ref.has_requested_frame = hasRequestedFrame;
    final requestedFramePointer = requestedFrame.allocNative();
    pointer.ref.requested_frame = requestedFramePointer.ref;
    pkg_ffi.calloc.free(requestedFramePointer);
    pointer.ref.has_actual_frame = hasActualFrame;
    final actualFramePointer = actualFrame.allocNative();
    pointer.ref.actual_frame = actualFramePointer.ref;
    pkg_ffi.calloc.free(actualFramePointer);
    pointer.ref.has_bounds_in_root = hasBoundsInRoot;
    final boundsInRootPointer = boundsInRoot.allocNative();
    pointer.ref.bounds_in_root = boundsInRootPointer.ref;
    pkg_ffi.calloc.free(boundsInRootPointer);
    pointer.ref.has_visible_bounds = hasVisibleBounds;
    final visibleBoundsInRootPointer = visibleBoundsInRoot.allocNative();
    pointer.ref.visible_bounds_in_root = visibleBoundsInRootPointer.ref;
    pkg_ffi.calloc.free(visibleBoundsInRootPointer);
    pointer.ref.has_screen_bounds = hasScreenBounds;
    final screenBoundsPointer = screenBounds.allocNative();
    pointer.ref.screen_bounds = screenBoundsPointer.ref;
    pkg_ffi.calloc.free(screenBoundsPointer);
    pointer.ref.has_visible_screen_bounds = hasVisibleScreenBounds;
    final visibleScreenBoundsPointer = visibleScreenBounds.allocNative();
    pointer.ref.visible_screen_bounds = visibleScreenBoundsPointer.ref;
    pkg_ffi.calloc.free(visibleScreenBoundsPointer);
    pointer.ref.clipped_by_parent = clippedByParent;
    pointer.ref.has_parent_clip_bounds = hasParentClipBounds;
    final parentClipBoundsInRootPointer = parentClipBoundsInRoot.allocNative();
    pointer.ref.parent_clip_bounds_in_root = parentClipBoundsInRootPointer.ref;
    pkg_ffi.calloc.free(parentClipBoundsInRootPointer);
    pointer.ref.inside_scroll_viewport = insideScrollViewport;
    pointer.ref.scroll_viewport_depth = scrollViewportDepth;
    pointer.ref.clipped_by_scroll_viewport = clippedByScrollViewport;
    pointer.ref.has_scroll_viewport_bounds = hasScrollViewportBounds;
    final scrollViewportBoundsInRootPointer = scrollViewportBoundsInRoot
        .allocNative();
    pointer.ref.scroll_viewport_bounds_in_root =
        scrollViewportBoundsInRootPointer.ref;
    pkg_ffi.calloc.free(scrollViewportBoundsInRootPointer);
    pointer.ref.has_content_overflow = hasContentOverflow;
    pointer.ref.clipped_by_self_overflow = clippedBySelfOverflow;
    pointer.ref.overflows_horizontally = overflowsHorizontally;
    pointer.ref.overflows_vertically = overflowsVertically;
    final textPointer = text.allocNative();
    pointer.ref.text = textPointer.ref;
    pkg_ffi.calloc.free(textPointer);
    return pointer;
  }

  /// Frees a native C struct previously allocated by [allocNative].
  static void freeNative(ffi.Pointer<c.native_view_diagnostics_t> pointer) {
    if (pointer.ref.backend_name != ffi.nullptr) {
      pkg_ffi.calloc.free(pointer.ref.backend_name);
    }
    pkg_ffi.calloc.free(pointer);
  }
}

/// Style and scalar content inputs for View::MeasureControl().
///
/// Units:
/// - `font_size` is in logical points (pt on macOS, DIPs at 96 DPI on Windows, logical pixels on Linux), matching TextMeasureOptions and FontMetricsOptions.
/// - Non-positive `font_size` or `font_weight` selects the native control's platform default font size or weight under the active theme and settings.
class ControlMeasureOptions {
  /// Creates a [ControlMeasureOptions] value.
  const ControlMeasureOptions({
    required this.kind,
    required this.text,
    required this.fontFamily,
    required this.fontSize,
    required this.fontWeight,
    required this.italic,
    required this.checked,
    required this.selectedIndex,
  });

  /// Which native control kind to measure (Button, Checkbox, or Picker).
  final ControlKind kind;

  /// UTF-8 title for Button or label text for Checkbox. Ignored for Picker, whose selectable option titles are passed via the `items` parameter of View::MeasureControl().
  final String? text;

  /// Font family name; empty string, "system-ui", or "sans-serif" selects the platform default UI font; "monospace" or "ui-monospace" selects the system monospace font; "serif" or "ui-serif" selects the serif font.
  final String? fontFamily;

  /// Font size in logical points; values &lt;= 0 use the control's platform default.
  final double fontSize;

  /// Numeric font weight (100-900); values &lt;= 0 use the control's platform default.
  final int fontWeight;

  /// Whether italic or oblique slant is applied.
  final bool italic;

  /// Checked state for Checkbox (ignored for Button and Picker).
  final bool checked;

  /// Zero-based selected option index for Picker, or -1 for no selection. Out-of-range indices are normalized to -1. Ignored for Button and Checkbox.
  final int selectedIndex;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ControlMeasureOptions &&
          other.kind == kind &&
          other.text == text &&
          other.fontFamily == fontFamily &&
          other.fontSize == fontSize &&
          other.fontWeight == fontWeight &&
          other.italic == italic &&
          other.checked == checked &&
          other.selectedIndex == selectedIndex);

  @override
  int get hashCode => Object.hash(
    kind,
    text,
    fontFamily,
    fontSize,
    fontWeight,
    italic,
    checked,
    selectedIndex,
  );

  @override
  String toString() =>
      'ControlMeasureOptions(kind: $kind, text: $text, fontFamily: $fontFamily, fontSize: $fontSize, fontWeight: $fontWeight, italic: $italic, checked: $checked, selectedIndex: $selectedIndex)';

  /// Reads a [ControlMeasureOptions] from its native C form.
  factory ControlMeasureOptions.fromNative(
    c.native_control_measure_options_t raw,
  ) => ControlMeasureOptions(
    kind: ControlKind.fromValue(raw.kindAsInt),
    text: NativeFfi.fromCString(raw.text),
    fontFamily: NativeFfi.fromCString(raw.font_family),
    fontSize: raw.font_size,
    fontWeight: raw.font_weight,
    italic: raw.italic,
    checked: raw.checked,
    selectedIndex: raw.selected_index,
  );

  /// Allocates the C form; free it with [freeNative].
  ffi.Pointer<c.native_control_measure_options_t> allocNative() {
    final pointer = pkg_ffi.calloc<c.native_control_measure_options_t>();
    pointer.ref.kindAsInt = kind.value;
    pointer.ref.text = text == null
        ? ffi.nullptr
        : text!.toNativeUtf8().cast<ffi.Char>();
    pointer.ref.font_family = fontFamily == null
        ? ffi.nullptr
        : fontFamily!.toNativeUtf8().cast<ffi.Char>();
    pointer.ref.font_size = fontSize;
    pointer.ref.font_weight = fontWeight;
    pointer.ref.italic = italic;
    pointer.ref.checked = checked;
    pointer.ref.selected_index = selectedIndex;
    return pointer;
  }

  /// Frees a native C struct previously allocated by [allocNative].
  static void freeNative(
    ffi.Pointer<c.native_control_measure_options_t> pointer,
  ) {
    if (pointer.ref.text != ffi.nullptr) {
      pkg_ffi.calloc.free(pointer.ref.text);
    }
    if (pointer.ref.font_family != ffi.nullptr) {
      pkg_ffi.calloc.free(pointer.ref.font_family);
    }
    pkg_ffi.calloc.free(pointer);
  }
}

/// Native sizing metrics for a control, returned by View::MeasureControl().
///
/// Units and coordinate space:
/// - All dimensions (`natural_size`, `minimum_size`, `content_insets`, and `baseline_from_top`) are in logical points (pt on macOS, DIPs at 96 DPI on Windows, logical pixels on Linux).
/// - Reference origin is the top-left corner `(0, 0)` of the control's outer frame, with x growing rightward and y growing downward (matching View::GetFrame() and View::GetIntrinsicSize()).
/// - `content_insets` reports the distances from the control's outer frame edges (`top`, `right`, `bottom`, `left`) to its inner content/title region as reported by the active native control/theme.
/// - `baseline_from_top` reports the vertical distance from the control's outer frame top edge (`y = 0`) down to its primary text baseline.
///
/// Unavailable metric semantics:
/// - When the current platform or backend cannot natively measure the requested control, `valid` is `false`, `natural_size` and `minimum_size` are `{0, 0}`, `has_minimum_size`, `has_content_insets`, and `has_baseline` are `false`, `content_insets` is `{0, 0, 0, 0}`, and `baseline_from_top` is `-1.0`.
/// - When `valid` is `true` (`natural_size` was natively measured), individual sub-metrics that the backend cannot natively query report their matching `has_*` flag as `false` along with deterministic sentinel values: `minimum_size = {0, 0}`, `content_insets = {0, 0, 0, 0}`, `baseline_from_top = -1.0`.
///
/// Backend rounding rules:
/// - macOS (AppKit): fractional or integer logical points as returned directly by `NSView.intrinsicContentSize` + `alignmentRectInsets` and `NSCell`.
/// - Windows Win32 (`ViewBackend::Native`): physical device pixels returned by `BCM_GETIDEALSIZE` / GDI / `uxtheme` divided by the window DPI scale factor (`scale_factor`, rounded to physical pixels by Win32).
/// - Windows WinUI 3 (`ViewBackend::WinUI3`): XAML effective pixels (DIPs) returned by WinUI 3 Fluent layout (`DesiredSize` / `VisualTreeHelper` / `TextBlock.BaselineOffset`), independent of Win32/GDI metrics.
/// - Linux (GTK 4 / GTK 3): integer logical pixels returned directly by `gtk_widget_measure` / `gtk_widget_get_preferred_*` and CSS box metrics.
class ControlMeasureResult {
  /// Creates a [ControlMeasureResult] value.
  const ControlMeasureResult({
    required this.valid,
    required this.backend,
    required this.naturalSize,
    required this.hasMinimumSize,
    required this.minimumSize,
    required this.hasContentInsets,
    required this.contentInsets,
    required this.hasBaseline,
    required this.baselineFromTop,
    required this.scaleFactor,
  });

  /// Whether native control measurement succeeded (`natural_size` is valid).
  final bool valid;

  /// Actual view backend that produced this measurement (Native or WinUI3).
  final ViewBackend backend;

  /// Natural outer frame size in logical points, matching View::GetIntrinsicSize().
  final Size naturalSize;

  /// True when the backend natively provides `minimum_size`; false otherwise.
  final bool hasMinimumSize;

  /// Minimum outer frame size in logical points, or `{0, 0}` when unavailable.
  final Size minimumSize;

  /// True when the backend natively provides `content_insets`; false otherwise.
  final bool hasContentInsets;

  /// Outer-frame-to-content distances (`top`, `right`, `bottom`, `left`) in logical points, or `{0, 0, 0, 0}` when unavailable.
  final EdgeInsets contentInsets;

  /// True when the backend natively provides `baseline_from_top`; false otherwise.
  final bool hasBaseline;

  /// Primary text baseline offset from the outer frame top edge (`y = 0`) in logical points, or `-1.0` when unavailable.
  final double baselineFromTop;

  /// Effective display/window backing scale factor (&gt; 0) used during measurement.
  final double scaleFactor;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ControlMeasureResult &&
          other.valid == valid &&
          other.backend == backend &&
          other.naturalSize == naturalSize &&
          other.hasMinimumSize == hasMinimumSize &&
          other.minimumSize == minimumSize &&
          other.hasContentInsets == hasContentInsets &&
          other.contentInsets == contentInsets &&
          other.hasBaseline == hasBaseline &&
          other.baselineFromTop == baselineFromTop &&
          other.scaleFactor == scaleFactor);

  @override
  int get hashCode => Object.hash(
    valid,
    backend,
    naturalSize,
    hasMinimumSize,
    minimumSize,
    hasContentInsets,
    contentInsets,
    hasBaseline,
    baselineFromTop,
    scaleFactor,
  );

  @override
  String toString() =>
      'ControlMeasureResult(valid: $valid, backend: $backend, naturalSize: $naturalSize, hasMinimumSize: $hasMinimumSize, minimumSize: $minimumSize, hasContentInsets: $hasContentInsets, contentInsets: $contentInsets, hasBaseline: $hasBaseline, baselineFromTop: $baselineFromTop, scaleFactor: $scaleFactor)';

  /// Reads a [ControlMeasureResult] from its native C form.
  factory ControlMeasureResult.fromNative(
    c.native_control_measure_result_t raw,
  ) => ControlMeasureResult(
    valid: raw.valid,
    backend: ViewBackend.fromValue(raw.backendAsInt),
    naturalSize: Size.fromNative(raw.natural_size),
    hasMinimumSize: raw.has_minimum_size,
    minimumSize: Size.fromNative(raw.minimum_size),
    hasContentInsets: raw.has_content_insets,
    contentInsets: EdgeInsets.fromNative(raw.content_insets),
    hasBaseline: raw.has_baseline,
    baselineFromTop: raw.baseline_from_top,
    scaleFactor: raw.scale_factor,
  );

  /// Allocates the C form; free it with [freeNative].
  ffi.Pointer<c.native_control_measure_result_t> allocNative() {
    final pointer = pkg_ffi.calloc<c.native_control_measure_result_t>();
    pointer.ref.valid = valid;
    pointer.ref.backendAsInt = backend.value;
    final naturalSizePointer = naturalSize.allocNative();
    pointer.ref.natural_size = naturalSizePointer.ref;
    pkg_ffi.calloc.free(naturalSizePointer);
    pointer.ref.has_minimum_size = hasMinimumSize;
    final minimumSizePointer = minimumSize.allocNative();
    pointer.ref.minimum_size = minimumSizePointer.ref;
    pkg_ffi.calloc.free(minimumSizePointer);
    pointer.ref.has_content_insets = hasContentInsets;
    final contentInsetsPointer = contentInsets.allocNative();
    pointer.ref.content_insets = contentInsetsPointer.ref;
    pkg_ffi.calloc.free(contentInsetsPointer);
    pointer.ref.has_baseline = hasBaseline;
    pointer.ref.baseline_from_top = baselineFromTop;
    pointer.ref.scale_factor = scaleFactor;
    return pointer;
  }

  /// Frees a native C struct previously allocated by [allocNative].
  static void freeNative(
    ffi.Pointer<c.native_control_measure_result_t> pointer,
  ) {
    pkg_ffi.calloc.free(pointer);
  }
}

/// Snapshot of a view or control's presented interaction and control states.
///
/// Returned by View::GetInteractionState() and delivered by ViewInteractionStateChangedEvent without synthesizing input or mutating the underlying native control.
///
/// Control focus (`focused`) and window focus (`window_focused`) are reported separately:
/// - `focused` indicates whether this control currently holds control-level keyboard focus within its window (first responder / focus widget). On macOS AppKit and Linux GTK, a control can remain its window's focused control while `window_focused` is `ViewStateValue::Inactive`. On Windows Win32 and WinUI 3, deactivating the window clears control focus.
/// - `window_focused` indicates whether the window hosting this view is currently active/key (`ViewStateValue::Inactive` when detached).
///
/// Applicability by control kind on supported desktop backends:
/// - Button: `hovered`, `pressed`, `disabled`, `focused`, `window_focused`; `checked` and `selected` are `ViewStateValue::NotApplicable`.
/// - Checkbox: `hovered`, `pressed`, `disabled`, `focused`, `window_focused`, `checked`; `selected` is `ViewStateValue::NotApplicable`.
/// - Toggle: `hovered`, `pressed`, `disabled`, `focused`, `window_focused`, `checked`; `selected` is `ViewStateValue::NotApplicable`.
/// - Picker: `hovered`, `pressed` (`ViewStateValue::Unsupported` on classic Win32), `disabled`, `focused`, `window_focused`, `selected`; `checked` is `ViewStateValue::NotApplicable`.
class ViewInteractionState {
  /// Creates a [ViewInteractionState] value.
  const ViewInteractionState({
    required this.hovered,
    required this.pressed,
    required this.disabled,
    required this.focused,
    required this.windowFocused,
    required this.checked,
    required this.selected,
  });

  /// Whether the pointer is currently hovering over this view or control.
  final ViewStateValue hovered;

  /// Whether this control is currently pressed or armed by pointer or keyboard input.
  final ViewStateValue pressed;

  /// Whether this view or control is currently disabled (not accepting input).
  final ViewStateValue disabled;

  /// Whether this control holds control-level keyboard focus within its window.
  final ViewStateValue focused;

  /// Whether the window hosting this view is currently the active or key window.
  final ViewStateValue windowFocused;

  /// Whether a checkable control (Checkbox, Toggle) is currently checked or on.
  final ViewStateValue checked;

  /// Whether a selection control (Picker) currently has a selected item (selected index &gt;= 0).
  final ViewStateValue selected;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ViewInteractionState &&
          other.hovered == hovered &&
          other.pressed == pressed &&
          other.disabled == disabled &&
          other.focused == focused &&
          other.windowFocused == windowFocused &&
          other.checked == checked &&
          other.selected == selected);

  @override
  int get hashCode => Object.hash(
    hovered,
    pressed,
    disabled,
    focused,
    windowFocused,
    checked,
    selected,
  );

  @override
  String toString() =>
      'ViewInteractionState(hovered: $hovered, pressed: $pressed, disabled: $disabled, focused: $focused, windowFocused: $windowFocused, checked: $checked, selected: $selected)';

  /// Reads a [ViewInteractionState] from its native C form.
  factory ViewInteractionState.fromNative(
    c.native_view_interaction_state_t raw,
  ) => ViewInteractionState(
    hovered: ViewStateValue.fromValue(raw.hoveredAsInt),
    pressed: ViewStateValue.fromValue(raw.pressedAsInt),
    disabled: ViewStateValue.fromValue(raw.disabledAsInt),
    focused: ViewStateValue.fromValue(raw.focusedAsInt),
    windowFocused: ViewStateValue.fromValue(raw.window_focusedAsInt),
    checked: ViewStateValue.fromValue(raw.checkedAsInt),
    selected: ViewStateValue.fromValue(raw.selectedAsInt),
  );

  /// Allocates the C form; free it with [freeNative].
  ffi.Pointer<c.native_view_interaction_state_t> allocNative() {
    final pointer = pkg_ffi.calloc<c.native_view_interaction_state_t>();
    pointer.ref.hoveredAsInt = hovered.value;
    pointer.ref.pressedAsInt = pressed.value;
    pointer.ref.disabledAsInt = disabled.value;
    pointer.ref.focusedAsInt = focused.value;
    pointer.ref.window_focusedAsInt = windowFocused.value;
    pointer.ref.checkedAsInt = checked.value;
    pointer.ref.selectedAsInt = selected.value;
    return pointer;
  }

  /// Frees a native C struct previously allocated by [allocNative].
  static void freeNative(
    ffi.Pointer<c.native_view_interaction_state_t> pointer,
  ) {
    pkg_ffi.calloc.free(pointer);
  }
}

/// Base class for every view event. Carries the id of the view it concerns.
sealed class ViewEvent {
  /// Creates a [ViewEvent].
  const ViewEvent();

  ViewId get viewId;

  /// Reads the event out of its C form. Returns null for a variant this
  /// binding does not know about.
  static ViewEvent? fromNative(c.native_view_event_t raw) {
    if (raw.typeAsInt ==
        c.native_view_event_type_t.NATIVE_VIEW_EVENT_TYPE_FOCUSED.value) {
      return ViewFocusedEvent(viewId: raw.view_id);
    }
    if (raw.typeAsInt ==
        c.native_view_event_type_t.NATIVE_VIEW_EVENT_TYPE_BLURRED.value) {
      return ViewBlurredEvent(viewId: raw.view_id);
    }
    if (raw.typeAsInt ==
        c
            .native_view_event_type_t
            .NATIVE_VIEW_EVENT_TYPE_INTERACTION_STATE_CHANGED
            .value) {
      return ViewInteractionStateChangedEvent(
        viewId: raw.view_id,
        state: ViewInteractionState.fromNative(
          raw.data.interaction_state_changed.state,
        ),
      );
    }
    if (raw.typeAsInt ==
        c
            .native_view_event_type_t
            .NATIVE_VIEW_EVENT_TYPE_BUTTON_CLICKED
            .value) {
      return ButtonClickedEvent(viewId: raw.view_id);
    }
    if (raw.typeAsInt ==
        c
            .native_view_event_type_t
            .NATIVE_VIEW_EVENT_TYPE_TEXT_FIELD_CHANGED
            .value) {
      return TextFieldChangedEvent(
        viewId: raw.view_id,
        text: NativeFfi.fromCString(raw.data.text_field_changed.text),
      );
    }
    if (raw.typeAsInt ==
        c
            .native_view_event_type_t
            .NATIVE_VIEW_EVENT_TYPE_TEXT_FIELD_SUBMITTED
            .value) {
      return TextFieldSubmittedEvent(viewId: raw.view_id);
    }
    if (raw.typeAsInt ==
        c.native_view_event_type_t.NATIVE_VIEW_EVENT_TYPE_UPDATING.value) {
      return ViewUpdatingEvent(viewId: raw.view_id);
    }
    if (raw.typeAsInt ==
        c.native_view_event_type_t.NATIVE_VIEW_EVENT_TYPE_RESIZED.value) {
      return ViewResizedEvent(
        viewId: raw.view_id,
        newSize: Size.fromNative(raw.data.resized.new_size),
      );
    }
    if (raw.typeAsInt ==
        c.native_view_event_type_t.NATIVE_VIEW_EVENT_TYPE_POINTER.value) {
      return ViewPointerEvent(
        viewId: raw.view_id,
        kind: ViewPointerEventKind.fromValue(raw.data.pointer.kindAsInt),
        rootX: raw.data.pointer.root_x,
        rootY: raw.data.pointer.root_y,
        modifiers: raw.data.pointer.modifiers,
        clickCount: raw.data.pointer.click_count,
      );
    }
    if (raw.typeAsInt ==
        c.native_view_event_type_t.NATIVE_VIEW_EVENT_TYPE_SCROLL.value) {
      return ViewScrollEvent(
        viewId: raw.view_id,
        rootX: raw.data.scroll.root_x,
        rootY: raw.data.scroll.root_y,
        deltaX: raw.data.scroll.delta_x,
        deltaY: raw.data.scroll.delta_y,
        modifiers: raw.data.scroll.modifiers,
      );
    }
    if (raw.typeAsInt ==
        c.native_view_event_type_t.NATIVE_VIEW_EVENT_TYPE_KEY.value) {
      return ViewKeyEvent(
        viewId: raw.view_id,
        keyCode: raw.data.key.key_code,
        keyDown: raw.data.key.key_down,
        modifiers: raw.data.key.modifiers,
        characters: NativeFfi.fromCString(raw.data.key.characters),
        request: EventRequest.borrowed(raw.data.key.request),
      );
    }
    if (raw.typeAsInt ==
        c
            .native_view_event_type_t
            .NATIVE_VIEW_EVENT_TYPE_TEXT_VIEW_CHANGED
            .value) {
      return TextViewChangedEvent(
        viewId: raw.view_id,
        text: NativeFfi.fromCString(raw.data.text_view_changed.text),
      );
    }
    if (raw.typeAsInt ==
        c
            .native_view_event_type_t
            .NATIVE_VIEW_EVENT_TYPE_TEXT_VIEW_SUBMITTED
            .value) {
      return TextViewSubmittedEvent(viewId: raw.view_id);
    }
    if (raw.typeAsInt ==
        c
            .native_view_event_type_t
            .NATIVE_VIEW_EVENT_TYPE_TEXT_VIEW_CONTENT_HEIGHT_CHANGED
            .value) {
      return TextViewContentHeightChangedEvent(
        viewId: raw.view_id,
        contentHeight: raw.data.text_view_content_height_changed.content_height,
      );
    }
    if (raw.typeAsInt ==
        c
            .native_view_event_type_t
            .NATIVE_VIEW_EVENT_TYPE_TEXT_VIEW_PASTE_REQUESTED
            .value) {
      return TextViewPasteRequestedEvent(
        viewId: raw.view_id,
        request: EventRequest.borrowed(
          raw.data.text_view_paste_requested.request,
        ),
      );
    }
    if (raw.typeAsInt ==
        c
            .native_view_event_type_t
            .NATIVE_VIEW_EVENT_TYPE_FRAME_NOTIFICATION
            .value) {
      return ViewFrameNotificationEvent(
        viewId: raw.view_id,
        updateId: raw.data.frame_notification.update_id,
        presentedUpdateId: raw.data.frame_notification.presented_update_id,
        backend: ViewBackend.fromValue(
          raw.data.frame_notification.backendAsInt,
        ),
        requestedStage: ViewFrameStage.fromValue(
          raw.data.frame_notification.requested_stageAsInt,
        ),
        reachedStage: ViewFrameStage.fromValue(
          raw.data.frame_notification.reached_stageAsInt,
        ),
        status: ViewFrameNotificationStatus.fromValue(
          raw.data.frame_notification.statusAsInt,
        ),
      );
    }
    if (raw.typeAsInt ==
        c.native_view_event_type_t.NATIVE_VIEW_EVENT_TYPE_MOUSE_ENTERED.value) {
      return ViewMouseEnteredEvent(viewId: raw.view_id);
    }
    if (raw.typeAsInt ==
        c.native_view_event_type_t.NATIVE_VIEW_EVENT_TYPE_MOUSE_EXITED.value) {
      return ViewMouseExitedEvent(viewId: raw.view_id);
    }
    return null;
  }
}

/// A focusable view gained keyboard focus (control-level focus).
///
/// Distinct from application activation (`ApplicationActivatedEvent`) and top-level window focus (`WindowFocusedEvent`). On Windows, Classic Win32 controls (`ViewBackend::Native`) emit this from native child HWND focus (`EN_SETFOCUS` / `WM_SETFOCUS`) while WinUI 3 controls (`ViewBackend::WinUI3`) emit it from XAML `GotFocus` within their own window's `XamlRoot`.
///
/// **Note:** Platform availability:
/// - macOS: ✅ Fully supported - AppKit first-responder focus notifications.
/// - Windows: ✅ Fully supported - Independently tracked per Win32 and WinUI 3 backend.
/// - Linux: ✅ Fully supported - GTK focus-in / `has-focus` notifications.
/// - Android: ❌ Not applicable - Views are unsupported.
/// - iOS: ❌ Not applicable - Views are unsupported.
/// - OpenHarmony: ✅ Supported - ArkUI focus events.
final class ViewFocusedEvent extends ViewEvent {
  /// Creates a [ViewFocusedEvent].
  const ViewFocusedEvent({required this.viewId});

  @override
  final ViewId viewId;
}

/// A focusable view lost keyboard focus (control-level blur).
///
/// Distinct from application deactivation (`ApplicationDeactivatedEvent`) and top-level window blur (`WindowBlurredEvent`). Once transitions settle, `View::IsFocused()` returns false.
///
/// **See also:** ViewFocusedEvent for platform availability and Windows backend details.
final class ViewBlurredEvent extends ViewEvent {
  /// Creates a [ViewBlurredEvent].
  const ViewBlurredEvent({required this.viewId});

  @override
  final ViewId viewId;
}

/// A view or control's presented interaction state changed.
///
/// Emitted when any field of View::GetInteractionState() changes while listeners are attached to the view, including hover enter/leave, press down/drag-out/release/cancel, enable/disable, control focus and window focus transitions, and user or programmatic changes to checked or selected state.
///
/// Observing this event does not synthesize input or alter control state. Removing all listeners tears down native observation hooks cleanly.
final class ViewInteractionStateChangedEvent extends ViewEvent {
  /// Creates a [ViewInteractionStateChangedEvent].
  const ViewInteractionStateChangedEvent({
    required this.viewId,
    required this.state,
  });

  @override
  final ViewId viewId;

  /// Gets the updated interaction state snapshot.
  final ViewInteractionState state;
}

/// A Button was activated by the mouse or the keyboard.
final class ButtonClickedEvent extends ViewEvent {
  /// Creates a [ButtonClickedEvent].
  const ButtonClickedEvent({required this.viewId});

  @override
  final ViewId viewId;
}

/// The text of a TextField changed through user input.
///
/// Not emitted for TextField::SetText().
final class TextFieldChangedEvent extends ViewEvent {
  /// Creates a [TextFieldChangedEvent].
  const TextFieldChangedEvent({required this.viewId, required this.text});

  @override
  final ViewId viewId;
  final String? text;
}

/// Enter was pressed in a single-line TextField.
final class TextFieldSubmittedEvent extends ViewEvent {
  /// Creates a [TextFieldSubmittedEvent].
  const TextFieldSubmittedEvent({required this.viewId});

  @override
  final ViewId viewId;
}

/// A requested view update is ready to publish on the owning UI thread.
///
/// Repeated RequestUpdate calls coalesce. Listeners publish their current state; a request made by a listener is delivered in a later update, never recursively.
final class ViewUpdatingEvent extends ViewEvent {
  /// Creates a [ViewUpdatingEvent].
  const ViewUpdatingEvent({required this.viewId});

  @override
  final ViewId viewId;
}

/// A view's frame size changed after native layout or allocation.
///
/// On a window's root view, emitted after any Row or Column subview layout pass triggered by the resize has completed, so listeners reading GetFrame() on subviews observe updated geometry.
final class ViewResizedEvent extends ViewEvent {
  /// Creates a [ViewResizedEvent].
  const ViewResizedEvent({required this.viewId, required this.newSize});

  @override
  final ViewId viewId;
  final Size newSize;
}

/// A raw pointer event reported in owning root-view coordinates.
///
/// Coordinates (`root_x`, `root_y`) are always in logical points relative to the owning window's content view top-left corner (never local to a moving child view). `modifiers` is a bitmask matching ModifierKey values. `click_count` is 1 for a single click, 2 for a double click, etc. on Down, SecondaryDown, and Up events, and 0 on Move, Enter, Leave, and Cancel.
final class ViewPointerEvent extends ViewEvent {
  /// Creates a [ViewPointerEvent].
  const ViewPointerEvent({
    required this.viewId,
    required this.kind,
    required this.rootX,
    required this.rootY,
    required this.modifiers,
    required this.clickCount,
  });

  @override
  final ViewId viewId;
  final ViewPointerEventKind kind;
  final double rootX;
  final double rootY;
  final int modifiers;
  final int clickCount;
}

/// A pointer scroll / wheel event reported in root-view coordinates.
///
/// Coordinates (`root_x`, `root_y`) are in logical points relative to the owning window's content view top-left corner. `modifiers` is a bitmask matching ModifierKey values.
final class ViewScrollEvent extends ViewEvent {
  /// Creates a [ViewScrollEvent].
  const ViewScrollEvent({
    required this.viewId,
    required this.rootX,
    required this.rootY,
    required this.deltaX,
    required this.deltaY,
    required this.modifiers,
  });

  @override
  final ViewId viewId;
  final double rootX;
  final double rootY;
  final double deltaX;
  final double deltaY;
  final int modifiers;
}

/// A keyboard key-down or key-up event delivered to a listening view.
///
/// On a window's root view (Window::GetContentView()), key events are delivered in capture phase before focused child controls process them. Synchronous listeners may call GetRequest()-&gt;Cancel() when IsCancelable() is true to intercept and consume the key event.
///
/// `modifiers` is a bitmask matching ModifierKey values.
final class ViewKeyEvent extends ViewEvent {
  /// Creates a [ViewKeyEvent].
  const ViewKeyEvent({
    required this.viewId,
    required this.keyCode,
    required this.keyDown,
    required this.modifiers,
    required this.characters,
    required this.request,
  });

  @override
  final ViewId viewId;
  final int keyCode;
  final bool keyDown;
  final int modifiers;
  final String? characters;
  final EventRequest request;
}

/// User edits in a multiline editor. Programmatic SetText is silent.
final class TextViewChangedEvent extends ViewEvent {
  /// Creates a [TextViewChangedEvent].
  const TextViewChangedEvent({required this.viewId, required this.text});

  @override
  final ViewId viewId;

  /// Returns the new UTF-8 text.
  final String? text;
}

/// The configured submit shortcut was pressed outside IME composition.
final class TextViewSubmittedEvent extends ViewEvent {
  /// Creates a [TextViewSubmittedEvent].
  const TextViewSubmittedEvent({required this.viewId});

  @override
  final ViewId viewId;
}

/// The measured document height changed after editing or wrapping.
final class TextViewContentHeightChangedEvent extends ViewEvent {
  /// Creates a [TextViewContentHeightChangedEvent].
  const TextViewContentHeightChangedEvent({
    required this.viewId,
    required this.contentHeight,
  });

  @override
  final ViewId viewId;

  /// Returns the new content height in logical pixels.
  final double contentHeight;
}

/// Cancel the request to replace the native paste with custom clipboard handling.
final class TextViewPasteRequestedEvent extends ViewEvent {
  /// Creates a [TextViewPasteRequestedEvent].
  const TextViewPasteRequestedEvent({
    required this.viewId,
    required this.request,
  });

  @override
  final ViewId viewId;

  /// Returns the shared decision for this paste.
  final EventRequest request;
}

/// Terminal notification for a frame update requested via View::RequestFrameNotification().
///
/// Always delivered asynchronously on the owning main/UI thread (never synchronously inside View::SetFrames(), View::EndUpdates(), or View::RequestFrameNotification()), and at most once per update ID.
///
/// Callers correlating screenshots (for example, with ScreenCapturer::Capture()) should check `GetStatus() == ViewFrameNotificationStatus::Completed` and `GetUpdateId() == expected_id` before capturing. When multiple updates are submitted before a native frame begins painting, earlier updates report `ViewFrameNotificationStatus::Coalesced` with `GetPresentedUpdateId()` set to the newer update ID actually rendered, preventing stale-frame attribution.
final class ViewFrameNotificationEvent extends ViewEvent {
  /// Creates a [ViewFrameNotificationEvent].
  const ViewFrameNotificationEvent({
    required this.viewId,
    required this.updateId,
    required this.presentedUpdateId,
    required this.backend,
    required this.requestedStage,
    required this.reachedStage,
    required this.status,
  });

  @override
  final ViewId viewId;

  /// Gets the correlation token returned by View::RequestFrameNotification().
  final int updateId;

  /// Gets the latest update ID included in the rendered frame.
  ///
  /// Equals GetUpdateId() when status is Completed, is strictly greater than GetUpdateId() when status is Coalesced, and is 0 when no frame stage was reached (for example, WindowClosed or Unsupported on an unsupported platform).
  final int presentedUpdateId;

  /// Gets the view backend that produced this notification.
  final ViewBackend backend;

  /// Gets the minimum rendering stage requested by the caller.
  final ViewFrameStage requestedStage;

  /// Gets the highest rendering stage natively confirmed by the backend.
  final ViewFrameStage reachedStage;

  /// Gets the terminal status of this frame notification.
  final ViewFrameNotificationStatus status;
}

/// Emitted when the pointer enters a view's bounds.
///
/// When View::SetInactiveHoverEnabled(true) is enabled on this view, macOS configures an `NSTrackingActiveAlways` tracking area so this event is reliably delivered even while the owning application or window is inactive (such as floating bars or HUD overlays).
final class ViewMouseEnteredEvent extends ViewEvent {
  /// Creates a [ViewMouseEnteredEvent].
  const ViewMouseEnteredEvent({required this.viewId});

  @override
  final ViewId viewId;
}

/// Emitted when the pointer exits a view's bounds.
///
/// Paired with ViewMouseEnteredEvent, including inactive-window tracking when View::SetInactiveHoverEnabled(true) is enabled.
final class ViewMouseExitedEvent extends ViewEvent {
  /// Creates a [ViewMouseExitedEvent].
  const ViewMouseExitedEvent({required this.viewId});

  @override
  final ViewId viewId;
}

/// A rectangle inside a window that can hold other views.
///
/// View on its own is a plain container. The controls (Label, Button, TextField, ImageView) derive from it and add their own methods; everything here — the subview tree, geometry, layout, visibility, focus — applies to all of them. A window hands out its root view through Window::GetContentView(); views are only ever shown by adding them, directly or through parents, to such a root.
///
/// Coordinates are logical points with the origin at the parent's top-left corner and y growing downwards, like Window::SetBounds(). A parent whose layout is Row or Column positions its subviews itself; SetFrame() then only matters until the next layout pass.
///
/// Ownership follows the tree: a parent keeps its subviews alive, a subview refers to its parent weakly. Destroying a view created by this library destroys its native control. A window's root view preserves the host-owned content view; OpenHarmony mounts its own native tree inside a host-owned slot.
///
/// **Example**
///
/// ```cpp
/// auto window = std::make_shared<Window>();
/// auto root = window->GetContentView();
/// root->SetLayout(ViewLayout::Column);
/// root->SetPadding(EdgeInsets::All(16));
/// root->SetSpacing(8);
///
/// auto name = std::make_shared<TextField>();
/// name->SetPlaceholder("Username");
/// auto status = std::make_shared<Label>();
/// auto button = std::make_shared<Button>("Sign in");
/// button->AddListener<ButtonClickedEvent>([=](const ButtonClickedEvent&) {
///   status->SetText("Signing in as " + name->GetText() + "...");
/// });
///
/// root->AddSubview(name);
/// root->AddSubview(status);
/// root->AddSubview(button);
/// window->Show();
/// ```
///
/// **Note:** Every method must be called on the main thread. Events are emitted synchronously from the platform callback.
///
/// **Note:** Platform availability:
/// - macOS: ✅ Fully supported - AppKit views and controls
/// - Windows: ✅ Fully supported - Win32 common controls
/// - Linux: ✅ Fully supported - GTK 3 widgets
/// - Android: ❌ Not applicable - IsSupported() is false, every call is ignored
/// - iOS: ❌ Not applicable - IsSupported() is false, every call is ignored
/// - OpenHarmony: ⚠️ Native ArkUI controls on the initialized ArkTS UI thread; the host must attach a ContentSlot to its window. Tooltips are stored only. Password input is single-line; secure and multiline cannot be combined.
class View extends NativeHandle {
  /// Adopts a handle returned by the C API and releases it when this
  /// object becomes unreachable.
  View.fromHandle(int nativeHandle)
    : super.fromHandle(nativeHandle, c.native_view_free);

  /// Wraps a handle owned elsewhere; releasing it stays the owner's job.
  View.borrowed(super.nativeHandle) : super.borrowed();

  /// Creates an empty container.
  ///
  /// Returns `null` if the native side failed.
  static View? create() {
    final handle = c.native_view_create();
    if (handle == 0) return null;
    return View.fromHandle(handle);
  }

  /// Wraps an existing native view without taking ownership.
  ///
  /// - `nativeView`: NSView* on macOS, HWND on Windows, GtkWidget* on Linux, ArkUI_NodeHandle on OpenHarmony (owning ArkTS UI thread only). Used by Window for its root view.
  ///
  /// Returns `null` if the native side failed.
  static View? createWithNativeView(ffi.Pointer<ffi.Void> nativeView) {
    final handle = c.native_view_create_with_native_view(nativeView);
    if (handle == 0) return null;
    return View.fromHandle(handle);
  }

  /// Checks if views are available on this platform.
  ///
  /// Returns: false on Android and iOS. On OpenHarmony, requires the initialized ArkTS UI thread and the native ArkUI node API; creating views also requires an attached host window and its UI context.
  static bool isSupported() {
    return c.native_view_is_supported();
  }

  /// Checks if a backend is available on this platform and build.
  ///
  /// Returns: true for Native wherever views are supported; true for WinUI3 only in a Windows build with NATIVEAPI_ENABLE_WINUI3. Whether the Windows App Runtime can actually start is known only when a view is created.
  static bool isBackendSupported(ViewBackend backend) {
    return c.native_view_is_backend_supported(backend.raw);
  }

  /// Sets the backend of views created from now on, on every thread.
  ///
  /// Views that exist keep theirs.
  ///
  /// Returns: false, changing nothing, when `backend` is not supported.
  static bool setDefaultBackend(ViewBackend backend) {
    return c.native_view_set_default_backend(backend.raw);
  }

  /// Gets the backend new views are created with.
  ///
  /// Returns: WinUI3 in a Windows build with NATIVEAPI_ENABLE_WINUI3 until SetDefaultBackend() says otherwise; Native everywhere else.
  static ViewBackend getDefaultBackend() {
    final raw = c.native_view_get_default_backend();
    return ViewBackend.fromValue(raw.value);
  }

  /// Queries the support level of `feature` for `backend` in the current host and runtime context.
  ///
  /// Unlike View::IsBackendSupported(), which reports build-level availability, this query evaluates actual runtime backend capability without mutating global backend state or forcing WinUI 3 runtime initialization:
  /// - System and library versions: reflects macOS 14+ ScreenCaptureKit, Windows 10 2004+ Graphics Capture, Linux compile/runtime Pango 1.44+ (numeric weights) and Pango 1.50+ (fixed line height), and Linux GTK 4 (including GTK 4.6+ TextView line-height) vs GTK 3.
  /// - Runtime backend fallback: on Windows builds with NATIVEAPI_ENABLE_WINUI3, querying ViewBackend::WinUI3 returns ViewFeatureSupport::Unknown until WinUI 3 runtime startup has been attempted on the calling thread, returns real WinUI 3 capabilities once active, and returns ViewFeatureSupport::Unavailable if startup failed and fell back to classic Win32. Classic Win32 (ViewBackend::Native) is evaluated independently of WinUI 3.
  /// - Host state: returns ViewFeatureSupport::Unknown for rendering features when the platform UI host is not yet initialized (such as Linux with no active GdkDisplay or OpenHarmony before ArkTS UI initialization).
  /// - Capture permission separation: ViewFeature::PartialCapture reports backend capture capability only and never reflects whether Screen Recording permission is granted; call ScreenCapturer::HasPermission() separately.
  /// - Caching and invalidation: backend-level probes are cached per (invalidation epoch, backend, live host context token, feature) and automatically invalidated on View::SetDefaultBackend(), WinUI 3 runtime startup or fallback transitions, DPI or GTK font-settings changes, GdkDisplay lifecycle changes, OpenHarmony environment generation or UI thread transitions, and main-thread dispatcher changes.
  ///
  /// - `backend`: Rendering backend to inspect.
  /// - `feature`: Capability to query.
  ///
  /// Returns: Support level for `feature` on `backend`; returns ViewFeatureSupport::Unknown for an unrecognized `feature` and ViewFeatureSupport::Unavailable for an unsupported or unrecognized `backend`.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ AppKit/CoreText/CALayer/CoreGraphics on Native; PartialCapture requires macOS 14.0+; FrameNotification is Approximate (main-thread dispatch, not vsync). WinUI3 is Unavailable.
  /// - Windows (Win32): ✅ Native backend reports real Win32/GDI/GDI+ limits (FixedLineHeight StoredOnly; TextTruncation, FontWeightResolution, RoundedCornerClipping, Antialiasing, and FrameNotification Approximate; PartialCapture Native on Windows 10 2004+ WGC).
  /// - Windows (WinUI 3): ⚠️ Requires NATIVEAPI_ENABLE_WINUI3 and active runtime on the calling thread (Unknown before startup, Unavailable after fallback to Win32). When active: TextTruncation, FontWeightResolution, and Antialiasing Native; FixedLineHeight, RoundedCornerClipping, and FrameNotification (root views only) Approximate; PartialCapture Native on Windows 10 2004+ WGC.
  /// - Linux: ⚠️ Requires an initialized GdkDisplay for rendering queries (Unknown before display init). GTK 4 supports RoundedCornerClipping Native and PartialCapture Approximate (in-process window snapshot); GTK 3 reports RoundedCornerClipping StoredOnly and PartialCapture Unavailable. FixedLineHeight is Native with Pango 1.50+ (StoredOnly on older Pango); FontWeightResolution is Native with Pango 1.44+ (Approximate on older).
  /// - Android: ❌ Views are unsupported - Returns Unavailable for valid features.
  /// - iOS: ❌ Views are unsupported - Returns Unavailable for valid features.
  /// - OpenHarmony: ⚠️ Returns Unknown for rendering features before ArkTS UI host initialization (PartialCapture and FrameNotification Unavailable). When active on the UI thread: RoundedCornerClipping and Antialiasing Native; TextTruncation, FontWeightResolution, and FrameNotification Approximate; FixedLineHeight StoredOnly; PartialCapture Unavailable.
  ///
  /// **See also:** GetFeatureSupport() for control-specific runtime queries on a live View.
  static ViewFeatureSupport getBackendFeatureSupport(
    ViewBackend backend,
    ViewFeature feature,
  ) {
    final raw = c.native_view_get_backend_feature_support(
      backend.raw,
      feature.raw,
    );
    return ViewFeatureSupport.fromValue(raw.value);
  }

  /// Begins a nested batch of view updates on the current UI thread.
  ///
  /// All views on this thread participate, including detached and borrowed views. Layout is coalesced until the matching outermost EndUpdates(). Stored properties change immediately; native geometry may lag until the batch ends. Pair every call with EndUpdates() on the same thread, without pumping the event loop inside the batch. This is not a rollback transaction.
  ///
  /// **Note:** Platform availability:
  /// - macOS: Fully supported - Coalesces the shared view layout.
  /// - Windows: Fully supported - Also batches Win32 moves and defers geometry and visibility repaint; other control properties may update immediately. WinUI3 coalesces shared layout and uses its native rendering scheduler.
  /// - Linux: Fully supported - Coalesces shared layout; GTK schedules painting.
  /// - Android: Not applicable - Views are unsupported.
  /// - iOS: Not applicable - Views are unsupported.
  /// - OpenHarmony: Fully supported - Coalesces layout on the owning UI thread.
  static void beginUpdates() {
    c.native_view_begin_updates();
  }

  /// Ends a batch, applying pending layout at the outermost boundary.
  ///
  /// An unmatched call is ignored. Win32 repaint is scheduled, never forced synchronously, so callers can finish publishing their own drawing first.
  ///
  /// - `redraw`: Whether the outermost call requests Win32 geometry and visibility repaint. Pass false when a host renderer publishes its own damage. Inner calls do not change the outer call's choice. Other backends retain their native paint scheduling.
  ///
  /// **See also:** BeginUpdates() for platform availability and pairing requirements.
  static void endUpdates(bool redraw) {
    c.native_view_end_updates(redraw);
  }

  /// Checks if this UI thread has an open view update batch.
  ///
  /// Returns: true between BeginUpdates() and its matching EndUpdates().
  static bool isUpdating() {
    return c.native_view_is_updating();
  }

  /// Applies multiple view frames inside a single update transaction.
  ///
  /// Resolves each entry's `view_id` against currently live views and applies SetFrame() inside a BeginUpdates() / EndUpdates() batch. Unknown or already-destroyed view IDs are safely ignored.
  ///
  /// - `updates`: Frame updates to apply in order.
  static void setFrames(List<ViewFrameUpdate> updates) {
    final updatesItemPointers = [
      for (final item in updates) item.allocNative(),
    ];
    final updatesBuffer = updates.isEmpty
        ? ffi.nullptr.cast<c.native_view_frame_update_t>()
        : pkg_ffi.calloc<c.native_view_frame_update_t>(updates.length);
    for (var i = 0; i < updates.length; i++) {
      updatesBuffer[i] = updatesItemPointers[i].ref;
    }
    c.native_view_set_frames(updatesBuffer, updates.length);
    for (final itemPointer in updatesItemPointers) {
      ViewFrameUpdate.freeNative(itemPointer);
    }
    if (updatesBuffer != ffi.nullptr) {
      pkg_ffi.calloc.free(updatesBuffer);
    }
  }

  /// Measures formatted text using the platform's native text engine.
  ///
  /// Uses the same text layout engine as native controls so width-driven wrapping, line limits, truncation modes, spacing, and tracking match on-screen rendering.
  ///
  /// - `text`: UTF-8 text to measure.
  /// - `options`: Font, wrapping, line limit, truncation mode, spacing, and tracking options (all spatial dimensions in logical points).
  ///
  /// Returns: Measured bounding size in logical points; {0, 0} when `text` is empty. Never throws; invalid option values are normalized to safe defaults.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported - AppKit NSLayoutManager / CoreText
  /// - Windows: ✅ Fully supported - WinUI 3 TextBlock measurement when active, GDI HFONT measurement on the classic Win32 backend (with DirectWrite / GDI+ fallback)
  /// - Linux: ✅ Fully supported - Pango layout
  /// - Android: ⚠️ Deterministic fallback estimation
  /// - iOS: ⚠️ Deterministic fallback estimation
  /// - OpenHarmony: ⚠️ ArkUI measureTextSize when UI host is active (truncation_mode not passed to ArkUI JS measureTextSize), deterministic fallback estimation otherwise
  static Size measureText(String text, TextMeasureOptions options) {
    final textNative = text.toNativeUtf8().cast<ffi.Char>();
    final optionsPointer = options.allocNative();
    final raw = c.native_view_measure_text(textNative, optionsPointer.ref);
    pkg_ffi.calloc.free(textNative);
    TextMeasureOptions.freeNative(optionsPointer);
    return Size.fromNative(raw);
  }

  /// Separately measures text layout box, tight glyph ink bounds, overhang, baseline offsets, and anti-clipping safety margin.
  ///
  /// Uses the active backend's native text engine without altering View::MeasureText() compatibility. All coordinates and dimensions are in unrounded logical points relative to the top-left `(0, 0)` of the layout box (`+x` right, `+y` down). See TextMetrics for coordinate, negative offset, pre-draw/post-draw clipping, rounding, and rasterization tolerance contracts.
  ///
  /// On Windows, classic Win32/GDI (`ViewBackend::Native`) and WinUI 3 (`ViewBackend::WinUI3`) are measured independently and report their own backend, layout box, ink bounds, and protection margins without mixing Win32 GDI padding into WinUI 3.
  ///
  /// On platforms or backends where native text layout or glyph ink inspection is unavailable, this method reports `valid == false` or `ink_source == TextInkMetricsSource::Unavailable` explicitly rather than fabricating estimated ink bounds.
  ///
  /// - `text`: UTF-8 text to measure.
  /// - `options`: Font, wrapping, line limit, spacing, and tracking options.
  ///
  /// Returns: Structured layout, ink, baseline, overhang, and safety-margin metrics.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported - AppKit NSLayoutManager layout + CoreText glyph path ink bounds
  /// - Windows: ✅ Fully supported - Independent Win32/GDI (`Native`) and WinUI 3 / DirectWrite (`WinUI3`) paths
  /// - Linux: ✅ Fully supported - Pango layout logical & ink extents (`pango_layout_iter_get_line_extents`)
  /// - Android: ❌ Not implemented - Returns invalid TextMetrics (`valid == false`, `ink_source == Unavailable`)
  /// - iOS: ❌ Not implemented - Returns invalid TextMetrics (`valid == false`, `ink_source == Unavailable`)
  /// - OpenHarmony: ⚠️ Layout box via ArkUI `measureTextSize` when UI host is active; glyph ink bounds unavailable (`ink_source == Unavailable`)
  ///
  /// **See also:** MeasureText(), MeasureFontMetrics(), TextMetrics
  static TextMetrics measureTextMetrics(
    String text,
    TextMeasureOptions options,
  ) {
    final textNative = text.toNativeUtf8().cast<ffi.Char>();
    final optionsPointer = options.allocNative();
    final raw = c.native_view_measure_text_metrics(
      textNative,
      optionsPointer.ref,
    );
    pkg_ffi.calloc.free(textNative);
    TextMeasureOptions.freeNative(optionsPointer);
    final result = TextMetrics.fromNative(raw);
    final rawPointer = pkg_ffi.calloc<c.native_text_metrics_t>();
    rawPointer.ref = raw;
    c.native_text_metrics_free(rawPointer);
    pkg_ffi.calloc.free(rawPointer);
    return result;
  }

  /// Queries baseline, ascent, descent, and leading metrics for a font.
  ///
  /// Resolves the font using the same rules as View::MeasureText() so baseline alignment across controls matches on-screen rendering. All metric values are returned as unrounded, non-negative logical points; natural line height is `ascent + descent + leading`.
  ///
  /// If an explicit `font_family` does not exist on the system, the platform falls back to the default system font, sets `is_fallback = true`, and populates `resolved_family` with the substituted family name. On unsupported platforms or when native resolution fails, `valid` is `false`.
  ///
  /// - `options`: Font family, size, weight, and italic slant options.
  ///
  /// Returns: Resolved font metrics in logical points.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported - CoreText / AppKit NSFont metrics
  /// - Windows: ✅ Fully supported - DirectWrite IDWriteFont metrics
  /// - Linux: ✅ Fully supported - Pango font metrics
  /// - Android: ❌ Not implemented - Returns invalid FontMetrics (`valid == false`)
  /// - iOS: ❌ Not implemented - Returns invalid FontMetrics (`valid == false`)
  /// - OpenHarmony: ❌ Not implemented - Returns invalid FontMetrics (`valid == false`)
  static FontMetrics measureFontMetrics(FontMetricsOptions options) {
    final optionsPointer = options.allocNative();
    final raw = c.native_view_measure_font_metrics(optionsPointer.ref);
    FontMetricsOptions.freeNative(optionsPointer);
    final result = FontMetrics.fromNative(raw);
    final rawPointer = pkg_ffi.calloc<c.native_font_metrics_t>();
    rawPointer.ref = raw;
    c.native_font_metrics_free(rawPointer);
    pkg_ffi.calloc.free(rawPointer);
    return result;
  }

  /// Measures plain text layout baselines, line count, logical bounds, glyph ink bounds, and clipping margins using the active rendering backend.
  ///
  /// Uses the same native rendering engine, font selection, and backing scale factor as Label controls created under the current default backend (View::GetDefaultBackend()). All coordinates are in logical points with origin `(0, 0)` at the top-left of the laid-out text block and y growing downwards. See TextLayoutMetrics for rounding and failure semantics.
  ///
  /// - `text`: UTF-8 text to lay out and measure.
  /// - `options`: Font, wrapping, line height/spacing, tracking, alignment, and scale options.
  ///
  /// Returns: Native layout metrics (`valid == false` on unsupported backends or native engine failure; never estimated with fallback heuristics).
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported - AppKit TextKit (NSLayoutManager) and CoreText glyph bounds
  /// - Windows: ✅ Fully supported - Classic Win32/GDI HFONT/GetGlyphOutlineW when ViewBackend::Native is active; WinUI 3 TextBlock and DirectWrite when ViewBackend::WinUI3 is active
  /// - Linux: ✅ Fully supported - Pango PangoLayout / PangoLayoutIter ink and logical extents
  /// - Android: ❌ Not implemented - Returns invalid TextLayoutMetrics (`valid == false`)
  /// - iOS: ❌ Not implemented - Returns invalid TextLayoutMetrics (`valid == false`)
  /// - OpenHarmony: ❌ Not implemented - Returns invalid TextLayoutMetrics (`valid == false`)
  static TextLayoutMetrics measureTextLayout(
    String text,
    TextLayoutOptions options,
  ) {
    final textNative = text.toNativeUtf8().cast<ffi.Char>();
    final optionsPointer = options.allocNative();
    final raw = c.native_view_measure_text_layout(
      textNative,
      optionsPointer.ref,
    );
    pkg_ffi.calloc.free(textNative);
    TextLayoutOptions.freeNative(optionsPointer);
    final result = TextLayoutMetrics.fromNative(raw);
    final rawPointer = pkg_ffi.calloc<c.native_text_layout_metrics_t>();
    rawPointer.ref = raw;
    c.native_text_layout_metrics_free(rawPointer);
    pkg_ffi.calloc.free(rawPointer);
    return result;
  }

  /// Measures rich multi-styled text runs using the exact same TextRun input schema as Label::SetTextRuns().
  ///
  /// Evaluates every run's font family, size, weight, italic slant, tracking, fallback glyphs, and line wrapping through the active rendering backend rather than estimating from a single base font. Run fields left empty or non-positive inherit from `options`. All coordinates are in logical points with origin `(0, 0)` at the top-left of the laid-out text block and y growing downwards. See TextLayoutMetrics for rounding and failure semantics.
  ///
  /// - `runs`: Styled text segments in display order (same input as Label::SetTextRuns()).
  /// - `options`: Base inherited font style, wrapping width, line limit, line height/spacing, tracking, alignment, and scale options.
  ///
  /// Returns: Native rich-text layout metrics (`valid == false` on unsupported backends or native engine failure).
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported - NSAttributedString on TextKit / CoreText
  /// - Windows: ✅ Fully supported - Per-run GDI HFONT layout on ViewBackend::Native; WinUI 3 TextBlock.Inlines() and DirectWrite per-run IDWriteTextLayout on ViewBackend::WinUI3
  /// - Linux: ✅ Fully supported - PangoAttrList on PangoLayout
  /// - Android: ❌ Not implemented - Returns invalid TextLayoutMetrics (`valid == false`)
  /// - iOS: ❌ Not implemented - Returns invalid TextLayoutMetrics (`valid == false`)
  /// - OpenHarmony: ❌ Not implemented - Returns invalid TextLayoutMetrics (`valid == false`)
  static TextLayoutMetrics measureTextRunsLayout(
    List<TextRun> runs,
    TextLayoutOptions options,
  ) {
    final runsItemPointers = [for (final item in runs) item.allocNative()];
    final runsBuffer = runs.isEmpty
        ? ffi.nullptr.cast<c.native_text_run_t>()
        : pkg_ffi.calloc<c.native_text_run_t>(runs.length);
    for (var i = 0; i < runs.length; i++) {
      runsBuffer[i] = runsItemPointers[i].ref;
    }
    final optionsPointer = options.allocNative();
    final raw = c.native_view_measure_text_runs_layout(
      runsBuffer,
      runs.length,
      optionsPointer.ref,
    );
    for (final itemPointer in runsItemPointers) {
      TextRun.freeNative(itemPointer);
    }
    if (runsBuffer != ffi.nullptr) {
      pkg_ffi.calloc.free(runsBuffer);
    }
    TextLayoutOptions.freeNative(optionsPointer);
    final result = TextLayoutMetrics.fromNative(raw);
    final rawPointer = pkg_ffi.calloc<c.native_text_layout_metrics_t>();
    rawPointer.ref = raw;
    c.native_text_layout_metrics_free(rawPointer);
    pkg_ffi.calloc.free(rawPointer);
    return result;
  }

  /// Queries native layout metrics for a control without requiring the caller to create or attach a temporary control instance.
  ///
  /// Measures a `Button`, `Checkbox`, or `Picker` under the active theme, system/requested font, and display scale of `window` (or the primary display / application defaults when `window` is `nullptr`).
  ///
  /// Coordinate space, units, and unavailable metrics:
  /// - All sizes, insets, and baseline offsets are in logical points with the origin at the top-left corner `(0, 0)` of the control's outer frame and y growing downwards.
  /// - Inspect `ControlMeasureResult::valid` before using `natural_size`, and inspect `has_minimum_size`, `has_content_insets`, and `has_baseline` before using the corresponding metrics. Unavailable sub-metrics carry `false` with `{0, 0}`, `{0, 0, 0, 0}`, or `-1.0` respectively.
  /// - Never mutates `window`, its subviews, keyboard focus, or visibility.
  /// - On Windows, WinUI 3 and Win32 measurements remain strictly independent: the active backend of `window` (or `View::GetDefaultBackend()` when `window` has no content root yet) is measured and reported in `ControlMeasureResult::backend`. When WinUI 3 is active and measurement fails, `valid` is `false` rather than substituting Win32 metrics.
  /// - Must be called on the main/UI thread. Call `View::ReleaseControlMeasureResources()` to release internal offscreen measurement resources when no longer needed.
  ///
  /// - `options`: Control kind, text/state, and font style inputs.
  /// - `items`: Ordered UTF-8 option labels for `ControlKind::Picker` (empty for an empty picker; ignored for `Button` and `Checkbox`).
  /// - `window`: Optional reference window providing theme, backend, and display scale context, or `nullptr` for application/primary-display defaults.
  ///
  /// Returns: Native control sizing metrics in logical points.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported - AppKit `NSButton` / `NSPopUpButton` metrics (`intrinsicContentSize` + `alignmentRectInsets`, `fittingSize`, `NSCell.titleRectForBounds:`, `firstBaselineOffsetFromTop`) under the window's effective `NSAppearance` and `backingScaleFactor`.
  /// - Windows: ✅ Fully supported with separate WinUI 3 and Win32 backends - WinUI 3 measures live Fluent templates in a hidden offscreen `DesktopWindowXamlSource` (`DesiredSize`, visual-tree `ContentPresenter` or `Padding`+`BorderThickness`, `TextBlock.BaselineOffset`); Win32 measures via `BCM_GETIDEALSIZE`, `uxtheme`, `GetComboBoxInfo`, and GDI `TEXTMETRICW` at the window's Per-Monitor V2 DPI (`has_minimum_size` is `false` on Win32 because common controls expose no distinct minimum size).
  /// - Linux: ✅ Fully supported - GTK 4 `gtk_widget_measure` / GTK 3 `gtk_widget_get_preferred_*_and_baseline_for_width` and `GtkStyleContext` padding+border inside a hidden offscreen `GtkWindow`.
  /// - Android: ❌ Not implemented - Returns invalid result (`valid == false`).
  /// - iOS: ❌ Not implemented - Returns invalid result (`valid == false`).
  /// - OpenHarmony: ❌ Not implemented - Returns invalid result (`valid == false`).
  static ControlMeasureResult measureControl(
    ControlMeasureOptions options,
    List<String> items,
    Window? window,
  ) {
    final optionsPointer = options.allocNative();
    final itemsItems = pkg_ffi.calloc<ffi.Pointer<ffi.Char>>(items.length);
    for (var i = 0; i < items.length; i++) {
      itemsItems[i] = items[i].toNativeUtf8().cast<ffi.Char>();
    }
    final itemsList = pkg_ffi.calloc<c.native_string_list_t>();
    itemsList.ref.items = itemsItems;
    itemsList.ref.count = items.length;
    final raw = c.native_view_measure_control(
      optionsPointer.ref,
      itemsList.ref,
      window?.nativeHandle ?? 0,
    );
    ControlMeasureOptions.freeNative(optionsPointer);
    for (var i = 0; i < items.length; i++) {
      pkg_ffi.calloc.free(itemsItems[i]);
    }
    pkg_ffi.calloc.free(itemsItems);
    pkg_ffi.calloc.free(itemsList);
    final result = ControlMeasureResult.fromNative(raw);
    final rawPointer = pkg_ffi.calloc<c.native_control_measure_result_t>();
    rawPointer.ref = raw;
    c.native_control_measure_result_free(rawPointer);
    pkg_ffi.calloc.free(rawPointer);
    return result;
  }

  /// Releases internal offscreen resources and caches retained by View::MeasureControl().
  ///
  /// Idempotent and safe to call at any time on the main/UI thread. Subsequent calls to `View::MeasureControl()` lazily recreate measurement resources as needed. Also invalidates cached text/font metrics.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Releases cached offscreen AppKit probe controls.
  /// - Windows: ✅ Destroys hidden Win32 probe HWNDs and closes any hidden WinUI 3 offscreen `DesktopWindowXamlSource` probe island.
  /// - Linux: ✅ Destroys the hidden offscreen GTK probe `GtkWindow` and CSS provider.
  /// - Android: ⚠️ No-op (control measurement is not implemented).
  /// - iOS: ⚠️ No-op (control measurement is not implemented).
  /// - OpenHarmony: ⚠️ No-op (control measurement is not implemented).
  static void releaseControlMeasureResources() {
    c.native_view_release_control_measure_resources();
  }

  /// Requests a coalesced asynchronous ViewUpdatingEvent.
  ///
  /// Call on the owning UI thread. The view must have shared ownership. This schedules state publication, not an animation or a continuous frame loop. Destruction or CancelUpdate cancels delivery. Listeners must not pump events.
  ///
  /// Returns: false if unsupported, not shared-owned, or scheduling failed.
  ///
  /// **Note:** Platform availability:
  /// - macOS: Supported - Coalesced main-thread dispatch; AppKit owns painting.
  /// - Windows: Supported for Win32 - Coalesced per UI thread using the observed desktop refresh period (60 Hz fallback), followed by pending native paint. Input may defer delivery. This is not a vsync or frame-rate guarantee.
  /// - Linux: Supported - Coalesced main-thread dispatch; GTK owns painting.
  /// - Android: Not applicable - Views are unsupported; returns false.
  /// - iOS: Not applicable - Views are unsupported; returns false.
  /// - OpenHarmony: Supported - Coalesced dispatch through the initialized UI host.
  bool requestUpdate() {
    return c.native_view_request_update(nativeHandle);
  }

  /// Cancels this view's pending update without running its listeners.
  void cancelUpdate() {
    c.native_view_cancel_update(nativeHandle);
  }

  /// Checks if a requested update is awaiting delivery.
  ///
  /// Returns: true after a successful RequestUpdate until delivery or cancellation.
  bool get isUpdatePending {
    return c.native_view_is_update_pending(nativeHandle);
  }

  /// Gets the highest rendering stage this view's backend can natively guarantee for frame completion notifications in the current runtime.
  ///
  /// Call on the owning UI thread. The returned stage reflects this view's actual backend (for example, Win32 vs WinUI 3 on Windows) and runtime compositor availability without using fixed timers or estimates.
  ///
  /// Returns: The highest guaranteed ViewFrameStage, or ViewFrameStage::None when frame notifications are unsupported.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Capturable when an active CoreVideo display is available (AppKit layout/display + Core Animation flush + post-commit CVDisplayLink sync); Painted if no active display sync is available.
  /// - Windows: ✅ Win32 (Native) and WinUI 3 are tracked independently: Capturable when DWM composition is enabled (Win32 RedrawWindow + GdiFlush
  /// + off-thread DwmFlush; WinUI 3 UpdateLayout + CompositionTarget::Rendering
  /// + off-thread DwmFlush); Painted when DWM composition is unavailable.
  /// - Linux: ⚠️ Painted (GTK 4 / GTK 3 GdkFrameClock after-paint; may report Presented when GdkFrameTimings reports compositor presentation time, but Capturable is not guaranteed).
  /// - Android: ❌ None - Views are unsupported.
  /// - iOS: ❌ None - Views are unsupported.
  /// - OpenHarmony: ⚠️ LayoutCommitted - Native ArkUI NDK does not expose a public paint/presentation completion signal.
  ViewFrameStage get guaranteedFrameStage {
    final raw = c.native_view_get_guaranteed_frame_stage(nativeHandle);
    return ViewFrameStage.fromValue(raw.value);
  }

  /// Requests a correlated one-shot ViewFrameNotificationEvent for the latest update committed to this view's window.
  ///
  /// Call on the owning main/UI thread after mutating views (such as via View::SetFrames() or property setters), or inside a View::BeginUpdates() / View::EndUpdates() transaction (in which case waiting begins only after the outermost EndUpdates() completes). Empty updates (including an empty View::SetFrames({})) still run a real native barrier and produce a correlated notification.
  ///
  /// Ordering, coalescing, and fallback semantics:
  /// - Callback thread: ViewFrameNotificationEvent is always delivered asynchronously on the owning main/UI thread (never blocking the UI thread on compositor waits, and never re-entering synchronously inside this call or EndUpdates()). If no main-thread dispatcher exists on the platform, fallback notifications are delivered inline rather than silently dropped.
  /// - Correlation & stale-frame protection: Each accepted call returns a unique, monotonically increasing non-zero update ID. A native render/present cycle captures the latest revision when painting begins and never satisfies requests created after that point.
  /// - Coalescing: Multiple updates submitted before the next native paint cycle begins share one fence; earlier IDs report ViewFrameNotificationStatus::Coalesced with GetPresentedUpdateId() set to the newer ID actually rendered, while the latest ID reports Completed.
  /// - Multi-window independence: Tracking and native fences are scoped per window root view, so independent windows never block or satisfy each other.
  /// - Fallback when presentation cannot be confirmed: The backend never fakes presentation with a fixed delay. If `required_stage` exceeds what the backend can natively confirm, the event explicitly reports Unsupported or Unavailable along with the highest natively confirmed GetReachedStage().
  /// - Termination: Hiding, minimizing, or closing the owning window, detaching the view, cancelling via CancelFrameNotification(), or removing all listeners terminates waiting promptly without duplicate callbacks or resource leaks.
  ///
  /// - `requiredStage`: Minimum ViewFrameStage required for Completed status (defaults to ViewFrameStage::Capturable). ViewFrameStage::None or an out-of-range value is rejected and returns 0.
  ///
  /// Returns: A non-zero monotonic update ID correlated with the subsequent ViewFrameNotificationEvent, or 0 if `required_stage` is invalid or this view does not have shared ownership.
  ///
  /// **See also:** GetGuaranteedFrameStage() for six-platform availability and stage guarantees.
  int requestFrameNotification(ViewFrameStage requiredStage) {
    return c.native_view_request_frame_notification(
      nativeHandle,
      requiredStage.raw,
    );
  }

  /// Cancels a pending frame notification requested by update ID.
  ///
  /// Silent cancellation: guarantees no ViewFrameNotificationEvent will be emitted for `update_id` and releases native observers once no pending requests remain on the owning window.
  ///
  /// - `updateId`: Correlation token previously returned by RequestFrameNotification().
  ///
  /// Returns: true if `update_id` was pending and has been cancelled; false if `update_id` is 0, unknown, or already completed/cancelled.
  ///
  /// **See also:** GetGuaranteedFrameStage() for platform availability.
  bool cancelFrameNotification(int updateId) {
    return c.native_view_cancel_frame_notification(nativeHandle, updateId);
  }

  /// Cancels all pending frame notifications requested on this view.
  ///
  /// Guarantees no further ViewFrameNotificationEvent will be emitted for previously requested update IDs on this view, and tears down native frame observers once no pending requests remain on the owning window.
  ///
  /// **See also:** CancelFrameNotification() and GetGuaranteedFrameStage().
  void cancelAllFrameNotifications() {
    c.native_view_cancel_all_frame_notifications(nativeHandle);
  }

  /// Checks if this view has any pending frame notifications awaiting delivery.
  ///
  /// Returns: true while at least one request from RequestFrameNotification() on this view has neither completed nor been cancelled.
  ///
  /// **See also:** GetGuaranteedFrameStage() for platform availability.
  bool get hasPendingFrameNotifications {
    return c.native_view_has_pending_frame_notifications(nativeHandle);
  }

  /// Gets the unique identifier of this view.
  ///
  /// Returns: The id, carried by every ViewEvent this view emits.
  ViewId get id {
    return c.native_view_get_id(nativeHandle);
  }

  /// Gets the backend this view was created with.
  ///
  /// Returns: The default backend at creation time; Native if that was WinUI3 but the Windows App Runtime could not start on this thread (a diagnostic is written to stderr once).
  ViewBackend get backend {
    final raw = c.native_view_get_backend(nativeHandle);
    return ViewBackend.fromValue(raw.value);
  }

  /// Queries the support level of `feature` for this specific view instance, reflecting its actual runtime backend, control kind, native handle validity, and host/thread state.
  ///
  /// Unlike View::GetBackendFeatureSupport(), this query inspects the live control without caching stale per-instance state:
  /// - Reflects runtime fallback: if WinUI 3 was requested but this view fell back to classic Win32 (GetBackend() == ViewBackend::Native), only classic Win32 capabilities are reported.
  /// - Reflects control-specific differences: for example, TextView fixed line height is StoredOnly on WinUI 3 and Linux GTK 3 (Native on macOS and Linux GTK 4.6+), Win32 RoundedCornerClipping is Approximate on containers and StoredOnly on standard controls, Win32 Antialiasing is Native on CanvasView and Approximate on general containers, OpenHarmony CanvasView Antialiasing is StoredOnly while ArkUI controls are Native, and WinUI 3 FrameNotification is Approximate on root views and Unavailable on non-root views.
  /// - Reflects handle and thread state: returns ViewFeatureSupport::Unknown for rendering features if the native handle is null or destroyed, and ViewFeatureSupport::Unavailable for FrameNotification when scheduling cannot run on this view or calling thread.
  /// - Capture permission separation: ViewFeature::PartialCapture reports backend capability only; check ScreenCapturer::HasPermission() separately for runtime authorization.
  ///
  /// - `feature`: Capability to query.
  ///
  /// Returns: Support level on this view; returns ViewFeatureSupport::Unknown for an unrecognized `feature`.
  ///
  /// **See also:** GetBackendFeatureSupport() for platform availability, version gates, and cache invalidation rules.
  ViewFeatureSupport getFeatureSupport(ViewFeature feature) {
    final raw = c.native_view_get_feature_support(nativeHandle, feature.raw);
    return ViewFeatureSupport.fromValue(raw.value);
  }

  /// Appends a subview, on top of the existing ones.
  ///
  /// A view already inside another parent is removed from it first. Ignored for nullptr, for this view itself, for one of its ancestors, and for a view of another backend (GetBackend()).
  ///
  /// - `subview`: The view to add.
  void addSubview(View? subview) {
    c.native_view_add_subview(nativeHandle, subview?.nativeHandle ?? 0);
  }

  /// Inserts a subview at `index` in the z-order and layout order.
  ///
  /// - `index`: Position in the subview list; clamped to the count.
  /// - `subview`: The view to insert.
  void insertSubview(int index, View? subview) {
    c.native_view_insert_subview(
      nativeHandle,
      index,
      subview?.nativeHandle ?? 0,
    );
  }

  /// Removes a subview. The caller's reference keeps it alive.
  ///
  /// - `subview`: The subview to remove.
  ///
  /// Returns: true if `subview` was a direct subview and is now detached.
  bool removeSubview(View? subview) {
    return c.native_view_remove_subview(
      nativeHandle,
      subview?.nativeHandle ?? 0,
    );
  }

  /// Removes the subview at `index`.
  ///
  /// - `index`: Position in the subview list.
  ///
  /// Returns: false if `index` is out of range.
  bool removeSubviewAt(int index) {
    return c.native_view_remove_subview_at(nativeHandle, index);
  }

  /// Removes every subview.
  void clearSubviews() {
    c.native_view_clear_subviews(nativeHandle);
  }

  /// Gets the number of direct subviews.
  ///
  /// Returns: The count.
  int get subviewCount {
    return c.native_view_get_subview_count(nativeHandle);
  }

  /// Gets the subview at `index`.
  ///
  /// - `index`: Position in the subview list.
  ///
  /// Returns: The subview, or nullptr if `index` is out of range.
  View? getSubviewAt(int index) {
    final handle = c.native_view_get_subview_at(nativeHandle, index);
    if (handle == 0) return null;
    return View.fromHandle(handle);
  }

  /// Gets every direct subview, bottom-most first.
  ///
  /// Returns: A copy of the subview list.
  List<View> get subviews {
    final list = c.native_view_get_subviews(nativeHandle);
    final items = <View>[];
    if (list.views != ffi.nullptr) {
      for (var i = 0; i < list.count; i++) {
        final handle = list.views[i];
        if (handle != 0) items.add(View.fromHandle(handle));
      }
    }
    final listPointer = pkg_ffi.calloc<c.native_view_list_t>();
    listPointer.ref = list;
    // The handles now belong to `items`; free just the array.
    c.native_view_list_release(listPointer);
    pkg_ffi.calloc.free(listPointer);
    return items;
  }

  /// Gets the parent view.
  ///
  /// Returns: The parent, or nullptr for a root view or a detached view.
  View? get parent {
    final handle = c.native_view_get_parent(nativeHandle);
    if (handle == 0) return null;
    return View.fromHandle(handle);
  }

  /// Gets the window this view is currently inside.
  ///
  /// Returns: The window, or nullptr while the view is not under a window's root view.
  Window? get window {
    final handle = c.native_view_get_window(nativeHandle);
    if (handle == 0) return null;
    return Window.fromHandle(handle);
  }

  /// Sets the frame, relative to the parent's top-left corner.
  ///
  /// Under a Row or Column parent the frame is overwritten by the next layout pass; use SetPreferredSize() and SetFlex() there instead. Ignored on a root view, whose frame follows the window's content area.
  ///
  /// - `value`: Origin and size in logical points.
  set frame(Rectangle value) {
    final valuePointer = value.allocNative();
    c.native_view_set_frame(nativeHandle, valuePointer.ref);
    Rectangle.freeNative(valuePointer);
  }

  /// Gets the current frame, relative to the parent's top-left corner.
  ///
  /// Returns: The frame in logical points, read from the native view.
  Rectangle get frame {
    final raw = c.native_view_get_frame(nativeHandle);
    return Rectangle.fromNative(raw);
  }

  /// Gets the actual measured bounds relative to the root view's top-left corner.
  ///
  /// Converts this view's native bounds into the coordinate space of its root view (typically the owning window's content view) in logical points, with the origin at the root's top-left corner and y growing downwards.
  ///
  /// Returns: The bounds in root coordinates, or {0, 0, 0, 0} when views are unsupported or the native handle is unavailable. For a root view itself, returns {0, 0, width, height}.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported - AppKit convertRect:toView: with top-left y flip
  /// - Windows: ✅ Fully supported - Win32 MapWindowPoints scaled by window DPI, and WinUI 3 TransformToVisual relative to the root Canvas
  /// - Linux: ✅ Fully supported - GTK 4 gtk_widget_compute_bounds / GTK 3 gtk_widget_translate_coordinates relative to the root GtkFixed
  /// - Android: ❌ Not applicable - Returns {0, 0, 0, 0}
  /// - iOS: ❌ Not applicable - Returns {0, 0, 0, 0}
  /// - OpenHarmony: ⚠️ Accumulates native layout offsets along the parent chain
  Rectangle get boundsInRoot {
    final raw = c.native_view_get_bounds_in_root(nativeHandle);
    return Rectangle.fromNative(raw);
  }

  /// Captures a read-only snapshot of runtime geometry, backend, clipping, and text/font diagnostics for this view.
  ///
  /// Reports requested vs. actual placed geometry, visible region after parent and scroll viewport clipping, owning window scale factor, requested and actual backends, and (for text controls) resolved font family, weight, line count, first/last baselines, tight ink bounds, layout bounds, and truncation.
  ///
  /// Coordinate origins and units:
  /// - All coordinates and dimensions are in logical points (pt / DIPs / vp), with y growing downwards.
  /// - `requested_frame` and `actual_frame` use the parent top-left origin.
  /// - `*_in_root` rectangles use the owning window content area top-left origin.
  /// - `screen_bounds` and `visible_screen_bounds` use the virtual-desktop primary display top-left origin (via Window::ClientToScreen()).
  /// - `text` baselines and ink/layout rectangles use this view's top-left origin.
  ///
  /// Safety and privacy guarantees:
  /// - Strictly read-only: never triggers native layout passes, focus changes, or synthetic input events.
  /// - Never outputs raw text content, user input, or passwords. Secure fields report `text.is_secure == true` and omit line/baseline/ink/truncation metrics.
  /// - Safe on detached, hidden, unsupported, or closed-window views: returns `valid == false` or `mounted == false` with unavailable fields explicitly marked via `has_* == false`.
  ///
  /// Returns: Runtime diagnostics snapshot for this view.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported - AppKit NSView / NSScrollView / NSWindow geometry and CoreText / TextKit font, baseline, ink-bounds, and truncation diagnostics.
  /// - Windows: ✅ Fully supported - Independent paths for classic Win32/GDI (HWND / GDI HFONT / GetTextFaceW / GetGlyphOutlineW) and WinUI 3 (XAML VisualTree / TransformToVisual / XamlRoot scale / TextBlock / DirectWrite). Records both requested and actual backends so Win32 fallbacks are never misattributed to WinUI 3.
  /// - Linux: ✅ Fully supported - GTK 4 / GTK 3 widget bounds, GtkScrolledWindow viewport clipping, window scale factor, and live Pango font, baseline, ink-bounds, and ellipsization diagnostics.
  /// - Android: ❌ Not applicable - Views are unsupported; returns `valid == false`.
  /// - iOS: ❌ Not applicable - Views are unsupported; returns `valid == false`.
  /// - OpenHarmony: ⚠️ Geometry, mount state, window scale factor, and parent clipping are reported from ArkUI nodes; text font/baseline/ink diagnostics are explicitly marked unavailable (`has_* == false`) because the public ArkUI C NDK does not expose resolved glyph layout metrics.
  ViewDiagnostics get diagnostics {
    final raw = c.native_view_get_diagnostics(nativeHandle);
    final result = ViewDiagnostics.fromNative(raw);
    final rawPointer = pkg_ffi.calloc<c.native_view_diagnostics_t>();
    rawPointer.ref = raw;
    c.native_view_diagnostics_free(rawPointer);
    pkg_ffi.calloc.free(rawPointer);
    return result;
  }

  /// Sets the size a Row or Column parent should give this view.
  ///
  /// A zero width or height means "use the intrinsic size" on that axis.
  ///
  /// - `value`: The preferred size in logical points.
  set preferredSize(Size value) {
    final valuePointer = value.allocNative();
    c.native_view_set_preferred_size(nativeHandle, valuePointer.ref);
    Size.freeNative(valuePointer);
  }

  /// Gets the preferred size.
  ///
  /// Returns: The size set by SetPreferredSize(); zero by default.
  Size get preferredSize {
    final raw = c.native_view_get_preferred_size(nativeHandle);
    return Size.fromNative(raw);
  }

  /// Gets the size the view wants to be when nothing stretches it.
  ///
  /// A Row or Column parent uses it on every axis where SetPreferredSize() left 0, so nested rows and columns size to their content.
  ///
  /// Returns: The intrinsic size in logical points: the native control's own size; for a Row or Column container, what its visible subviews need at their preferred or intrinsic sizes, plus spacing and padding; zero for an Absolute container.
  Size get intrinsicSize {
    final raw = c.native_view_get_intrinsic_size(nativeHandle);
    return Size.fromNative(raw);
  }

  /// Sets this view's share of the leftover main-axis space in a Row or Column parent.
  ///
  /// - `value`: 0 keeps the preferred or intrinsic size; a positive value takes leftover space in proportion to the other flex values.
  set flex(double value) {
    c.native_view_set_flex(nativeHandle, value);
  }

  /// Gets the flex factor.
  ///
  /// Returns: The value set by SetFlex(); 0 by default.
  double get flex {
    return c.native_view_get_flex(nativeHandle);
  }

  /// Sets the cross-axis placement inside a Row or Column parent.
  ///
  /// - `value`: Stretch by default.
  set alignment(ViewAlignment value) {
    c.native_view_set_alignment(nativeHandle, value.raw);
  }

  /// Gets the cross-axis placement.
  ///
  /// Returns: The alignment set by SetAlignment().
  ViewAlignment get alignment {
    final raw = c.native_view_get_alignment(nativeHandle);
    return ViewAlignment.fromValue(raw.value);
  }

  /// Sets how this view places its subviews.
  ///
  /// - `value`: Absolute by default.
  set layout(ViewLayout value) {
    c.native_view_set_layout(nativeHandle, value.raw);
  }

  /// Gets how this view places its subviews.
  ///
  /// Returns: The layout set by SetLayout().
  ViewLayout get layout {
    final raw = c.native_view_get_layout(nativeHandle);
    return ViewLayout.fromValue(raw.value);
  }

  /// Sets the gap between neighbouring subviews of a Row or Column.
  ///
  /// - `value`: Gap in logical points; 0 by default.
  set spacing(double value) {
    c.native_view_set_spacing(nativeHandle, value);
  }

  /// Gets the gap between neighbouring subviews.
  ///
  /// Returns: The spacing set by SetSpacing().
  double get spacing {
    return c.native_view_get_spacing(nativeHandle);
  }

  /// Sets the inset between this view's edges and its Row or Column content.
  ///
  /// - `value`: Insets in logical points; zero by default.
  set padding(EdgeInsets value) {
    final valuePointer = value.allocNative();
    c.native_view_set_padding(nativeHandle, valuePointer.ref);
    EdgeInsets.freeNative(valuePointer);
  }

  /// Gets the inset between this view's edges and its content.
  ///
  /// Returns: The padding set by SetPadding().
  EdgeInsets get padding {
    final raw = c.native_view_get_padding(nativeHandle);
    return EdgeInsets.fromNative(raw);
  }

  /// Sets whether the view is drawn. A hidden view takes no space in a Row or Column.
  ///
  /// - `value`: true to show, false to hide.
  set isVisible(bool value) {
    c.native_view_set_visible(nativeHandle, value);
  }

  /// Checks if the view is visible.
  ///
  /// Returns: true unless hidden with SetVisible(false).
  bool get isVisible {
    return c.native_view_is_visible(nativeHandle);
  }

  /// Sets whether the view accepts input.
  ///
  /// - `value`: false greys out a control and ignores its input.
  set isEnabled(bool value) {
    c.native_view_set_enabled(nativeHandle, value);
  }

  /// Checks if the view accepts input.
  ///
  /// Returns: true unless disabled with SetEnabled(false).
  bool get isEnabled {
    return c.native_view_is_enabled(nativeHandle);
  }

  /// Sets the background colour.
  ///
  /// - `value`: The colour; a zero alpha restores the platform default.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported - Drawn by the view's layer
  /// - Windows: ⚠️ Containers and labels only - Other controls keep the theme colour
  /// - Linux: ⚠️ Applied through a CSS provider - The theme may override it
  /// - Android: ❌ Not applicable - Always ignored
  /// - iOS: ❌ Not applicable - Always ignored
  /// - OpenHarmony: ✅ Native ArkUI background colour; zero alpha resets the attribute.
  set backgroundColor(Color value) {
    final valuePointer = value.allocNative();
    c.native_view_set_background_color(nativeHandle, valuePointer.ref);
    Color.freeNative(valuePointer);
  }

  /// Gets the background colour.
  ///
  /// Returns: The colour set by SetBackgroundColor(); transparent by default.
  Color get backgroundColor {
    final raw = c.native_view_get_background_color(nativeHandle);
    return Color.fromNative(raw);
  }

  /// Sets the border colour and stroke width.
  ///
  /// The border stroke is drawn inset from the view's outer frame edges (occupying `[0, width]` along each side) and follows GetCornerRadius() using the effective clamped corner radius. Because the border lies within the view's outer bounds and draws around/over clipped content, its outer edge remains visible when SetClipToBounds(true) is enabled.
  ///
  /// - `color`: Border colour; a zero alpha hides the border.
  /// - `width`: Border thickness in logical points; values &lt;= 0 or non-finite hide the border.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported - CALayer borderColor / borderWidth (drawn over layer content and subviews on containers, controls, and CanvasView)
  /// - Windows: ⚠️ WinUI 3: ✅ Supported on containers, labels, CanvasView (top border overlay), and controls. Classic Win32: ⚠️ Supported on containers (GDI+ rounded stroke aligned to SetWindowRgn) and CanvasView; other native controls ignore SetBorder()
  /// - Linux: ✅ Fully supported - CSS border via GtkCssProvider (GTK 4 & GTK 3) and Cairo border stroke on CanvasView
  /// - Android: ⚠️ Stored only - Views are unsupported
  /// - iOS: ⚠️ Stored only - Views are unsupported
  /// - OpenHarmony: ✅ Native ArkUI NODE_BORDER_WIDTH / NODE_BORDER_COLOR
  void setBorder(Color color, double width) {
    final colorPointer = color.allocNative();
    c.native_view_set_border(nativeHandle, colorPointer.ref, width);
    Color.freeNative(colorPointer);
  }

  /// Gets the border colour.
  ///
  /// **See also:** SetBorder() for platform availability.
  Color get borderColor {
    final raw = c.native_view_get_border_color(nativeHandle);
    return Color.fromNative(raw);
  }

  /// Gets the border width in logical points.
  ///
  /// **See also:** SetBorder() for platform availability.
  double get borderWidth {
    return c.native_view_get_border_width(nativeHandle);
  }

  /// Sets the corner radius in logical points.
  ///
  /// Non-positive or non-finite values restore square corners (`0.0`). Visually, radii exceeding `min(width, height) / 2` are clamped uniformly to `min(width, height) / 2` (forming a stadium capsule or circle rather than a stretched ellipse); GetCornerRadius() retains the requested non-negative value so subsequent frame resizes recompute the effective clamped radius automatically.
  ///
  /// Scope of corner radius:
  /// - Always rounds the view's own background (SetBackgroundColor()) and border (SetBorder()), even when IsClipToBounds() is false.
  /// - Clips the view's own drawing content (such as CanvasView paths) and subviews to the rounded boundary only when SetClipToBounds(true) is enabled (except on classic Win32 containers, where SetWindowRgn clips child HWNDs whenever radius &gt; 0).
  /// - Specialized continuous-corner paths (such as SwiftUI squircles) remain the responsibility of upper layers via CanvasView::SetPath().
  ///
  /// - `value`: Corner radius in logical points; values &lt;= 0 restore square corners.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported - CALayer cornerRadius (auto-clamped to min(w, h)/2); clips content and subviews when SetClipToBounds(true)
  /// - Windows: ⚠️ WinUI 3: ✅ Supported on containers, labels, CanvasView, and controls (clamped to min(w, h)/2); pairs with Composition rounded clip when SetClipToBounds(true). Classic Win32: ⚠️ Containers use SetWindowRgn (clamped to min(w, h)/2), which always clips child HWNDs even when IsClipToBounds() is false; CanvasView rounds background/border and clips paths when SetClipToBounds(true); other controls ignore it
  /// - Linux: ✅ Fully supported - GTK 4 CSS border-radius + GSK rounded clip and Cairo rounded clip on CanvasView; GTK 3 CSS border-radius on backgrounds/borders and Cairo rounded clip on CanvasView
  /// - Android: ⚠️ Stored only - Views are unsupported
  /// - iOS: ⚠️ Stored only - Views are unsupported
  /// - OpenHarmony: ✅ Native ArkUI NODE_BORDER_RADIUS
  set cornerRadius(double value) {
    c.native_view_set_corner_radius(nativeHandle, value);
  }

  /// Gets the corner radius in logical points.
  ///
  /// **See also:** SetCornerRadius() for platform availability.
  double get cornerRadius {
    return c.native_view_get_corner_radius(nativeHandle);
  }

  /// Sets the view opacity, clamped to \[0.0, 1.0\].
  ///
  /// Applied once as a group opacity across the view's background, border, drawing content (including CanvasView fills, gradients, and strokes), and subviews without double-compositing. Restoring `1.0` removes intermediate translucency cleanly. Non-finite values are ignored.
  ///
  /// - `value`: 0.0 is fully transparent; 1.0 is fully opaque (default).
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported - NSView alphaValue (CoreAnimation group opacity)
  /// - Windows: ✅ Fully supported - WinUI 3 UIElement.Opacity; classic Win32 WS_EX_LAYERED alpha (and atomic offscreen alpha blend on CanvasView)
  /// - Linux: ✅ Fully supported - gtk_widget_set_opacity (GTK 4 & GTK 3)
  /// - Android: ⚠️ Stored only - Views are unsupported
  /// - iOS: ⚠️ Stored only - Views are unsupported
  /// - OpenHarmony: ✅ Native ArkUI NODE_OPACITY
  set opacity(double value) {
    c.native_view_set_opacity(nativeHandle, value);
  }

  /// Gets the view opacity in \[0.0, 1.0\].
  ///
  /// **See also:** SetOpacity() for platform availability.
  double get opacity {
    return c.native_view_get_opacity(nativeHandle);
  }

  /// Sets whether subviews and drawing content are clipped to this view's bounds (respecting GetCornerRadius() when non-zero).
  ///
  /// When false (default), subviews may overflow the view's frame and rounded corners on backends that allow unclipped children; the view's own background and border remain bounded and rounded to GetCornerRadius(). When true, subviews and CanvasView drawing are clipped to the view's effective rounded or rectangular bounds while keeping the border's outer edge visible.
  ///
  /// Clipping is applied in the view's local coordinate space before SetTransform(), so scaling and rotation transform the clipped silhouette together with the view's content and subviews. Frame size changes update the clip bounds automatically, and resetting to false removes any active clip region completely.
  ///
  /// - `value`: true to clip to bounds; false by default.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported - CALayer masksToBounds (respects cornerRadius and applies before layer transform)
  /// - Windows: ⚠️ WinUI 3: ✅ UIElement.Clip + CompositionGeometricClip (CompositionRoundedRectangleGeometry) applied before RenderTransform while keeping container borders visible. Classic Win32: ⚠️ Child HWNDs are always clipped by the OS to their parent HWND client rect and SetWindowRgn even when false; CanvasView honours SetClipToBounds for rounded clipping of its vector drawing
  /// - Linux: ⚠️ GTK 4: ✅ gtk_widget_set_overflow(GTK_OVERFLOW_HIDDEN) clips subviews to the rounded padding box before CSS transform, and CanvasView clips in Cairo. GTK 3: ⚠️ Stored only for container subviews; CanvasView clips its Cairo drawing to rounded bounds when true
  /// - Android: ⚠️ Stored only - Views are unsupported
  /// - iOS: ⚠️ Stored only - Views are unsupported
  /// - OpenHarmony: ✅ Native ArkUI NODE_CLIP (clips children to NODE_BORDER_RADIUS)
  set isClipToBounds(bool value) {
    c.native_view_set_clip_to_bounds(nativeHandle, value);
  }

  /// Checks if subviews and content are clipped to bounds.
  ///
  /// **See also:** SetClipToBounds() for platform availability.
  bool get isClipToBounds {
    return c.native_view_is_clip_to_bounds(nativeHandle);
  }

  /// Sets whether this view participates in pointer hit testing.
  ///
  /// When false, pointer events pass through to underlying views.
  ///
  /// - `value`: true by default.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported - NSView hitTest: pass-through and event monitor filtering
  /// - Windows: ✅ Fully supported - WinUI 3 UIElement.IsHitTestVisible and Win32 WM_NCHITTEST HTTRANSPARENT
  /// - Linux: ⚠️ GTK 4 gtk_widget_set_can_target; event filtering on GTK 3
  /// - Android: ⚠️ Stored only - Views are unsupported
  /// - iOS: ⚠️ Stored only - Views are unsupported
  /// - OpenHarmony: ✅ Native ArkUI NODE_HIT_TEST_BEHAVIOR
  set isHitTestVisible(bool value) {
    c.native_view_set_hit_test_visible(nativeHandle, value);
  }

  /// Checks if this view participates in pointer hit testing.
  ///
  /// **See also:** SetHitTestVisible() for platform availability.
  bool get isHitTestVisible {
    return c.native_view_is_hit_test_visible(nativeHandle);
  }

  /// Sets whether this view receives hover events while its owning application or window is inactive.
  ///
  /// Useful for non-activating floating windows (Window::SetNonActivating(true)) that need ViewPointerEventKind::Enter, Leave, and Move while the app is in the background.
  ///
  /// - `value`: true to track hover even when inactive; false by default.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported - NSTrackingArea with NSTrackingActiveAlways
  /// - Windows: ✅ Fully supported - Win32/WinUI 3 deliver hover to inactive windows natively
  /// - Linux: ✅ Fully supported - GTK motion controllers deliver hover to inactive windows natively
  /// - Android: ⚠️ Stored only - Views are unsupported
  /// - iOS: ⚠️ Stored only - Views are unsupported
  /// - OpenHarmony: ⚠️ Stored only
  set isInactiveHoverEnabled(bool value) {
    c.native_view_set_inactive_hover_enabled(nativeHandle, value);
  }

  /// Checks if this view tracks hover events while inactive.
  ///
  /// **See also:** SetInactiveHoverEnabled() for platform availability.
  bool get isInactiveHoverEnabled {
    return c.native_view_is_inactive_hover_enabled(nativeHandle);
  }

  /// Applies a drop shadow to this view.
  ///
  /// - `color`: Shadow colour (alpha controls shadow opacity).
  /// - `radius`: Blur radius in logical points (&gt;= 0).
  /// - `offsetX`: Horizontal shadow offset in logical points.
  /// - `offsetY`: Vertical shadow offset in logical points (positive downwards).
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported - CALayer shadowColor / shadowOpacity / shadowRadius / shadowOffset
  /// - Windows: ⚠️ WinUI 3 ThemeShadow elevation; stored only on Win32 child HWNDs
  /// - Linux: ✅ Fully supported - CSS box-shadow via GtkCssProvider
  /// - Android: ⚠️ Stored only - Views are unsupported
  /// - iOS: ⚠️ Stored only - Views are unsupported
  /// - OpenHarmony: ⚠️ Stored only
  void setShadow(Color color, double radius, double offsetX, double offsetY) {
    final colorPointer = color.allocNative();
    c.native_view_set_shadow(
      nativeHandle,
      colorPointer.ref,
      radius,
      offsetX,
      offsetY,
    );
    Color.freeNative(colorPointer);
  }

  /// Removes any drop shadow applied by SetShadow().
  ///
  /// **See also:** SetShadow() for platform availability.
  void clearShadow() {
    c.native_view_clear_shadow(nativeHandle);
  }

  /// Checks if this view currently has a shadow configured.
  ///
  /// **See also:** SetShadow() for platform availability.
  bool get hasShadow {
    return c.native_view_has_shadow(nativeHandle);
  }

  /// Applies a 2D scale and rotation transform centred on the view.
  ///
  /// Around the view's geometric centre (`50% 50%`), scaling (`scale_x`, `scale_y`) is applied first along local axes, followed by clockwise rotation (`rotation_degrees`). The transform is applied after local clipping (SetClipToBounds() / SetCornerRadius()), so the clipped boundary scales and rotates together with the view's background, border, and subviews. Non-finite arguments are ignored.
  ///
  /// - `scaleX`: Horizontal scale factor (1.0 = unscaled).
  /// - `scaleY`: Vertical scale factor (1.0 = unscaled).
  /// - `rotationDegrees`: Clockwise rotation in degrees.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported - CALayer CATransform3D (scale then clockwise rotation around view centre, applied after masksToBounds)
  /// - Windows: ⚠️ WinUI 3: ✅ CompositeTransform around RenderTransformOrigin (0.5, 0.5) applied after local clip. Classic Win32: ❌ Stored only - Win32 child HWNDs do not support 2D affine transforms
  /// - Linux: ⚠️ GTK 4: ✅ CSS `transform: rotate(...) scale(...)` around widget centre applied after overflow clip. GTK 3: ❌ Stored only
  /// - Android: ⚠️ Stored only - Views are unsupported
  /// - iOS: ⚠️ Stored only - Views are unsupported
  /// - OpenHarmony: ✅ Native ArkUI NODE_SCALE / NODE_ROTATE
  void setTransform(double scaleX, double scaleY, double rotationDegrees) {
    c.native_view_set_transform(nativeHandle, scaleX, scaleY, rotationDegrees);
  }

  /// Resets the view transform to identity (scale 1, 1; rotation 0).
  ///
  /// **See also:** SetTransform() for platform availability.
  void resetTransform() {
    c.native_view_reset_transform(nativeHandle);
  }

  /// Sets the tooltip shown when the pointer rests on the view.
  ///
  /// - `value`: The text, or std::nullopt for none.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Native view tooltip.
  /// - Windows: ✅ Native tooltip for the selected view backend.
  /// - Linux: ✅ GTK tooltip.
  /// - Android: ❌ Stores the value without displaying it.
  /// - iOS: ❌ Stores the value without displaying it.
  /// - OpenHarmony: ⚠️ Native hover events and an API 18+ nonmodal SDK popup. The ContentSlot host must supply the companion NativeTooltipHost adapter. Empty text or std::nullopt clears the display. Calls require the owning UI thread. Hidden/disabled/detached views do not show pending tips.
  set tooltip(String? value) {
    final valueNative = value == null
        ? ffi.nullptr
        : value.toNativeUtf8().cast<ffi.Char>();
    c.native_view_set_tooltip(nativeHandle, valueNative);
    if (valueNative != ffi.nullptr) pkg_ffi.calloc.free(valueNative);
  }

  /// Gets the tooltip.
  ///
  /// Returns: The text set by SetTooltip(), or std::nullopt.
  String? get tooltip {
    final resultPointer = c.native_view_get_tooltip(nativeHandle);
    return NativeFfi.consumeCString(resultPointer);
  }

  /// Sets the mouse cursor shown while the pointer is over this view.
  ///
  /// Pass ViewCursor::Inherit to clear this view's cursor override and fall back to the nearest ancestor view's cursor (or the platform default). Moving between nested views activates the innermost non-Inherit cursor; hiding, detaching, or destroying a view or closing its window invalidates cursor regions so no stale cursor override remains.
  ///
  /// - `value`: The cursor shape to display over this view.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported - AppKit cursor rects and cursorUpdate tracking
  /// - Windows: ✅ Fully supported - Win32 WM_SETCURSOR and WinUI 3 ProtectedCursor
  /// - Linux: ✅ Fully supported - GTK 4 widget cursor and GTK 3 GdkWindow cursor
  /// - Android: ❌ Not applicable - Views are unsupported
  /// - iOS: ❌ Not applicable - Views are unsupported
  /// - OpenHarmony: ❌ Not applicable - Stored only without changing the pointer cursor
  set cursor(ViewCursor value) {
    c.native_view_set_cursor(nativeHandle, value.raw);
  }

  /// Gets the mouse cursor configured on this view.
  ///
  /// Returns: The cursor set by SetCursor(), or ViewCursor::Inherit by default.
  ///
  /// **See also:** SetCursor() for platform availability.
  ViewCursor get cursor {
    final raw = c.native_view_get_cursor(nativeHandle);
    return ViewCursor.fromValue(raw.value);
  }

  /// Sets the accessible name announced by assistive technologies.
  ///
  /// - `value`: The accessible label, or std::nullopt to restore the control's default accessible name.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Native NSAccessibility label.
  /// - Windows: ✅ MSAA / UI Automation accessible name for Win32 and WinUI 3.
  /// - Linux: ✅ ATK accessible object name.
  /// - Android: ❌ Stores the value without applying it.
  /// - iOS: ❌ Stores the value without applying it.
  /// - OpenHarmony: ✅ Native ArkUI NODE_ACCESSIBILITY_TEXT attribute.
  set accessibilityLabel(String? value) {
    final valueNative = value == null
        ? ffi.nullptr
        : value.toNativeUtf8().cast<ffi.Char>();
    c.native_view_set_accessibility_label(nativeHandle, valueNative);
    if (valueNative != ffi.nullptr) pkg_ffi.calloc.free(valueNative);
  }

  /// Gets the accessible name set on this view.
  ///
  /// Returns: The text set by SetAccessibilityLabel(), or std::nullopt.
  String? get accessibilityLabel {
    final resultPointer = c.native_view_get_accessibility_label(nativeHandle);
    return NativeFfi.consumeCString(resultPointer);
  }

  /// Gives the view keyboard focus. Ignored for views that cannot take focus, such as a container or a label.
  void focus() {
    c.native_view_focus(nativeHandle);
  }

  /// Takes keyboard focus away from the view.
  void blur() {
    c.native_view_blur(nativeHandle);
  }

  /// Checks whether this view currently holds control-level keyboard focus.
  ///
  /// This is a strictly read-only query that never activates the application or steals window/control focus. Control focus is distinct from top-level window focus (`Window::IsFocused()`) and application activation (`Application::IsActive()`):
  /// - macOS: Checks whether this control (or its active field editor) is its `NSWindow.firstResponder`; a window remembers its first responder even when unfocused, so combine with `Window::IsFocused()` to know whether the control is actively receiving keyboard input.
  /// - Windows (Classic Win32, `ViewBackend::Native`): Checks `GetFocus()` on the native child HWND (false when another window or app is focused).
  /// - Windows (WinUI 3, `ViewBackend::WinUI3`): Checks that this control is the focused element in its `XamlRoot` AND its `FocusState` is not `Unfocused` (agrees with `ViewFocusedEvent` / `ViewBlurredEvent` across windows).
  /// - Linux: Checks `gtk_widget_has_focus()` (GTK 3/4).
  ///
  /// Returns: true if this view currently holds control-level focus; false otherwise or on unsupported platforms.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported
  /// - Windows: ✅ Fully supported - Independent Classic Win32 and WinUI 3 queries
  /// - Linux: ✅ Fully supported
  /// - Android: ❌ Not applicable - Always returns false
  /// - iOS: ❌ Not applicable - Always returns false
  /// - OpenHarmony: ✅ Supported
  bool get isFocused {
    return c.native_view_is_focused(nativeHandle);
  }

  /// Queries the view or control's current presented interaction state.
  ///
  /// Reads native control state without synthesizing input or mutating the control. Each field distinguishes `ViewStateValue::Inactive` (currently false) from `ViewStateValue::NotApplicable` (state does not apply to this control kind) and `ViewStateValue::Unsupported` (active platform or backend cannot read this state natively, or the view is invalid). Control focus (`focused`) and window focus (`window_focused`) are reported separately.
  ///
  /// Transient `hovered` and `pressed` states never remain stale after control reuse, hiding, disabling, detaching, window deactivation, or destruction.
  ///
  /// Returns: A ViewInteractionState snapshot describing the current presented states; all fields are `ViewStateValue::Unsupported` when views are unsupported or the native control is unavailable.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported (AppKit) - Button, Checkbox, Toggle, and Picker report hovered, pressed, disabled, focused (NSWindow.firstResponder), window_focused (NSWindow.isKeyWindow), and control-specific checked or selected states.
  /// - Windows: ⚠️ Backend-specific - WinUI 3 fully supports Button, Checkbox, Toggle, and Picker (ButtonBase IsPointerOver/IsPressed, Control visual and pointer state, IsEnabled, FocusState, foreground window, IsChecked/IsOn, and SelectedIndex). Classic Win32 supports Button, Checkbox, and Toggle (WM_MOUSEMOVE/WM_MOUSELEAVE, BM_GETSTATE BST_PUSHED, IsWindowEnabled, GetFocus, GetForegroundWindow, BM_GETCHECK); classic Win32 Picker supports hovered, disabled, focused, window_focused, and selected (CB_GETCURSEL), and reports ViewStateValue::Unsupported for pressed.
  /// - Linux: ✅ Fully supported (GTK 4 / GTK 3) - Button, Checkbox, Toggle, and Picker report hovered (PRELIGHT), pressed (GTK 4 ACTIVE / passive pointer tracking), disabled (INSENSITIVE), focused (toplevel focus widget independent of window activation), window_focused (gtk_window_is_active), and checked or selected states.
  /// - Android: ❌ Not applicable - Views are unsupported; all fields return ViewStateValue::Unsupported.
  /// - iOS: ❌ Not applicable - Views are unsupported; all fields return ViewStateValue::Unsupported.
  /// - OpenHarmony: ⚠️ Partial - Native ArkUI nodes report hovered, disabled, focused, and window_focused where available and Unsupported for pressed; unbacked extended controls (Toggle, Checkbox, Picker) return Unsupported.
  ViewInteractionState get interactionState {
    final raw = c.native_view_get_interaction_state(nativeHandle);
    return ViewInteractionState.fromNative(raw);
  }

  /// Platform-specific native object behind this handle.
  ffi.Pointer<ffi.Void> get nativeObject =>
      c.native_view_get_native_object(nativeHandle);

  /// Registers [callback] for every `ViewEvent` this `View` emits.
  ///
  /// Delivered on the registering isolate, including events from native UI threads.
  /// The callback may return a Future; borrowed handles stay valid until it completes.
  /// Events queued before removal are skipped if their callback has not started.
  ListenerId addListener(FutureOr<void> Function(ViewEvent) callback) {
    final callable =
        ffi.NativeCallable<
          ffi.Void Function(
            ffi.Pointer<ffi.Void>,
            ffi.Uint64,
            ffi.Pointer<ffi.Void>,
          )
        >.listener((
          ffi.Pointer<ffi.Void> event,
          int delivery,
          ffi.Pointer<ffi.Void> _,
        ) {
          unawaited(
            NativeCallbacks.deliverEvent(
              delivery,
              () => event == ffi.nullptr
                  ? null
                  : ViewEvent.fromNative(
                      event.cast<c.native_view_event_t>().ref,
                    ),
              callback,
            ),
          );
        });
    return c.native_view_add_listener_async(
      nativeHandle,
      callable.nativeFunction.cast(),
      NativeCallbacks.userData(callable),
      NativeCallbacks.release,
    );
  }

  /// Unregisters a listener. Returns false if unknown.
  bool removeListener(ListenerId listenerId) =>
      c.native_view_remove_listener(nativeHandle, listenerId);
}

/// Read-only text.
///
/// **See also:** View for tree, geometry, layout and platform availability.
class Label extends View {
  /// Adopts a handle returned by the C API and releases it when this
  /// object becomes unreachable.
  Label.fromHandle(super.nativeHandle) : super.fromHandle();

  /// Wraps a handle owned elsewhere; releasing it stays the owner's job.
  Label.borrowed(super.nativeHandle) : super.borrowed();

  /// Creates a label.
  ///
  /// - `text`: Initial text.
  ///
  /// Returns `null` if the native side failed.
  static Label? create(String text) {
    final textNative = text.toNativeUtf8().cast<ffi.Char>();
    final handle = c.native_label_create(textNative);
    pkg_ffi.calloc.free(textNative);
    if (handle == 0) return null;
    return Label.fromHandle(handle);
  }

  /// Sets the text.
  ///
  /// - `value`: Any string; newlines start a new line.
  set text(String value) {
    final valueNative = value.toNativeUtf8().cast<ffi.Char>();
    c.native_label_set_text(nativeHandle, valueNative);
    pkg_ffi.calloc.free(valueNative);
  }

  /// Gets the text.
  ///
  /// Returns: The current text.
  String? get text {
    final resultPointer = c.native_label_get_text(nativeHandle);
    return NativeFfi.consumeCString(resultPointer);
  }

  /// Sets the text colour.
  ///
  /// - `value`: The colour; a zero alpha restores the platform default.
  set textColor(Color value) {
    final valuePointer = value.allocNative();
    c.native_label_set_text_color(nativeHandle, valuePointer.ref);
    Color.freeNative(valuePointer);
  }

  /// Gets the text colour.
  ///
  /// Returns: The colour set by SetTextColor(); transparent when at the default.
  Color get textColor {
    final raw = c.native_label_get_text_color(nativeHandle);
    return Color.fromNative(raw);
  }

  /// Sets the font size.
  ///
  /// - `value`: Size in points; 0 restores the platform default.
  set fontSize(double value) {
    c.native_label_set_font_size(nativeHandle, value);
  }

  /// Gets the font size.
  ///
  /// Returns: The size in points; 0 while at the platform default.
  double get fontSize {
    return c.native_label_get_font_size(nativeHandle);
  }

  /// Sets the font family name.
  ///
  /// - `value`: Family name (for example "Menlo" or "monospace"), or std::nullopt to restore the platform UI font.
  set fontFamily(String? value) {
    final valueNative = value == null
        ? ffi.nullptr
        : value.toNativeUtf8().cast<ffi.Char>();
    c.native_label_set_font_family(nativeHandle, valueNative);
    if (valueNative != ffi.nullptr) pkg_ffi.calloc.free(valueNative);
  }

  /// Gets the font family name.
  ///
  /// Returns: The family set by SetFontFamily(), or std::nullopt for the default.
  String? get fontFamily {
    final resultPointer = c.native_label_get_font_family(nativeHandle);
    return NativeFfi.consumeCString(resultPointer);
  }

  /// Sets the numeric font weight.
  ///
  /// - `value`: OpenType/CSS weight in 100..900 (400 regular, 700 bold); 0 restores the platform default weight.
  set fontWeight(int value) {
    c.native_label_set_font_weight(nativeHandle, value);
  }

  /// Gets the numeric font weight.
  ///
  /// Returns: The weight in 100..900, or 0 while at the platform default.
  int get fontWeight {
    return c.native_label_get_font_weight(nativeHandle);
  }

  /// Sets the horizontal placement of the text.
  ///
  /// - `value`: Start by default.
  set textAlignment(TextAlignment value) {
    c.native_label_set_text_alignment(nativeHandle, value.raw);
  }

  /// Gets the horizontal placement of the text.
  ///
  /// Returns: The alignment set by SetTextAlignment().
  TextAlignment get textAlignment {
    final raw = c.native_label_get_text_alignment(nativeHandle);
    return TextAlignment.fromValue(raw.value);
  }

  /// Sets the vertical placement of the text within the label's content box.
  ///
  /// The vertical alignment reference box is the label's frame inset by `GetTextLayoutMetrics().content_insets` (origin at the label's top-left corner, y growing downwards). Vertical offset is computed once for the entire laid-out text block without per-line cumulative drift, and normal line height preserves full descender clearance without clipping.
  ///
  /// - `value`: TextVerticalAlignment::Top by default.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported - Custom NSTextFieldCell drawing rect alignment
  /// - Windows: ✅ Fully supported - WinUI 3 TextBlock placement inside its host Canvas; classic Win32/GDI custom label paint path
  /// - Linux: ✅ Fully supported - GtkLabel yalign (0.0 / 0.5 / 1.0)
  /// - Android: ⚠️ Stored only - Views are unsupported
  /// - iOS: ⚠️ Stored only - Views are unsupported
  /// - OpenHarmony: ⚠️ Stored only - Native vertical alignment is not applied
  set textVerticalAlignment(TextVerticalAlignment value) {
    c.native_label_set_text_vertical_alignment(nativeHandle, value.raw);
  }

  /// Gets the vertical placement of the text.
  ///
  /// Returns: The vertical alignment set by SetTextVerticalAlignment(); TextVerticalAlignment::Top by default.
  ///
  /// **See also:** SetTextVerticalAlignment() for platform availability.
  TextVerticalAlignment get textVerticalAlignment {
    final raw = c.native_label_get_text_vertical_alignment(nativeHandle);
    return TextVerticalAlignment.fromValue(raw.value);
  }

  /// Queries the actual rendered text layout, baselines, ink bounds, content insets, and clipping margins of this label.
  ///
  /// Evaluates the label's current text or TextRun list, font, wrapping width, line limit, line height, line spacing, tracking, horizontal alignment, vertical alignment, border/control insets, rendering backend (GetBackend()), and owning window scale factor.
  ///
  /// All returned coordinates are in logical points relative to the label's frame top-left corner `(0, 0)` with y growing downwards. When the label has not yet been given a positive frame width, layout is measured unconstrained. See TextLayoutMetrics for rounding and failure semantics.
  ///
  /// Returns: Control-relative native layout metrics (`valid == false` on unsupported backends or when the native handle is unavailable).
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported - AppKit TextKit / CoreText matching NativeApiLabelCell
  /// - Windows: ✅ Fully supported - Classic Win32/GDI layout at window DPI for ViewBackend::Native; WinUI 3 TextBlock + DirectWrite for ViewBackend::WinUI3
  /// - Linux: ✅ Fully supported - GtkLabel PangoLayout extents and layout offsets
  /// - Android: ❌ Not implemented - Returns invalid TextLayoutMetrics (`valid == false`)
  /// - iOS: ❌ Not implemented - Returns invalid TextLayoutMetrics (`valid == false`)
  /// - OpenHarmony: ❌ Not implemented - Returns invalid TextLayoutMetrics (`valid == false`)
  TextLayoutMetrics get textLayoutMetrics {
    final raw = c.native_label_get_text_layout_metrics(nativeHandle);
    final result = TextLayoutMetrics.fromNative(raw);
    final rawPointer = pkg_ffi.calloc<c.native_text_layout_metrics_t>();
    rawPointer.ref = raw;
    c.native_text_layout_metrics_free(rawPointer);
    pkg_ffi.calloc.free(rawPointer);
    return result;
  }

  /// Sets the maximum number of lines displayed.
  ///
  /// - `value`: Maximum line count; values &lt;= 0 allow unlimited lines (default).
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported - NSTextField maximumNumberOfLines and TextKit layout
  /// - Windows: ✅ Fully supported - WinUI 3 TextBlock.MaxLines and classic Win32 GDI custom paint subclass
  /// - Linux: ✅ Fully supported - GtkLabel lines / Pango layout
  /// - Android: ⚠️ Stored only - Views are unsupported
  /// - iOS: ⚠️ Stored only - Views are unsupported
  /// - OpenHarmony: ✅ Native ArkUI NODE_TEXT_MAX_LINES
  set lineLimit(int value) {
    c.native_label_set_line_limit(nativeHandle, value);
  }

  /// Gets the maximum line count (0 means unlimited).
  ///
  /// **See also:** SetLineLimit() for platform availability.
  int get lineLimit {
    return c.native_label_get_line_limit(nativeHandle);
  }

  /// Sets where an ellipsis is inserted when text overflows the label's line limit and width.
  ///
  /// Truncation affects visual presentation only: GetText() always returns the full untruncated UTF-8 text, and assistive technologies continue to receive either the explicit SetAccessibilityLabel() override or the full untruncated text. Changing width, font, tracking, line limit, text, or truncation mode re-evaluates truncation cleanly without mutating the stored text, and widening the label so the full text fits removes any ellipsis. When GetLineLimit() is 0 (unlimited lines), text wraps normally without ellipsizing. Invalid enum values are normalized to TextTruncationMode::Tail.
  ///
  /// - `value`: Truncation mode (`TextTruncationMode::Tail` by default).
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported - Single-line without explicit newlines uses native NSTextField NSLineBreakByTruncatingHead / Middle / Tail / Clipping; multi-line Head / Middle and explicit-newline overflow use AppKit TextKit grapheme-safe layout while preserving GetText() and NSAccessibility value.
  /// - Windows: ✅ Fully supported on both backends independently - WinUI 3 uses native TextBlock TextTrimming (CharacterEllipsis / Clip) for single-paragraph Tail and None, and TextBlock-measured grapheme-safe display text for Head, Middle, and explicit-newline overflow while preserving GetText() and AutomationProperties.Name; classic Win32/GDI measures and draws grapheme-safe Tail / Head / Middle / None in its custom paint subclass while keeping full text on the HWND and MSAA/UIA.
  /// - Linux: ✅ Fully supported - Single-paragraph Tail / Head / Middle use native GtkLabel Pango ellipsize modes; None and multi-paragraph newline overflow use Pango-measured grapheme-safe clamping while preserving GetText() and GTK/ATK accessible name.
  /// - Android: ⚠️ Stored only - Views are unsupported.
  /// - iOS: ⚠️ Stored only - Views are unsupported.
  /// - OpenHarmony: ✅ Native ArkUI NODE_TEXT_OVERFLOW and NODE_TEXT_ELLIPSIS_MODE (start / center / end / clip) when line_limit &gt; 0.
  set truncationMode(TextTruncationMode value) {
    c.native_label_set_truncation_mode(nativeHandle, value.raw);
  }

  /// Gets the truncation mode applied when text overflows the label's line limit.
  ///
  /// Returns: The mode set by SetTruncationMode() (`TextTruncationMode::Tail` by default).
  ///
  /// **See also:** SetTruncationMode() for platform availability.
  TextTruncationMode get truncationMode {
    final raw = c.native_label_get_truncation_mode(nativeHandle);
    return TextTruncationMode.fromValue(raw.value);
  }

  /// Sets a fixed line height before additional line spacing.
  ///
  /// A small height may cause glyphs to overlap or be clipped. This setting affects the label, not independent calls to View::MeasureText.
  ///
  /// - `value`: Height in logical points. Zero restores natural line height. Negative or non-finite values are ignored. The default is zero.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fixed minimum and maximum paragraph line heights
  /// - Windows: ⚠️ WinUI 3 baseline distance after the first line; stored only on classic Win32/GDI (which uses native font line height)
  /// - Linux: ⚠️ Requires Pango 1.50 or newer. Stored only on older versions
  /// - Android: ⚠️ No-op - Views are unsupported
  /// - iOS: ⚠️ No-op - Views are unsupported
  /// - OpenHarmony: ⚠️ Stored only
  set lineHeight(double value) {
    c.native_label_set_line_height(nativeHandle, value);
  }

  /// Gets the requested line height, or zero for automatic sizing.
  ///
  /// **See also:** SetLineHeight() for platform availability.
  double get lineHeight {
    return c.native_label_get_line_height(nativeHandle);
  }

  /// Sets additional vertical spacing between lines in logical points.
  ///
  /// - `value`: Extra line spacing in logical points (0.0 by default).
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported - NSParagraphStyle lineSpacing
  /// - Windows: ✅ Fully supported - WinUI 3 TextBlock.LineHeight; custom GDI layout on classic Win32/GDI
  /// - Linux: ⚠️ Stored and applied when supported by Pango/GTK
  /// - Android: ⚠️ Stored only - Views are unsupported
  /// - iOS: ⚠️ Stored only - Views are unsupported
  /// - OpenHarmony: ⚠️ Stored only
  set lineSpacing(double value) {
    c.native_label_set_line_spacing(nativeHandle, value);
  }

  /// Gets the additional line spacing in logical points.
  ///
  /// **See also:** SetLineSpacing() for platform availability.
  double get lineSpacing {
    return c.native_label_get_line_spacing(nativeHandle);
  }

  /// Sets additional horizontal character spacing (tracking) in logical points.
  ///
  /// - `value`: Character spacing in logical points (0.0 by default).
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported - NSKernAttributeName
  /// - Windows: ✅ Fully supported - WinUI 3 TextBlock.CharacterSpacing; custom GDI layout (`SetTextCharacterExtra` / `ExtTextOutW`) on classic Win32/GDI
  /// - Linux: ✅ Fully supported - Pango letter-spacing attribute
  /// - Android: ⚠️ Stored only - Views are unsupported
  /// - iOS: ⚠️ Stored only - Views are unsupported
  /// - OpenHarmony: ✅ Native ArkUI NODE_TEXT_LETTER_SPACING
  set tracking(double value) {
    c.native_label_set_tracking(nativeHandle, value);
  }

  /// Gets the character spacing (tracking) in logical points.
  ///
  /// **See also:** SetTracking() for platform availability.
  double get tracking {
    return c.native_label_get_tracking(nativeHandle);
  }

  /// Displays rich multi-styled text composed from sequential runs.
  ///
  /// Replaces the label's content with the concatenation of `runs`, applying each run's font, colour, decoration, and tracking attributes. Passing an empty list clears the rich runs and sets empty text.
  ///
  /// - `runs`: Styled text segments in display order.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported - NSAttributedString on NSTextField
  /// - Windows: ✅ Fully supported - WinUI 3 TextBlock.Inlines(); custom GDI multi-run layout on classic Win32/GDI
  /// - Linux: ✅ Fully supported - PangoAttrList on GtkLabel
  /// - Android: ❌ Not applicable - Views are unsupported
  /// - iOS: ❌ Not applicable - Views are unsupported
  /// - OpenHarmony: ⚠️ Concatenated plain text via NODE_TEXT_CONTENT
  void setTextRuns(List<TextRun> runs) {
    final runsItemPointers = [for (final item in runs) item.allocNative()];
    final runsBuffer = runs.isEmpty
        ? ffi.nullptr.cast<c.native_text_run_t>()
        : pkg_ffi.calloc<c.native_text_run_t>(runs.length);
    for (var i = 0; i < runs.length; i++) {
      runsBuffer[i] = runsItemPointers[i].ref;
    }
    c.native_label_set_text_runs(nativeHandle, runsBuffer, runs.length);
    for (final itemPointer in runsItemPointers) {
      TextRun.freeNative(itemPointer);
    }
    if (runsBuffer != ffi.nullptr) {
      pkg_ffi.calloc.free(runsBuffer);
    }
  }

  /// Clears any rich text runs applied by SetTextRuns(), restoring plain label text rendering.
  ///
  /// **See also:** SetTextRuns() for platform availability.
  void clearTextRuns() {
    c.native_label_clear_text_runs(nativeHandle);
  }
}

/// A push button. Emits ButtonClickedEvent.
///
/// **See also:** View for tree, geometry, layout and platform availability.
class Button extends View {
  /// Adopts a handle returned by the C API and releases it when this
  /// object becomes unreachable.
  Button.fromHandle(super.nativeHandle) : super.fromHandle();

  /// Wraps a handle owned elsewhere; releasing it stays the owner's job.
  Button.borrowed(super.nativeHandle) : super.borrowed();

  /// Creates a button.
  ///
  /// - `text`: Initial title.
  ///
  /// Returns `null` if the native side failed.
  static Button? create(String text) {
    final textNative = text.toNativeUtf8().cast<ffi.Char>();
    final handle = c.native_button_create(textNative);
    pkg_ffi.calloc.free(textNative);
    if (handle == 0) return null;
    return Button.fromHandle(handle);
  }

  /// Sets the title.
  ///
  /// - `value`: The title.
  set text(String value) {
    final valueNative = value.toNativeUtf8().cast<ffi.Char>();
    c.native_button_set_text(nativeHandle, valueNative);
    pkg_ffi.calloc.free(valueNative);
  }

  /// Gets the title.
  ///
  /// Returns: The current title.
  String? get text {
    final resultPointer = c.native_button_get_text(nativeHandle);
    return NativeFfi.consumeCString(resultPointer);
  }

  /// Sets the font size.
  ///
  /// - `value`: Size in points; 0 restores the platform default.
  set fontSize(double value) {
    c.native_button_set_font_size(nativeHandle, value);
  }

  /// Gets the font size.
  ///
  /// Returns: The size in points; 0 while at the platform default.
  double get fontSize {
    return c.native_button_get_font_size(nativeHandle);
  }

  /// Sets the font family name.
  ///
  /// - `value`: Family name (for example "Menlo" or "monospace"), or std::nullopt to restore the platform UI font.
  set fontFamily(String? value) {
    final valueNative = value == null
        ? ffi.nullptr
        : value.toNativeUtf8().cast<ffi.Char>();
    c.native_button_set_font_family(nativeHandle, valueNative);
    if (valueNative != ffi.nullptr) pkg_ffi.calloc.free(valueNative);
  }

  /// Gets the font family name.
  ///
  /// Returns: The family set by SetFontFamily(), or std::nullopt for the default.
  String? get fontFamily {
    final resultPointer = c.native_button_get_font_family(nativeHandle);
    return NativeFfi.consumeCString(resultPointer);
  }

  /// Sets the numeric font weight.
  ///
  /// - `value`: OpenType/CSS weight in 100..900 (400 regular, 700 bold); 0 restores the platform default weight.
  set fontWeight(int value) {
    c.native_button_set_font_weight(nativeHandle, value);
  }

  /// Gets the numeric font weight.
  ///
  /// Returns: The weight in 100..900, or 0 while at the platform default.
  int get fontWeight {
    return c.native_button_get_font_weight(nativeHandle);
  }
}

/// Text entry. Emits TextFieldChangedEvent as the user types and TextFieldSubmittedEvent on Enter (single-line only).
///
/// **See also:** View for tree, geometry, layout and platform availability.
class TextField extends View {
  /// Adopts a handle returned by the C API and releases it when this
  /// object becomes unreachable.
  TextField.fromHandle(super.nativeHandle) : super.fromHandle();

  /// Wraps a handle owned elsewhere; releasing it stays the owner's job.
  TextField.borrowed(super.nativeHandle) : super.borrowed();

  /// Creates a text field.
  ///
  /// - `text`: Initial text.
  ///
  /// Returns `null` if the native side failed.
  static TextField? create(String text) {
    final textNative = text.toNativeUtf8().cast<ffi.Char>();
    final handle = c.native_text_field_create(textNative);
    pkg_ffi.calloc.free(textNative);
    if (handle == 0) return null;
    return TextField.fromHandle(handle);
  }

  /// Sets the text. Does not emit TextFieldChangedEvent.
  ///
  /// - `value`: The text.
  set text(String value) {
    final valueNative = value.toNativeUtf8().cast<ffi.Char>();
    c.native_text_field_set_text(nativeHandle, valueNative);
    pkg_ffi.calloc.free(valueNative);
  }

  /// Gets the text.
  ///
  /// Returns: The current text, including what the user has typed.
  String? get text {
    final resultPointer = c.native_text_field_get_text(nativeHandle);
    return NativeFfi.consumeCString(resultPointer);
  }

  /// Sets the text colour.
  ///
  /// - `value`: The colour; a zero alpha restores the platform default.
  set textColor(Color value) {
    final valuePointer = value.allocNative();
    c.native_text_field_set_text_color(nativeHandle, valuePointer.ref);
    Color.freeNative(valuePointer);
  }

  /// Gets the text colour.
  ///
  /// Returns: The colour set by SetTextColor(); transparent when at the default.
  Color get textColor {
    final raw = c.native_text_field_get_text_color(nativeHandle);
    return Color.fromNative(raw);
  }

  /// Sets the font size.
  ///
  /// - `value`: Size in points; 0 restores the platform default.
  set fontSize(double value) {
    c.native_text_field_set_font_size(nativeHandle, value);
  }

  /// Gets the font size.
  ///
  /// Returns: The size in points; 0 while at the platform default.
  double get fontSize {
    return c.native_text_field_get_font_size(nativeHandle);
  }

  /// Sets the font family name.
  ///
  /// - `value`: Family name (for example "Menlo" or "monospace"), or std::nullopt to restore the platform UI font.
  set fontFamily(String? value) {
    final valueNative = value == null
        ? ffi.nullptr
        : value.toNativeUtf8().cast<ffi.Char>();
    c.native_text_field_set_font_family(nativeHandle, valueNative);
    if (valueNative != ffi.nullptr) pkg_ffi.calloc.free(valueNative);
  }

  /// Gets the font family name.
  ///
  /// Returns: The family set by SetFontFamily(), or std::nullopt for the default.
  String? get fontFamily {
    final resultPointer = c.native_text_field_get_font_family(nativeHandle);
    return NativeFfi.consumeCString(resultPointer);
  }

  /// Sets the numeric font weight.
  ///
  /// - `value`: OpenType/CSS weight in 100..900 (400 regular, 700 bold); 0 restores the platform default weight.
  set fontWeight(int value) {
    c.native_text_field_set_font_weight(nativeHandle, value);
  }

  /// Gets the numeric font weight.
  ///
  /// Returns: The weight in 100..900, or 0 while at the platform default.
  int get fontWeight {
    return c.native_text_field_get_font_weight(nativeHandle);
  }

  /// Sets the horizontal placement of the text.
  ///
  /// - `value`: Start by default.
  set textAlignment(TextAlignment value) {
    c.native_text_field_set_text_alignment(nativeHandle, value.raw);
  }

  /// Gets the horizontal placement of the text.
  ///
  /// Returns: The alignment set by SetTextAlignment().
  TextAlignment get textAlignment {
    final raw = c.native_text_field_get_text_alignment(nativeHandle);
    return TextAlignment.fromValue(raw.value);
  }

  /// Sets the hint shown while the field is empty.
  ///
  /// - `value`: The hint, or std::nullopt for none.
  set placeholder(String? value) {
    final valueNative = value == null
        ? ffi.nullptr
        : value.toNativeUtf8().cast<ffi.Char>();
    c.native_text_field_set_placeholder(nativeHandle, valueNative);
    if (valueNative != ffi.nullptr) pkg_ffi.calloc.free(valueNative);
  }

  /// Gets the hint shown while the field is empty.
  ///
  /// Returns: The hint set by SetPlaceholder(), or std::nullopt.
  String? get placeholder {
    final resultPointer = c.native_text_field_get_placeholder(nativeHandle);
    return NativeFfi.consumeCString(resultPointer);
  }

  /// Sets whether the user can change the text.
  ///
  /// - `value`: false makes the field read-only but still selectable.
  set isEditable(bool value) {
    c.native_text_field_set_editable(nativeHandle, value);
  }

  /// Checks if the user can change the text.
  ///
  /// Returns: true unless SetEditable(false) was called.
  bool get isEditable {
    return c.native_text_field_is_editable(nativeHandle);
  }

  /// Sets password entry: the glyphs are masked.
  ///
  /// - `value`: true to mask the text.
  ///
  /// **Note:** OpenHarmony ignores this call on a multi-line field; its public TextArea input types do not include password entry.
  set isSecure(bool value) {
    c.native_text_field_set_secure(nativeHandle, value);
  }

  /// Checks if the text is masked.
  ///
  /// Returns: true after SetSecure(true).
  bool get isSecure {
    return c.native_text_field_is_secure(nativeHandle);
  }

  /// Sets multi-line editing. Enter then inserts a newline instead of emitting TextFieldSubmittedEvent.
  ///
  /// - `value`: true for a multi-line field.
  ///
  /// **Note:** OpenHarmony ignores enabling multi-line while secure input is active. Otherwise it replaces the native input node, preserving the View id, text, appearance and tree position. Native focus and selection reset.
  set isMultiline(bool value) {
    c.native_text_field_set_multiline(nativeHandle, value);
  }

  /// Checks if the field is multi-line.
  ///
  /// Returns: true after SetMultiline(true).
  bool get isMultiline {
    return c.native_text_field_is_multiline(nativeHandle);
  }

  /// Sets whether the field draws its standard system border and bezel.
  ///
  /// - `value`: true for the standard border (the default), false for a chromeless field embedded inside custom host drawing.
  set isBordered(bool value) {
    c.native_text_field_set_bordered(nativeHandle, value);
  }

  /// Checks if the field draws its standard system border.
  ///
  /// Returns: true unless SetBordered(false) was called.
  bool get isBordered {
    return c.native_text_field_is_bordered(nativeHandle);
  }

  /// Sets the text selection or caret position in UTF-16 code units.
  ///
  /// Out-of-bounds offsets are clamped to the current text length.
  ///
  /// - `value`: Start offset and selection length in UTF-16 code units.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Supported while the field is being edited (has an active field editor).
  /// - Windows: ✅ Fully supported on Win32 and WinUI 3.
  /// - Linux: ✅ Fully supported on single-line and multi-line fields.
  /// - Android: ❌ Not applicable - Ignored.
  /// - iOS: ❌ Not applicable - Ignored.
  /// - OpenHarmony: ❌ Not implemented - Ignored.
  set selection(TextRange value) {
    final valuePointer = value.allocNative();
    c.native_text_field_set_selection(nativeHandle, valuePointer.ref);
    TextRange.freeNative(valuePointer);
  }

  /// Gets the current text selection or caret range in UTF-16 code units.
  ///
  /// Returns: The selected range, or `{0, 0}` when unavailable.
  ///
  /// **See also:** SetSelection() for platform availability.
  TextRange get selection {
    final raw = c.native_text_field_get_selection(nativeHandle);
    return TextRange.fromNative(raw);
  }

  /// Checks if an input method (IME) composition is currently active.
  ///
  /// Returns: true while uncommitted IME preedit text is present, false otherwise.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Checks NSTextInputClient hasMarkedText on the active field editor.
  /// - Windows: ✅ Checks IMM32 composition string on Win32; false on WinUI 3.
  /// - Linux: ⚠️ Tracks GTK preedit state on single-line entries.
  /// - Android: ❌ Always false.
  /// - iOS: ❌ Always false.
  /// - OpenHarmony: ❌ Always false.
  bool get isComposing {
    return c.native_text_field_is_composing(nativeHandle);
  }
}

/// A wrapping, scrolling plain-text editor. Tab and Shift+Tab navigate focus and Escape stays available to the host. Use SetAccessibilityLabel for the spoken name and SetAccessibilityIdentifier for automation.
///
/// ```cpp
/// auto editor = std::make_shared<TextView>("Notes");
/// editor->SetSubmitMode(TextViewSubmitMode::CommandReturn);
/// editor->Focus();
/// editor->SelectAll();
/// ```
///
/// **Note:** Platform availability:
/// - macOS: ✅ NSTextView in a scrolling document.
/// - Windows: ⚠️ WinUI 3 TextBox or multiline EDIT with native line spacing. Classic EDIT uses system selection colors and lacks automation identifiers.
/// - Linux: ✅ GtkTextView with GTK 4. GTK 3 uses native line spacing.
/// - Android: ❌ No editor.
/// - iOS: ❌ No editor.
/// - OpenHarmony: ❌ No editor.
class TextView extends View {
  /// Adopts a handle returned by the C API and releases it when this
  /// object becomes unreachable.
  TextView.fromHandle(super.nativeHandle) : super.fromHandle();

  /// Wraps a handle owned elsewhere; releasing it stays the owner's job.
  TextView.borrowed(super.nativeHandle) : super.borrowed();

  /// Creates a multiline editor with initial UTF-8 text.
  ///
  /// Returns `null` if the native side failed.
  static TextView? create(String text) {
    final textNative = text.toNativeUtf8().cast<ffi.Char>();
    final handle = c.native_text_view_create(textNative);
    pkg_ffi.calloc.free(textNative);
    if (handle == 0) return null;
    return TextView.fromHandle(handle);
  }

  /// Replaces the document without emitting a user edit.
  set text(String value) {
    final valueNative = value.toNativeUtf8().cast<ffi.Char>();
    c.native_text_view_set_text(nativeHandle, valueNative);
    pkg_ffi.calloc.free(valueNative);
  }

  /// Returns the UTF-8 document.
  String? get text {
    final resultPointer = c.native_text_view_get_text(nativeHandle);
    return NativeFfi.consumeCString(resultPointer);
  }

  /// Sets whether typing and pasting are allowed.
  set isEditable(bool value) {
    c.native_text_view_set_editable(nativeHandle, value);
  }

  /// Returns whether typing and pasting are allowed.
  bool get isEditable {
    return c.native_text_view_is_editable(nativeHandle);
  }

  /// Sets whether read-only text can be focused and selected.
  set isSelectable(bool value) {
    c.native_text_view_set_selectable(nativeHandle, value);
  }

  /// Returns whether read-only text can be focused and selected.
  bool get isSelectable {
    return c.native_text_view_is_selectable(nativeHandle);
  }

  /// Sets the font size in logical pixels, greater than zero.
  set fontSize(double value) {
    c.native_text_view_set_font_size(nativeHandle, value);
  }

  /// Returns the font size in logical pixels, greater than zero.
  double get fontSize {
    return c.native_text_view_get_font_size(nativeHandle);
  }

  /// Sets the line height in logical pixels, zero for natural spacing.
  set lineHeight(double value) {
    c.native_text_view_set_line_height(nativeHandle, value);
  }

  /// Returns the line height in logical pixels, zero for natural spacing.
  double get lineHeight {
    return c.native_text_view_get_line_height(nativeHandle);
  }

  /// Sets the selection background color.
  set selectionColor(Color value) {
    final valuePointer = value.allocNative();
    c.native_text_view_set_selection_color(nativeHandle, valuePointer.ref);
    Color.freeNative(valuePointer);
  }

  /// Returns the selection background color.
  Color get selectionColor {
    final raw = c.native_text_view_get_selection_color(nativeHandle);
    return Color.fromNative(raw);
  }

  /// Sets the hint, hidden during composition.
  set placeholder(String? value) {
    final valueNative = value == null
        ? ffi.nullptr
        : value.toNativeUtf8().cast<ffi.Char>();
    c.native_text_view_set_placeholder(nativeHandle, valueNative);
    if (valueNative != ffi.nullptr) pkg_ffi.calloc.free(valueNative);
  }

  /// Returns the hint, hidden during composition.
  String? get placeholder {
    final resultPointer = c.native_text_view_get_placeholder(nativeHandle);
    return NativeFfi.consumeCString(resultPointer);
  }

  /// Sets the hint text color.
  set placeholderColor(Color value) {
    final valuePointer = value.allocNative();
    c.native_text_view_set_placeholder_color(nativeHandle, valuePointer.ref);
    Color.freeNative(valuePointer);
  }

  /// Returns the hint text color.
  Color get placeholderColor {
    final raw = c.native_text_view_get_placeholder_color(nativeHandle);
    return Color.fromNative(raw);
  }

  /// Sets whether the hint wraps or truncates to one line.
  set isPlaceholderWrapped(bool value) {
    c.native_text_view_set_placeholder_wrapped(nativeHandle, value);
  }

  /// Returns whether the hint wraps or truncates to one line.
  bool get isPlaceholderWrapped {
    return c.native_text_view_is_placeholder_wrapped(nativeHandle);
  }

  /// Sets which Return shortcut submits outside IME composition.
  set submitMode(TextViewSubmitMode value) {
    c.native_text_view_set_submit_mode(nativeHandle, value.raw);
  }

  /// Returns which Return shortcut submits outside IME composition.
  TextViewSubmitMode get submitMode {
    final raw = c.native_text_view_get_submit_mode(nativeHandle);
    return TextViewSubmitMode.fromValue(raw.value);
  }

  /// Sets the automation identifier, independent of the accessibility label.
  set accessibilityIdentifier(String? value) {
    final valueNative = value == null
        ? ffi.nullptr
        : value.toNativeUtf8().cast<ffi.Char>();
    c.native_text_view_set_accessibility_identifier(nativeHandle, valueNative);
    if (valueNative != ffi.nullptr) pkg_ffi.calloc.free(valueNative);
  }

  /// Returns the automation identifier, independent of the accessibility label.
  String? get accessibilityIdentifier {
    final resultPointer = c.native_text_view_get_accessibility_identifier(
      nativeHandle,
    );
    return NativeFfi.consumeCString(resultPointer);
  }

  /// Returns false when the input method has no marked text.
  bool get isComposing {
    return c.native_text_view_is_composing(nativeHandle);
  }

  /// Selects all text when selectable, including in read-only mode.
  void selectAll() {
    c.native_text_view_select_all(nativeHandle);
  }

  /// Returns the laid-out content height in logical pixels.
  double get contentHeight {
    return c.native_text_view_get_content_height(nativeHandle);
  }
}

/// Shows an Image, scaled to fit while keeping its aspect ratio.
///
/// **See also:** View for tree, geometry, layout and platform availability.
class ImageView extends View {
  /// Adopts a handle returned by the C API and releases it when this
  /// object becomes unreachable.
  ImageView.fromHandle(super.nativeHandle) : super.fromHandle();

  /// Wraps a handle owned elsewhere; releasing it stays the owner's job.
  ImageView.borrowed(super.nativeHandle) : super.borrowed();

  /// Creates an empty image view.
  ///
  /// Returns `null` if the native side failed.
  static ImageView? create() {
    final handle = c.native_image_view_create();
    if (handle == 0) return null;
    return ImageView.fromHandle(handle);
  }

  /// Sets the image to show.
  ///
  /// - `value`: The image, or nullptr to show nothing.
  set image(Image? value) {
    c.native_image_view_set_image(nativeHandle, value?.nativeHandle ?? 0);
  }

  /// Gets the image shown.
  ///
  /// Returns: The image set by SetImage(), or nullptr.
  Image? get image {
    final handle = c.native_image_view_get_image(nativeHandle);
    if (handle == 0) return null;
    return Image.fromHandle(handle);
  }
}
