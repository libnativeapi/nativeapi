// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

// ignore_for_file: unused_import, unnecessary_import

import 'dart:ffi' as ffi;

import 'package:cnativeapi/cnativeapi.dart' as c;
import 'package:ffi/ffi.dart' as pkg_ffi;

import 'foundation/geometry.dart';
import 'window.dart';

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

  /// The corresponding raw C enum value.
  c.native_positioning_strategy_type_t get raw =>
      c.native_positioning_strategy_type_t.fromValue(value);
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
class PositioningStrategy implements ffi.Finalizable {
  /// Adopts a handle returned by the C API and releases it when this
  /// object becomes unreachable.
  PositioningStrategy.fromHandle(this.nativeHandle) {
    _finalizer.attach(
      this,
      ffi.Pointer<ffi.Void>.fromAddress(nativeHandle),
      detach: this,
    );
  }

  /// Wraps a handle owned elsewhere; releasing it stays the owner's job.
  PositioningStrategy.borrowed(this.nativeHandle);

  /// The underlying handle-table entry.
  final int nativeHandle;

  static final _finalizer = ffi.NativeFinalizer(
    ffi.Native.addressOf<
      ffi.NativeFunction<ffi.Void Function(ffi.Pointer<ffi.Void>)>
    >(c.native_handle_finalize),
  );

  /// Releases the handle now instead of at collection.
  void dispose() {
    _finalizer.detach(this);
    c.native_positioning_strategy_free(nativeHandle);
  }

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
  static PositioningStrategy? absolute(Point point) {
    final pointPointer = point.allocNative();
    final handle = c.native_positioning_strategy_absolute(pointPointer.ref);
    Point.freeNative(pointPointer);
    if (handle == 0) return null;
    return PositioningStrategy.fromHandle(handle);
  }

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
  static PositioningStrategy? cursorPosition() {
    final handle = c.native_positioning_strategy_cursor_position();
    if (handle == 0) return null;
    return PositioningStrategy.fromHandle(handle);
  }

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
  ) {
    final rectPointer = rect.allocNative();
    final offsetPointer = offset.allocNative();
    final handle = c.native_positioning_strategy_relative_with_rect_and_offset(
      rectPointer.ref,
      offsetPointer.ref,
    );
    Rectangle.freeNative(rectPointer);
    Point.freeNative(offsetPointer);
    if (handle == 0) return null;
    return PositioningStrategy.fromHandle(handle);
  }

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
  ) {
    final offsetPointer = offset.allocNative();
    final handle = c
        .native_positioning_strategy_relative_with_window_and_offset(
          window?.nativeHandle ?? 0,
          offsetPointer.ref,
        );
    Point.freeNative(offsetPointer);
    if (handle == 0) return null;
    return PositioningStrategy.fromHandle(handle);
  }

  /// Get the type of this positioning strategy.
  ///
  /// Returns: The Type enum value indicating the strategy type
  PositioningStrategyType get type {
    final raw = c.native_positioning_strategy_get_type(nativeHandle);
    return PositioningStrategyType.fromValue(raw.value);
  }

  /// Get the absolute position (for Absolute type).
  ///
  /// Returns: Point containing x,y coordinates
  ///
  /// **Note:** Only valid when GetType() == Type::Absolute
  Point get absolutePosition {
    final raw = c.native_positioning_strategy_get_absolute_position(
      nativeHandle,
    );
    return Point.fromNative(raw);
  }

  /// Get the relative rectangle (for Relative type).
  ///
  /// Returns: Rectangle in screen coordinates
  ///
  /// **Note:** Only valid when GetType() == Type::Relative
  ///
  /// **Note:** If the strategy was created with a Window, this will return the window's current bounds (obtained dynamically).
  Rectangle get relativeRectangle {
    final raw = c.native_positioning_strategy_get_relative_rectangle(
      nativeHandle,
    );
    return Rectangle.fromNative(raw);
  }

  /// Get the relative offset point (for Relative type).
  ///
  /// Returns: Point containing x,y relative offset
  ///
  /// **Note:** Only valid when GetType() == Type::Relative
  Point get relativeOffset {
    final raw = c.native_positioning_strategy_get_relative_offset(nativeHandle);
    return Point.fromNative(raw);
  }

  /// Get the relative window (for Relative type created with Window).
  ///
  /// Returns: Shared window wrapper, or nullptr if not set
  ///
  /// **Note:** Only valid when GetType() == Type::Relative and strategy was created with a Window
  Window? get relativeWindow {
    final handle = c.native_positioning_strategy_get_relative_window(
      nativeHandle,
    );
    if (handle == 0) return null;
    return Window.fromHandle(handle);
  }
}
