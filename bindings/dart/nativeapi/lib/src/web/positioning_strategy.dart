// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

// ignore_for_file: unused_import, unnecessary_import

import 'foundation/geometry.dart';
import 'placement.dart';
import 'window.dart';
import 'unsupported.dart';

/// Type of positioning strategy.
enum PositioningStrategyType {
  /// Position at fixed screen coordinates.
  absolute(0),

  /// Position at current mouse cursor location.
  cursorPosition(1),

  /// Position relative to a rectangle.
  relative(2);

  /// Creates a [PositioningStrategyType] with its native integer [value].
  const PositioningStrategyType(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [PositioningStrategyType] matching [value], falling back to [PositioningStrategyType.absolute].
  static PositioningStrategyType fromValue(int value) => switch (value) {
    0 => PositioningStrategyType.absolute,
    1 => PositioningStrategyType.cursorPosition,
    2 => PositioningStrategyType.relative,
    _ => PositioningStrategyType.absolute,
  };
}

/// Result of computing an anchored popup's screen layout.
///
/// Holds the final clamped popup rectangle, the effective placement after primary-axis flip evaluation, and the projected arrow offset along the popup edge facing the anchor.
class PopupLayoutResult {
  /// Creates a [PopupLayoutResult] value.
  const PopupLayoutResult({
    required this.bounds,
    required this.resolvedEdge,
    required this.arrowOffset,
    required this.flipped,
  });

  /// Final popup bounds in screen logical points.
  final Rectangle bounds;

  /// Effective placement after flip evaluation.
  final Placement resolvedEdge;

  /// Logical offset of the arrow along the anchor axis from popup origin.
  final double arrowOffset;

  /// True when the primary axis flipped to the opposite edge.
  final bool flipped;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PopupLayoutResult &&
          other.bounds == bounds &&
          other.resolvedEdge == resolvedEdge &&
          other.arrowOffset == arrowOffset &&
          other.flipped == flipped);

  @override
  int get hashCode => Object.hash(bounds, resolvedEdge, arrowOffset, flipped);

  @override
  String toString() =>
      'PopupLayoutResult(bounds: $bounds, resolvedEdge: $resolvedEdge, arrowOffset: $arrowOffset, flipped: $flipped)';
}

/// Strategy for determining where to position UI elements.
///
/// PositioningStrategy defines how to calculate the position for UI elements such as menus, tooltips, or popovers. It supports various positioning modes:
/// - Absolute: Fixed screen coordinates
/// - CursorPosition: Current mouse cursor position
/// - Relative: Position relative to a rectangle
///
/// **Example**
///
/// ```cpp
/// // Position menu at absolute screen coordinates
/// menu->Open(PositioningStrategy::Absolute({100, 200}));
///
/// // Position menu at current mouse location
/// menu->Open(PositioningStrategy::CursorPosition());
///
/// // Position menu relative to a rectangle with offset
/// Rectangle buttonRect = button->GetBounds();
/// menu->Open(PositioningStrategy::Relative(buttonRect, {0, 10}));
/// ```
class PositioningStrategy {
  /// Adopts a handle returned by the C API and releases it when this
  /// object becomes unreachable.
  PositioningStrategy.fromHandle(this.nativeHandle);

  /// Wraps a handle owned elsewhere; releasing it stays the owner's job.
  PositioningStrategy.borrowed(this.nativeHandle);

  /// The underlying handle-table entry.
  final int nativeHandle;

  /// Releases the handle now instead of at collection.
  void dispose() => unsupported();

  /// Create a strategy for absolute positioning at fixed coordinates.
  ///
  /// **Example**
  ///
  /// ```cpp
  /// auto strategy = PositioningStrategy::Absolute({100, 200});
  /// menu->Open(strategy, Placement::Bottom);
  /// ```
  ///
  /// - `point`: Point in screen coordinates
  ///
  /// Returns: PositioningStrategy configured for absolute positioning
  static PositioningStrategy? absolute(Point point) => unsupported();

  /// Create a strategy for positioning at current mouse location.
  ///
  /// **Example**
  ///
  /// ```cpp
  /// auto strategy = PositioningStrategy::CursorPosition();
  /// contextMenu->Open(strategy, Placement::BottomStart);
  /// ```
  ///
  /// Returns: PositioningStrategy configured to use mouse cursor position
  static PositioningStrategy? cursorPosition() => unsupported();

  /// Create a strategy for positioning relative to a rectangle.
  ///
  /// **Example**
  ///
  /// ```cpp
  /// Rectangle buttonRect = button->GetBounds();
  /// // Position at bottom of button (no offset)
  /// auto strategy = PositioningStrategy::Relative(buttonRect, {0, 0});
  /// menu->Open(strategy);
  ///
  /// // Position at bottom of button with 10px vertical offset
  /// auto strategy2 = PositioningStrategy::Relative(buttonRect, {0, 10});
  /// menu->Open(strategy2);
  /// ```
  ///
  /// - `rect`: Rectangle in screen coordinates to position relative to
  /// - `offset`: Optional offset point to apply to the position (default: {0, 0})
  ///
  /// Returns: PositioningStrategy configured for rectangle-relative positioning
  static PositioningStrategy? relativeWithRectAndOffset(
    Rectangle rect,
    Point offset,
  ) => unsupported();

  /// Create a strategy for positioning relative to a window.
  ///
  /// This method retains the shared window and obtains its content bounds dynamically when GetRelativeRectangle() is called. Copies retain the same wrapper. Explicit native window closure still invalidates the bounds. A nullptr window produces an empty relative rectangle and no window reference.
  ///
  /// **Example**
  ///
  /// ```cpp
  /// auto window = std::make_shared<Window>();
  /// // Position menu at bottom of window (no offset)
  /// auto strategy = PositioningStrategy::Relative(window, {0, 0});
  /// menu->Open(strategy);
  ///
  /// // Position menu at bottom of window with 10px vertical offset
  /// auto strategy2 = PositioningStrategy::Relative(window, {0, 10});
  /// menu->Open(strategy2);
  /// ```
  ///
  /// - `window`: Window to position relative to
  /// - `offset`: Optional offset point to apply to the position (default: {0, 0})
  ///
  /// Returns: PositioningStrategy configured for window-relative positioning
  static PositioningStrategy? relativeWithWindowAndOffset(
    Window? window,
    Point offset,
  ) => unsupported();

  /// Computes screen bounds, resolved edge, and arrow offset for an anchored popup.
  ///
  /// Places a popup relative to `anchor_screen_rect` along `preferred_placement` separated by `gap`, flips the primary axis (preserving cross-axis alignment) when the preferred side overflows the safe work area and the opposite side fits or offers strictly more space, clamps the result on both axes within `work_area` inset by `margin`, and projects the anchor center onto the popup's anchor-facing edge for `arrow_offset`.
  ///
  /// All coordinates and sizes are in virtual desktop logical points with a top-left origin (x increasing right, y increasing down) and may be negative on secondary displays positioned left of or above the primary display. When the popup exceeds the inset work area on an axis, it is anchored to that axis's safe origin while preserving its requested width or height.
  ///
  /// ```cpp
  /// Rectangle anchor{400.0, 720.0, 80.0, 28.0};
  /// Size popup{240.0, 160.0};
  /// Rectangle work_area{0.0, 0.0, 1440.0, 900.0};
  /// PopupLayoutResult layout = PositioningStrategy::ComputeAnchoredPopupLayout(
  ///     anchor, popup, Placement::BottomStart, work_area);
  /// ```
  ///
  /// - `anchorScreenRect`: Anchor bounds in screen logical points.
  /// - `popupSize`: Desired popup dimensions in logical points.
  /// - `preferredPlacement`: Preferred primary edge and cross-axis alignment.
  /// - `workArea`: Target display work area in screen logical points.
  /// - `margin`: Minimum inset kept from every edge of `work_area`, in logical points.
  /// - `gap`: Separation between the anchor edge and the popup edge, in logical points.
  ///
  /// Returns: Resolved popup layout including clamped bounds, effective placement, clamped arrow offset along the anchor edge, and whether a flip occurred.
  static PopupLayoutResult computeAnchoredPopupLayout(
    Rectangle anchorScreenRect,
    Size popupSize,
    Placement preferredPlacement,
    Rectangle workArea,
    double margin,
    double gap,
  ) => unsupported();

  /// Get the type of this positioning strategy.
  ///
  /// Returns: The Type enum value indicating the strategy type
  PositioningStrategyType get type => unsupported();

  /// Get the absolute position (for Absolute type).
  ///
  /// Returns: Point containing x,y coordinates
  ///
  /// **Note:** Only valid when GetType() == Type::Absolute
  Point get absolutePosition => unsupported();

  /// Get the relative rectangle (for Relative type).
  ///
  /// Returns: Rectangle in screen coordinates
  ///
  /// **Note:** Only valid when GetType() == Type::Relative
  ///
  /// **Note:** If the strategy was created with a Window, this will return the window's current bounds (obtained dynamically).
  Rectangle get relativeRectangle => unsupported();

  /// Get the relative offset point (for Relative type).
  ///
  /// Returns: Point containing x,y relative offset
  ///
  /// **Note:** Only valid when GetType() == Type::Relative
  Point get relativeOffset => unsupported();

  /// Get the relative window (for Relative type created with Window).
  ///
  /// Returns: Shared window wrapper, or nullptr if not set
  ///
  /// **Note:** Only valid when GetType() == Type::Relative and strategy was created with a Window
  Window? get relativeWindow => unsupported();
}
