// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

// ignore_for_file: unused_import, unnecessary_import

import 'dart:async';

import 'foundation/color.dart';
import 'foundation/event_request.dart';
import 'foundation/geometry.dart';
import 'image.dart';
import 'window.dart';
import 'support.dart';
import 'unsupported.dart';

/// Unique identifier for a view instance. Shared by every View subclass.
typedef ViewId = int;

/// How a View places its subviews.
enum ViewLayout {
  /// Subviews keep the frame given by View::SetFrame(). The default.
  absolute(0),

  /// Left to right. SetSpacing() separates neighbours, SetPadding() insets the whole row from the container's edges.
  row(1),

  /// Top to bottom, with the same knobs as Row.
  column(2);

  /// Creates a [ViewLayout] with its native integer [value].
  const ViewLayout(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [ViewLayout] matching [value], falling back to [ViewLayout.absolute].
  static ViewLayout fromValue(int value) => switch (value) {
    0 => ViewLayout.absolute,
    1 => ViewLayout.row,
    2 => ViewLayout.column,
    _ => ViewLayout.absolute,
  };
}

/// Cross-axis placement of a subview inside a Row or Column.
enum ViewAlignment {
  /// The subview fills the cross axis. The default.
  stretch(0),

  /// Top of a Row, left of a Column.
  start(1),

  /// Centred on the cross axis.
  center(2),

  /// Bottom of a Row, right of a Column.
  end(3);

  /// Creates a [ViewAlignment] with its native integer [value].
  const ViewAlignment(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [ViewAlignment] matching [value], falling back to [ViewAlignment.stretch].
  static ViewAlignment fromValue(int value) => switch (value) {
    0 => ViewAlignment.stretch,
    1 => ViewAlignment.start,
    2 => ViewAlignment.center,
    3 => ViewAlignment.end,
    _ => ViewAlignment.stretch,
  };
}

/// Horizontal placement of text inside a Label or TextField.
enum TextAlignment {
  /// Leading edge: left in left-to-right locales.
  start(0),

  /// Centred.
  center(1),

  /// Trailing edge: right in left-to-right locales.
  end(2);

  /// Creates a [TextAlignment] with its native integer [value].
  const TextAlignment(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [TextAlignment] matching [value], falling back to [TextAlignment.start].
  static TextAlignment fromValue(int value) => switch (value) {
    0 => TextAlignment.start,
    1 => TextAlignment.center,
    2 => TextAlignment.end,
    _ => TextAlignment.start,
  };
}

/// Mouse cursor shape associated with a View.
///
/// Inherit defers to the enclosing parent view's cursor (or the platform default arrow when no ancestor specifies a cursor).
enum ViewCursor {
  /// Inherit the parent view's cursor, or use the platform default. The default.
  inherit(0),

  /// Standard pointing arrow cursor.
  default_(1),

  /// Interactive pointing hand (link / clickable control).
  pointer(2),

  /// Text I-beam insertion cursor.
  text(3),

  /// Crosshair selection cursor.
  crosshair(4),

  /// Open hand (grabbable).
  grab(5),

  /// Closed hand (actively dragging).
  grabbing(6),

  /// Horizontal resize cursor (left-right, e.g. vertical split divider).
  resizeHorizontal(7),

  /// Vertical resize cursor (up-down, e.g. horizontal split divider).
  resizeVertical(8),

  /// Action not allowed / forbidden cursor.
  notAllowed(9);

  /// Creates a [ViewCursor] with its native integer [value].
  const ViewCursor(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [ViewCursor] matching [value], falling back to [ViewCursor.inherit].
  static ViewCursor fromValue(int value) => switch (value) {
    0 => ViewCursor.inherit,
    1 => ViewCursor.default_,
    2 => ViewCursor.pointer,
    3 => ViewCursor.text,
    4 => ViewCursor.crosshair,
    5 => ViewCursor.grab,
    6 => ViewCursor.grabbing,
    7 => ViewCursor.resizeHorizontal,
    8 => ViewCursor.resizeVertical,
    9 => ViewCursor.notAllowed,
    _ => ViewCursor.inherit,
  };
}

/// Which toolkit draws a view's controls.
///
/// A view keeps the backend it was created with. Views of different backends cannot be put in one tree: View::AddSubview() ignores such a subview.
enum ViewBackend {
  /// The platform's own controls: AppKit on macOS, Win32 common controls on Windows, GTK 3 on Linux.
  native(0),

  /// WinUI 3 (Windows App SDK) XAML controls. Windows builds with NATIVEAPI_ENABLE_WINUI3 only, where it is the default, as for menus. A window's root view is then a XAML Island covering its content area, and GetNativeObject() of a control returns its XAML element as an IInspectable*.
  winUi3(1);

  /// Creates a [ViewBackend] with its native integer [value].
  const ViewBackend(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [ViewBackend] matching [value], falling back to [ViewBackend.native].
  static ViewBackend fromValue(int value) => switch (value) {
    0 => ViewBackend.native,
    1 => ViewBackend.winUi3,
    _ => ViewBackend.native,
  };
}

/// Kind of pointer interaction reported by ViewPointerEvent.
enum ViewPointerEventKind {
  /// Primary button pressed down.
  down(0),

  /// Pointer moved while hovering or dragging.
  move(1),

  /// Primary button released.
  up(2),

  /// Pointer interaction was cancelled by the system.
  cancel(3),

  /// Pointer entered the view's hit-test area.
  enter(4),

  /// Pointer left the view's hit-test area.
  leave(5),

  /// Secondary (right) button pressed down.
  secondaryDown(6);

  /// Creates a [ViewPointerEventKind] with its native integer [value].
  const ViewPointerEventKind(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [ViewPointerEventKind] matching [value], falling back to [ViewPointerEventKind.down].
  static ViewPointerEventKind fromValue(int value) => switch (value) {
    0 => ViewPointerEventKind.down,
    1 => ViewPointerEventKind.move,
    2 => ViewPointerEventKind.up,
    3 => ViewPointerEventKind.cancel,
    4 => ViewPointerEventKind.enter,
    5 => ViewPointerEventKind.leave,
    6 => ViewPointerEventKind.secondaryDown,
    _ => ViewPointerEventKind.down,
  };
}

/// Return key handling outside marked text.
enum TextViewSubmitMode {
  /// Always insert a newline.
  newline(0),

  /// Plain Return submits. Shift+Return inserts a newline.
  return_(1),

  /// Command+Return on macOS, Ctrl+Return elsewhere.
  commandReturn(2);

  /// Creates a [TextViewSubmitMode] with its native integer [value].
  const TextViewSubmitMode(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [TextViewSubmitMode] matching [value], falling back to [TextViewSubmitMode.newline].
  static TextViewSubmitMode fromValue(int value) => switch (value) {
    0 => TextViewSubmitMode.newline,
    1 => TextViewSubmitMode.return_,
    2 => TextViewSubmitMode.commandReturn,
    _ => TextViewSubmitMode.newline,
  };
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
          other.tracking == tracking);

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
  );

  @override
  String toString() =>
      'TextMeasureOptions(fontFamily: $fontFamily, fontSize: $fontSize, fontWeight: $fontWeight, italic: $italic, maxWidth: $maxWidth, lineLimit: $lineLimit, lineSpacing: $lineSpacing, tracking: $tracking)';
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
}

/// Base class for every view event. Carries the id of the view it concerns.
sealed class ViewEvent {
  /// Creates a [ViewEvent].
  const ViewEvent();

  ViewId get viewId;
}

/// A focusable view gained keyboard focus.
final class ViewFocusedEvent extends ViewEvent {
  /// Creates a [ViewFocusedEvent].
  const ViewFocusedEvent({required this.viewId});

  @override
  final ViewId viewId;
}

/// A focusable view lost keyboard focus.
final class ViewBlurredEvent extends ViewEvent {
  /// Creates a [ViewBlurredEvent].
  const ViewBlurredEvent({required this.viewId});

  @override
  final ViewId viewId;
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
class View {
  /// Adopts a handle returned by the C API and releases it when this
  /// object becomes unreachable.
  View.fromHandle(this.nativeHandle);

  /// Wraps a handle owned elsewhere; releasing it stays the owner's job.
  View.borrowed(this.nativeHandle);

  /// The underlying handle-table entry.
  final int nativeHandle;

  /// Releases the Dart wrapper handle now instead of waiting for garbage
  /// collection.
  ///
  /// When wrapping an existing native object owned by the host (such as a
  /// Flutter window), this releases only the wrapper and its listeners and
  /// does not close or destroy the underlying native object.
  void dispose() => unsupported();

  /// Creates an empty container.
  ///
  /// Returns `null` if the native side failed.
  static View? create() => unsupported();

  /// Checks if views are available on this platform.
  ///
  /// Returns: false on Android and iOS. On OpenHarmony, requires the initialized ArkTS UI thread and the native ArkUI node API; creating views also requires an attached host window and its UI context.
  static bool isSupported() => unsupported();

  /// Checks if a backend is available on this platform and build.
  ///
  /// Returns: true for Native wherever views are supported; true for WinUI3 only in a Windows build with NATIVEAPI_ENABLE_WINUI3. Whether the Windows App Runtime can actually start is known only when a view is created.
  static bool isBackendSupported(ViewBackend backend) => unsupported();

  /// Sets the backend of views created from now on, on every thread.
  ///
  /// Views that exist keep theirs.
  ///
  /// Returns: false, changing nothing, when `backend` is not supported.
  static bool setDefaultBackend(ViewBackend backend) => unsupported();

  /// Gets the backend new views are created with.
  ///
  /// Returns: WinUI3 in a Windows build with NATIVEAPI_ENABLE_WINUI3 until SetDefaultBackend() says otherwise; Native everywhere else.
  static ViewBackend getDefaultBackend() => unsupported();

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
  static void beginUpdates() => unsupported();

  /// Ends a batch, applying pending layout at the outermost boundary.
  ///
  /// An unmatched call is ignored. Win32 repaint is scheduled, never forced synchronously, so callers can finish publishing their own drawing first.
  ///
  /// - `redraw`: Whether the outermost call requests Win32 geometry and visibility repaint. Pass false when a host renderer publishes its own damage. Inner calls do not change the outer call's choice. Other backends retain their native paint scheduling.
  ///
  /// **See also:** BeginUpdates() for platform availability and pairing requirements.
  static void endUpdates(bool redraw) => unsupported();

  /// Checks if this UI thread has an open view update batch.
  ///
  /// Returns: true between BeginUpdates() and its matching EndUpdates().
  static bool isUpdating() => unsupported();

  /// Applies multiple view frames inside a single update transaction.
  ///
  /// Resolves each entry's `view_id` against currently live views and applies SetFrame() inside a BeginUpdates() / EndUpdates() batch. Unknown or already-destroyed view IDs are safely ignored.
  ///
  /// - `updates`: Frame updates to apply in order.
  static void setFrames(List<ViewFrameUpdate> updates) => unsupported();

  /// Measures formatted text using the platform's native text engine.
  ///
  /// Uses the same text layout engine as native controls so width-driven wrapping, line limits, spacing, and tracking match on-screen rendering.
  ///
  /// - `text`: UTF-8 text to measure.
  /// - `options`: Font, wrapping, line limit, spacing, and tracking options.
  ///
  /// Returns: Measured bounding size in logical points; {0, 0} when `text` is empty.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported - AppKit NSLayoutManager / CoreText
  /// - Windows: ✅ Fully supported - DirectWrite (with GDI+ fallback)
  /// - Linux: ✅ Fully supported - Pango layout
  /// - Android: ⚠️ Deterministic fallback estimation
  /// - iOS: ⚠️ Deterministic fallback estimation
  /// - OpenHarmony: ⚠️ ArkUI measureTextSize when UI host is active, deterministic fallback estimation otherwise
  static Size measureText(String text, TextMeasureOptions options) =>
      unsupported();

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
  static FontMetrics measureFontMetrics(FontMetricsOptions options) =>
      unsupported();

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
  bool requestUpdate() => unsupported();

  /// Cancels this view's pending update without running its listeners.
  void cancelUpdate() => unsupported();

  /// Checks if a requested update is awaiting delivery.
  ///
  /// Returns: true after a successful RequestUpdate until delivery or cancellation.
  bool get isUpdatePending => unsupported();

  /// Gets the unique identifier of this view.
  ///
  /// Returns: The id, carried by every ViewEvent this view emits.
  ViewId get id => unsupported();

  /// Gets the backend this view was created with.
  ///
  /// Returns: The default backend at creation time; Native if that was WinUI3 but the Windows App Runtime could not start on this thread (a diagnostic is written to stderr once).
  ViewBackend get backend => unsupported();

  /// Appends a subview, on top of the existing ones.
  ///
  /// A view already inside another parent is removed from it first. Ignored for nullptr, for this view itself, for one of its ancestors, and for a view of another backend (GetBackend()).
  ///
  /// - `subview`: The view to add.
  void addSubview(View? subview) => unsupported();

  /// Inserts a subview at `index` in the z-order and layout order.
  ///
  /// - `index`: Position in the subview list; clamped to the count.
  /// - `subview`: The view to insert.
  void insertSubview(int index, View? subview) => unsupported();

  /// Removes a subview. The caller's reference keeps it alive.
  ///
  /// - `subview`: The subview to remove.
  ///
  /// Returns: true if `subview` was a direct subview and is now detached.
  bool removeSubview(View? subview) => unsupported();

  /// Removes the subview at `index`.
  ///
  /// - `index`: Position in the subview list.
  ///
  /// Returns: false if `index` is out of range.
  bool removeSubviewAt(int index) => unsupported();

  /// Removes every subview.
  void clearSubviews() => unsupported();

  /// Gets the number of direct subviews.
  ///
  /// Returns: The count.
  int get subviewCount => unsupported();

  /// Gets the subview at `index`.
  ///
  /// - `index`: Position in the subview list.
  ///
  /// Returns: The subview, or nullptr if `index` is out of range.
  View? getSubviewAt(int index) => unsupported();

  /// Gets every direct subview, bottom-most first.
  ///
  /// Returns: A copy of the subview list.
  List<View> get subviews => unsupported();

  /// Gets the parent view.
  ///
  /// Returns: The parent, or nullptr for a root view or a detached view.
  View? get parent => unsupported();

  /// Gets the window this view is currently inside.
  ///
  /// Returns: The window, or nullptr while the view is not under a window's root view.
  Window? get window => unsupported();

  /// Sets the frame, relative to the parent's top-left corner.
  ///
  /// Under a Row or Column parent the frame is overwritten by the next layout pass; use SetPreferredSize() and SetFlex() there instead. Ignored on a root view, whose frame follows the window's content area.
  ///
  /// - `value`: Origin and size in logical points.
  set frame(Rectangle value) => unsupported();

  /// Gets the current frame, relative to the parent's top-left corner.
  ///
  /// Returns: The frame in logical points, read from the native view.
  Rectangle get frame => unsupported();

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
  Rectangle get boundsInRoot => unsupported();

  /// Sets the size a Row or Column parent should give this view.
  ///
  /// A zero width or height means "use the intrinsic size" on that axis.
  ///
  /// - `value`: The preferred size in logical points.
  set preferredSize(Size value) => unsupported();

  /// Gets the preferred size.
  ///
  /// Returns: The size set by SetPreferredSize(); zero by default.
  Size get preferredSize => unsupported();

  /// Gets the size the view wants to be when nothing stretches it.
  ///
  /// A Row or Column parent uses it on every axis where SetPreferredSize() left 0, so nested rows and columns size to their content.
  ///
  /// Returns: The intrinsic size in logical points: the native control's own size; for a Row or Column container, what its visible subviews need at their preferred or intrinsic sizes, plus spacing and padding; zero for an Absolute container.
  Size get intrinsicSize => unsupported();

  /// Sets this view's share of the leftover main-axis space in a Row or Column parent.
  ///
  /// - `value`: 0 keeps the preferred or intrinsic size; a positive value takes leftover space in proportion to the other flex values.
  set flex(double value) => unsupported();

  /// Gets the flex factor.
  ///
  /// Returns: The value set by SetFlex(); 0 by default.
  double get flex => unsupported();

  /// Sets the cross-axis placement inside a Row or Column parent.
  ///
  /// - `value`: Stretch by default.
  set alignment(ViewAlignment value) => unsupported();

  /// Gets the cross-axis placement.
  ///
  /// Returns: The alignment set by SetAlignment().
  ViewAlignment get alignment => unsupported();

  /// Sets how this view places its subviews.
  ///
  /// - `value`: Absolute by default.
  set layout(ViewLayout value) => unsupported();

  /// Gets how this view places its subviews.
  ///
  /// Returns: The layout set by SetLayout().
  ViewLayout get layout => unsupported();

  /// Sets the gap between neighbouring subviews of a Row or Column.
  ///
  /// - `value`: Gap in logical points; 0 by default.
  set spacing(double value) => unsupported();

  /// Gets the gap between neighbouring subviews.
  ///
  /// Returns: The spacing set by SetSpacing().
  double get spacing => unsupported();

  /// Sets the inset between this view's edges and its Row or Column content.
  ///
  /// - `value`: Insets in logical points; zero by default.
  set padding(EdgeInsets value) => unsupported();

  /// Gets the inset between this view's edges and its content.
  ///
  /// Returns: The padding set by SetPadding().
  EdgeInsets get padding => unsupported();

  /// Sets whether the view is drawn. A hidden view takes no space in a Row or Column.
  ///
  /// - `value`: true to show, false to hide.
  set isVisible(bool value) => unsupported();

  /// Checks if the view is visible.
  ///
  /// Returns: true unless hidden with SetVisible(false).
  bool get isVisible => unsupported();

  /// Sets whether the view accepts input.
  ///
  /// - `value`: false greys out a control and ignores its input.
  set isEnabled(bool value) => unsupported();

  /// Checks if the view accepts input.
  ///
  /// Returns: true unless disabled with SetEnabled(false).
  bool get isEnabled => unsupported();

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
  set backgroundColor(Color value) => unsupported();

  /// Gets the background colour.
  ///
  /// Returns: The colour set by SetBackgroundColor(); transparent by default.
  Color get backgroundColor => unsupported();

  /// Sets the border colour and stroke width.
  ///
  /// - `color`: Border colour; a zero alpha hides the border.
  /// - `width`: Border thickness in logical points; values &lt;= 0 hide the border.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported - CALayer borderColor / borderWidth
  /// - Windows: ⚠️ WinUI 3 controls & borders fully supported; Win32 containers draw custom border
  /// - Linux: ✅ Fully supported - CSS border via GtkCssProvider
  /// - Android: ⚠️ Stored only - Views are unsupported
  /// - iOS: ⚠️ Stored only - Views are unsupported
  /// - OpenHarmony: ✅ Native ArkUI NODE_BORDER_WIDTH / NODE_BORDER_COLOR
  void setBorder(Color color, double width) => unsupported();

  /// Gets the border colour.
  ///
  /// **See also:** SetBorder() for platform availability.
  Color get borderColor => unsupported();

  /// Gets the border width in logical points.
  ///
  /// **See also:** SetBorder() for platform availability.
  double get borderWidth => unsupported();

  /// Sets the corner radius in logical points.
  ///
  /// - `value`: Corner radius; values &lt;= 0 restore square corners.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported - CALayer cornerRadius
  /// - Windows: ⚠️ WinUI 3 CornerRadius; Win32 containers use SetWindowRgn
  /// - Linux: ✅ Fully supported - CSS border-radius via GtkCssProvider
  /// - Android: ⚠️ Stored only - Views are unsupported
  /// - iOS: ⚠️ Stored only - Views are unsupported
  /// - OpenHarmony: ✅ Native ArkUI NODE_BORDER_RADIUS
  set cornerRadius(double value) => unsupported();

  /// Gets the corner radius in logical points.
  ///
  /// **See also:** SetCornerRadius() for platform availability.
  double get cornerRadius => unsupported();

  /// Sets the view opacity, clamped to \[0.0, 1.0\].
  ///
  /// - `value`: 0.0 is fully transparent; 1.0 is fully opaque (default).
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported - NSView alphaValue
  /// - Windows: ✅ Fully supported - WinUI 3 UIElement.Opacity and Win32 WS_EX_LAYERED alpha
  /// - Linux: ✅ Fully supported - gtk_widget_set_opacity
  /// - Android: ⚠️ Stored only - Views are unsupported
  /// - iOS: ⚠️ Stored only - Views are unsupported
  /// - OpenHarmony: ✅ Native ArkUI NODE_OPACITY
  set opacity(double value) => unsupported();

  /// Gets the view opacity in \[0.0, 1.0\].
  ///
  /// **See also:** SetOpacity() for platform availability.
  double get opacity => unsupported();

  /// Sets whether subviews and content are clipped to this view's bounds.
  ///
  /// - `value`: true to clip to bounds; false by default.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported - CALayer masksToBounds
  /// - Windows: ✅ Fully supported - WinUI 3 UIElement.Clip RectangleGeometry and Win32 WS_CLIPCHILDREN
  /// - Linux: ⚠️ GTK 4 gtk_widget_set_overflow; stored only on GTK 3
  /// - Android: ⚠️ Stored only - Views are unsupported
  /// - iOS: ⚠️ Stored only - Views are unsupported
  /// - OpenHarmony: ✅ Native ArkUI NODE_CLIP
  set isClipToBounds(bool value) => unsupported();

  /// Checks if subviews and content are clipped to bounds.
  ///
  /// **See also:** SetClipToBounds() for platform availability.
  bool get isClipToBounds => unsupported();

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
  set isHitTestVisible(bool value) => unsupported();

  /// Checks if this view participates in pointer hit testing.
  ///
  /// **See also:** SetHitTestVisible() for platform availability.
  bool get isHitTestVisible => unsupported();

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
  set isInactiveHoverEnabled(bool value) => unsupported();

  /// Checks if this view tracks hover events while inactive.
  ///
  /// **See also:** SetInactiveHoverEnabled() for platform availability.
  bool get isInactiveHoverEnabled => unsupported();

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
  void setShadow(Color color, double radius, double offsetX, double offsetY) =>
      unsupported();

  /// Removes any drop shadow applied by SetShadow().
  ///
  /// **See also:** SetShadow() for platform availability.
  void clearShadow() => unsupported();

  /// Checks if this view currently has a shadow configured.
  ///
  /// **See also:** SetShadow() for platform availability.
  bool get hasShadow => unsupported();

  /// Applies a 2D scale and rotation transform centred on the view.
  ///
  /// - `scaleX`: Horizontal scale factor (1.0 = unscaled).
  /// - `scaleY`: Vertical scale factor (1.0 = unscaled).
  /// - `rotationDegrees`: Clockwise rotation in degrees.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported - CALayer CATransform3D around view centre
  /// - Windows: ⚠️ WinUI 3 CompositeTransform; stored only on Win32 child HWNDs
  /// - Linux: ⚠️ GTK 4 CSS transform; stored only on GTK 3
  /// - Android: ⚠️ Stored only - Views are unsupported
  /// - iOS: ⚠️ Stored only - Views are unsupported
  /// - OpenHarmony: ✅ Native ArkUI NODE_SCALE / NODE_ROTATE
  void setTransform(double scaleX, double scaleY, double rotationDegrees) =>
      unsupported();

  /// Resets the view transform to identity (scale 1, 1; rotation 0).
  ///
  /// **See also:** SetTransform() for platform availability.
  void resetTransform() => unsupported();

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
  set tooltip(String? value) => unsupported();

  /// Gets the tooltip.
  ///
  /// Returns: The text set by SetTooltip(), or std::nullopt.
  String? get tooltip => unsupported();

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
  set cursor(ViewCursor value) => unsupported();

  /// Gets the mouse cursor configured on this view.
  ///
  /// Returns: The cursor set by SetCursor(), or ViewCursor::Inherit by default.
  ///
  /// **See also:** SetCursor() for platform availability.
  ViewCursor get cursor => unsupported();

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
  set accessibilityLabel(String? value) => unsupported();

  /// Gets the accessible name set on this view.
  ///
  /// Returns: The text set by SetAccessibilityLabel(), or std::nullopt.
  String? get accessibilityLabel => unsupported();

  /// Gives the view keyboard focus. Ignored for views that cannot take focus, such as a container or a label.
  void focus() => unsupported();

  /// Takes keyboard focus away from the view.
  void blur() => unsupported();

  /// Checks if the view has keyboard focus.
  ///
  /// Returns: true while the view is the window's focused control.
  bool get isFocused => unsupported();

  /// Registers [callback] for every `ViewEvent` this `View` emits.
  ListenerId addListener(FutureOr<void> Function(ViewEvent) callback) =>
      unsupported();

  /// Unregisters a listener. Returns false if unknown.
  bool removeListener(ListenerId listenerId) => unsupported();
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
  static Label? create(String text) => unsupported();

  /// Sets the text.
  ///
  /// - `value`: Any string; newlines start a new line.
  set text(String value) => unsupported();

  /// Gets the text.
  ///
  /// Returns: The current text.
  String? get text => unsupported();

  /// Sets the text colour.
  ///
  /// - `value`: The colour; a zero alpha restores the platform default.
  set textColor(Color value) => unsupported();

  /// Gets the text colour.
  ///
  /// Returns: The colour set by SetTextColor(); transparent when at the default.
  Color get textColor => unsupported();

  /// Sets the font size.
  ///
  /// - `value`: Size in points; 0 restores the platform default.
  set fontSize(double value) => unsupported();

  /// Gets the font size.
  ///
  /// Returns: The size in points; 0 while at the platform default.
  double get fontSize => unsupported();

  /// Sets the font family name.
  ///
  /// - `value`: Family name (for example "Menlo" or "monospace"), or std::nullopt to restore the platform UI font.
  set fontFamily(String? value) => unsupported();

  /// Gets the font family name.
  ///
  /// Returns: The family set by SetFontFamily(), or std::nullopt for the default.
  String? get fontFamily => unsupported();

  /// Sets the numeric font weight.
  ///
  /// - `value`: OpenType/CSS weight in 100..900 (400 regular, 700 bold); 0 restores the platform default weight.
  set fontWeight(int value) => unsupported();

  /// Gets the numeric font weight.
  ///
  /// Returns: The weight in 100..900, or 0 while at the platform default.
  int get fontWeight => unsupported();

  /// Sets the horizontal placement of the text.
  ///
  /// - `value`: Start by default.
  set textAlignment(TextAlignment value) => unsupported();

  /// Gets the horizontal placement of the text.
  ///
  /// Returns: The alignment set by SetTextAlignment().
  TextAlignment get textAlignment => unsupported();

  /// Sets the maximum number of lines displayed.
  ///
  /// - `value`: Maximum line count; values &lt;= 0 allow unlimited lines (default).
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported - NSTextField maximumNumberOfLines
  /// - Windows: ⚠️ WinUI 3 TextBlock.MaxLines; stored only on Win32 STATIC
  /// - Linux: ✅ Fully supported - gtk_label_set_lines
  /// - Android: ⚠️ Stored only - Views are unsupported
  /// - iOS: ⚠️ Stored only - Views are unsupported
  /// - OpenHarmony: ✅ Native ArkUI NODE_TEXT_MAX_LINES
  set lineLimit(int value) => unsupported();

  /// Gets the maximum line count (0 means unlimited).
  ///
  /// **See also:** SetLineLimit() for platform availability.
  int get lineLimit => unsupported();

  /// Sets a fixed line height before additional line spacing.
  ///
  /// A small height may cause glyphs to overlap or be clipped. This setting affects the label, not independent calls to View::MeasureText.
  ///
  /// - `value`: Height in logical points. Zero restores natural line height. Negative or non-finite values are ignored. The default is zero.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fixed minimum and maximum paragraph line heights
  /// - Windows: ⚠️ WinUI 3 baseline distance after the first line. Stored only on Win32
  /// - Linux: ⚠️ Requires Pango 1.50 or newer. Stored only on older versions
  /// - Android: ⚠️ No-op - Views are unsupported
  /// - iOS: ⚠️ No-op - Views are unsupported
  /// - OpenHarmony: ⚠️ Stored only
  set lineHeight(double value) => unsupported();

  /// Gets the requested line height, or zero for automatic sizing.
  ///
  /// **See also:** SetLineHeight() for platform availability.
  double get lineHeight => unsupported();

  /// Sets additional vertical spacing between lines in logical points.
  ///
  /// - `value`: Extra line spacing in logical points (0.0 by default).
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported - NSParagraphStyle lineSpacing
  /// - Windows: ⚠️ WinUI 3 TextBlock.LineHeight; stored only on Win32 STATIC
  /// - Linux: ⚠️ Stored and applied when supported by Pango/GTK
  /// - Android: ⚠️ Stored only - Views are unsupported
  /// - iOS: ⚠️ Stored only - Views are unsupported
  /// - OpenHarmony: ⚠️ Stored only
  set lineSpacing(double value) => unsupported();

  /// Gets the additional line spacing in logical points.
  ///
  /// **See also:** SetLineSpacing() for platform availability.
  double get lineSpacing => unsupported();

  /// Sets additional horizontal character spacing (tracking) in logical points.
  ///
  /// - `value`: Character spacing in logical points (0.0 by default).
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported - NSKernAttributeName
  /// - Windows: ⚠️ WinUI 3 TextBlock.CharacterSpacing; stored only on Win32 STATIC
  /// - Linux: ✅ Fully supported - Pango letter-spacing attribute
  /// - Android: ⚠️ Stored only - Views are unsupported
  /// - iOS: ⚠️ Stored only - Views are unsupported
  /// - OpenHarmony: ✅ Native ArkUI NODE_TEXT_LETTER_SPACING
  set tracking(double value) => unsupported();

  /// Gets the character spacing (tracking) in logical points.
  ///
  /// **See also:** SetTracking() for platform availability.
  double get tracking => unsupported();

  /// Displays rich multi-styled text composed from sequential runs.
  ///
  /// Replaces the label's content with the concatenation of `runs`, applying each run's font, colour, decoration, and tracking attributes. Passing an empty list clears the rich runs and sets empty text.
  ///
  /// - `runs`: Styled text segments in display order.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported - NSAttributedString on NSTextField
  /// - Windows: ⚠️ WinUI 3 TextBlock.Inlines() fully supported; Win32 STATIC displays concatenated plain text
  /// - Linux: ✅ Fully supported - PangoAttrList on GtkLabel
  /// - Android: ❌ Not applicable - Views are unsupported
  /// - iOS: ❌ Not applicable - Views are unsupported
  /// - OpenHarmony: ⚠️ Concatenated plain text via NODE_TEXT_CONTENT
  void setTextRuns(List<TextRun> runs) => unsupported();

  /// Clears any rich text runs applied by SetTextRuns(), restoring plain label text rendering.
  ///
  /// **See also:** SetTextRuns() for platform availability.
  void clearTextRuns() => unsupported();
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
  static Button? create(String text) => unsupported();

  /// Sets the title.
  ///
  /// - `value`: The title.
  set text(String value) => unsupported();

  /// Gets the title.
  ///
  /// Returns: The current title.
  String? get text => unsupported();

  /// Sets the font size.
  ///
  /// - `value`: Size in points; 0 restores the platform default.
  set fontSize(double value) => unsupported();

  /// Gets the font size.
  ///
  /// Returns: The size in points; 0 while at the platform default.
  double get fontSize => unsupported();

  /// Sets the font family name.
  ///
  /// - `value`: Family name (for example "Menlo" or "monospace"), or std::nullopt to restore the platform UI font.
  set fontFamily(String? value) => unsupported();

  /// Gets the font family name.
  ///
  /// Returns: The family set by SetFontFamily(), or std::nullopt for the default.
  String? get fontFamily => unsupported();

  /// Sets the numeric font weight.
  ///
  /// - `value`: OpenType/CSS weight in 100..900 (400 regular, 700 bold); 0 restores the platform default weight.
  set fontWeight(int value) => unsupported();

  /// Gets the numeric font weight.
  ///
  /// Returns: The weight in 100..900, or 0 while at the platform default.
  int get fontWeight => unsupported();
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
  static TextField? create(String text) => unsupported();

  /// Sets the text. Does not emit TextFieldChangedEvent.
  ///
  /// - `value`: The text.
  set text(String value) => unsupported();

  /// Gets the text.
  ///
  /// Returns: The current text, including what the user has typed.
  String? get text => unsupported();

  /// Sets the text colour.
  ///
  /// - `value`: The colour; a zero alpha restores the platform default.
  set textColor(Color value) => unsupported();

  /// Gets the text colour.
  ///
  /// Returns: The colour set by SetTextColor(); transparent when at the default.
  Color get textColor => unsupported();

  /// Sets the font size.
  ///
  /// - `value`: Size in points; 0 restores the platform default.
  set fontSize(double value) => unsupported();

  /// Gets the font size.
  ///
  /// Returns: The size in points; 0 while at the platform default.
  double get fontSize => unsupported();

  /// Sets the font family name.
  ///
  /// - `value`: Family name (for example "Menlo" or "monospace"), or std::nullopt to restore the platform UI font.
  set fontFamily(String? value) => unsupported();

  /// Gets the font family name.
  ///
  /// Returns: The family set by SetFontFamily(), or std::nullopt for the default.
  String? get fontFamily => unsupported();

  /// Sets the numeric font weight.
  ///
  /// - `value`: OpenType/CSS weight in 100..900 (400 regular, 700 bold); 0 restores the platform default weight.
  set fontWeight(int value) => unsupported();

  /// Gets the numeric font weight.
  ///
  /// Returns: The weight in 100..900, or 0 while at the platform default.
  int get fontWeight => unsupported();

  /// Sets the horizontal placement of the text.
  ///
  /// - `value`: Start by default.
  set textAlignment(TextAlignment value) => unsupported();

  /// Gets the horizontal placement of the text.
  ///
  /// Returns: The alignment set by SetTextAlignment().
  TextAlignment get textAlignment => unsupported();

  /// Sets the hint shown while the field is empty.
  ///
  /// - `value`: The hint, or std::nullopt for none.
  set placeholder(String? value) => unsupported();

  /// Gets the hint shown while the field is empty.
  ///
  /// Returns: The hint set by SetPlaceholder(), or std::nullopt.
  String? get placeholder => unsupported();

  /// Sets whether the user can change the text.
  ///
  /// - `value`: false makes the field read-only but still selectable.
  set isEditable(bool value) => unsupported();

  /// Checks if the user can change the text.
  ///
  /// Returns: true unless SetEditable(false) was called.
  bool get isEditable => unsupported();

  /// Sets password entry: the glyphs are masked.
  ///
  /// - `value`: true to mask the text.
  ///
  /// **Note:** OpenHarmony ignores this call on a multi-line field; its public TextArea input types do not include password entry.
  set isSecure(bool value) => unsupported();

  /// Checks if the text is masked.
  ///
  /// Returns: true after SetSecure(true).
  bool get isSecure => unsupported();

  /// Sets multi-line editing. Enter then inserts a newline instead of emitting TextFieldSubmittedEvent.
  ///
  /// - `value`: true for a multi-line field.
  ///
  /// **Note:** OpenHarmony ignores enabling multi-line while secure input is active. Otherwise it replaces the native input node, preserving the View id, text, appearance and tree position. Native focus and selection reset.
  set isMultiline(bool value) => unsupported();

  /// Checks if the field is multi-line.
  ///
  /// Returns: true after SetMultiline(true).
  bool get isMultiline => unsupported();

  /// Sets whether the field draws its standard system border and bezel.
  ///
  /// - `value`: true for the standard border (the default), false for a chromeless field embedded inside custom host drawing.
  set isBordered(bool value) => unsupported();

  /// Checks if the field draws its standard system border.
  ///
  /// Returns: true unless SetBordered(false) was called.
  bool get isBordered => unsupported();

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
  set selection(TextRange value) => unsupported();

  /// Gets the current text selection or caret range in UTF-16 code units.
  ///
  /// Returns: The selected range, or `{0, 0}` when unavailable.
  ///
  /// **See also:** SetSelection() for platform availability.
  TextRange get selection => unsupported();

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
  bool get isComposing => unsupported();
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
  static TextView? create(String text) => unsupported();

  /// Replaces the document without emitting a user edit.
  set text(String value) => unsupported();

  /// Returns the UTF-8 document.
  String? get text => unsupported();

  /// Sets whether typing and pasting are allowed.
  set isEditable(bool value) => unsupported();

  /// Returns whether typing and pasting are allowed.
  bool get isEditable => unsupported();

  /// Sets whether read-only text can be focused and selected.
  set isSelectable(bool value) => unsupported();

  /// Returns whether read-only text can be focused and selected.
  bool get isSelectable => unsupported();

  /// Sets the font size in logical pixels, greater than zero.
  set fontSize(double value) => unsupported();

  /// Returns the font size in logical pixels, greater than zero.
  double get fontSize => unsupported();

  /// Sets the line height in logical pixels, zero for natural spacing.
  set lineHeight(double value) => unsupported();

  /// Returns the line height in logical pixels, zero for natural spacing.
  double get lineHeight => unsupported();

  /// Sets the selection background color.
  set selectionColor(Color value) => unsupported();

  /// Returns the selection background color.
  Color get selectionColor => unsupported();

  /// Sets the hint, hidden during composition.
  set placeholder(String? value) => unsupported();

  /// Returns the hint, hidden during composition.
  String? get placeholder => unsupported();

  /// Sets the hint text color.
  set placeholderColor(Color value) => unsupported();

  /// Returns the hint text color.
  Color get placeholderColor => unsupported();

  /// Sets whether the hint wraps or truncates to one line.
  set isPlaceholderWrapped(bool value) => unsupported();

  /// Returns whether the hint wraps or truncates to one line.
  bool get isPlaceholderWrapped => unsupported();

  /// Sets which Return shortcut submits outside IME composition.
  set submitMode(TextViewSubmitMode value) => unsupported();

  /// Returns which Return shortcut submits outside IME composition.
  TextViewSubmitMode get submitMode => unsupported();

  /// Sets the automation identifier, independent of the accessibility label.
  set accessibilityIdentifier(String? value) => unsupported();

  /// Returns the automation identifier, independent of the accessibility label.
  String? get accessibilityIdentifier => unsupported();

  /// Returns false when the input method has no marked text.
  bool get isComposing => unsupported();

  /// Selects all text when selectable, including in read-only mode.
  void selectAll() => unsupported();

  /// Returns the laid-out content height in logical pixels.
  double get contentHeight => unsupported();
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
  static ImageView? create() => unsupported();

  /// Sets the image to show.
  ///
  /// - `value`: The image, or nullptr to show nothing.
  set image(Image? value) => unsupported();

  /// Gets the image shown.
  ///
  /// Returns: The image set by SetImage(), or nullptr.
  Image? get image => unsupported();
}
