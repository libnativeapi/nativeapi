// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

// ignore_for_file: unused_import, unnecessary_import

import 'dart:ffi' as ffi;

import 'package:cnativeapi/cnativeapi.dart' as c;
import 'package:ffi/ffi.dart' as pkg_ffi;

/// Placement options for positioning UI elements relative to an anchor.
///
/// Defines how a UI element (such as a menu, tooltip, or popover) should be positioned relative to an anchor element or point. The placement consists of a primary direction (top, right, bottom, left) and an optional alignment (start, center, end).
///
/// Primary directions:
/// - Top: Element appears above the anchor
/// - Right: Element appears to the right of the anchor
/// - Bottom: Element appears below the anchor
/// - Left: Element appears to the left of the anchor
///
/// Alignments:
/// - Start: Element aligns to the start edge (left for horizontal, top for vertical)
/// - Center: Element centers along the anchor (default if not specified)
/// - End: Element aligns to the end edge (right for horizontal, bottom for vertical)
///
/// **Example**
///
/// ```cpp
/// // Position menu below the button, aligned to the left
/// menu->Open(PositioningStrategy::Absolute({100, 100}), Placement::BottomStart);
///
/// // Position popover to the right, aligned to the top
/// popover->Open(PositioningStrategy::CursorPosition(), Placement::RightStart);
/// ```
enum Placement {
  /// Position above the anchor, horizontally centered.
  top(0),

  /// Position above the anchor, aligned to the start (left).
  topStart(1),

  /// Position above the anchor, aligned to the end (right).
  topEnd(2),

  /// Position to the right of the anchor, vertically centered.
  right(3),

  /// Position to the right of the anchor, aligned to the start (top).
  rightStart(4),

  /// Position to the right of the anchor, aligned to the end (bottom).
  rightEnd(5),

  /// Position below the anchor, horizontally centered.
  bottom(6),

  /// Position below the anchor, aligned to the start (left).
  bottomStart(7),

  /// Position below the anchor, aligned to the end (right).
  bottomEnd(8),

  /// Position to the left of the anchor, vertically centered.
  left(9),

  /// Position to the left of the anchor, aligned to the start (top).
  leftStart(10),

  /// Position to the left of the anchor, aligned to the end (bottom).
  leftEnd(11);

  /// Creates a [Placement] with its native integer [value].
  const Placement(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [Placement] matching [value], falling back to [Placement.top].
  static Placement fromValue(int value) => switch (value) {
    0 => Placement.top,
    1 => Placement.topStart,
    2 => Placement.topEnd,
    3 => Placement.right,
    4 => Placement.rightStart,
    5 => Placement.rightEnd,
    6 => Placement.bottom,
    7 => Placement.bottomStart,
    8 => Placement.bottomEnd,
    9 => Placement.left,
    10 => Placement.leftStart,
    11 => Placement.leftEnd,
    _ => Placement.top,
  };

  /// The corresponding raw C enum value.
  c.native_placement_t get raw => c.native_placement_t.fromValue(value);
}
