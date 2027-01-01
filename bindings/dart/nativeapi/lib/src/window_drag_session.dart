// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

// ignore_for_file: unused_import, unnecessary_import

import 'dart:async' hide Timer;
import 'dart:ffi' as ffi;

import 'package:cnativeapi/cnativeapi.dart' as c;
import 'package:ffi/ffi.dart' as pkg_ffi;

import 'foundation/geometry.dart';
import 'window.dart';

import 'shared_types.dart';
import 'callbacks.dart';
import 'support.dart';

/// Base class for events emitted by a WindowDragSession.
///
/// Every event carries the global cursor position at the moment it was produced, in the same screen coordinate space as Window::GetPosition() (top-left origin, logical pixels).
sealed class WindowDragEvent {
  /// Creates a [WindowDragEvent].
  const WindowDragEvent();

  /// The window the session is moving, or 0 for a pointer-only session.
  WindowId get windowId;

  /// The global cursor position in screen coordinates.
  Point get cursorPosition;

  /// Reads the event out of its C form. Returns null for a variant this
  /// binding does not know about.
  static WindowDragEvent? fromNative(c.native_window_drag_event_t raw) {
    if (raw.typeAsInt ==
        c
            .native_window_drag_event_type_t
            .NATIVE_WINDOW_DRAG_EVENT_TYPE_MOVED
            .value) {
      return WindowDragMovedEvent(
        windowId: raw.window_id,
        cursorPosition: Point.fromNative(raw.cursor_position),
      );
    }
    if (raw.typeAsInt ==
        c
            .native_window_drag_event_type_t
            .NATIVE_WINDOW_DRAG_EVENT_TYPE_ENDED
            .value) {
      return WindowDragEndedEvent(
        windowId: raw.window_id,
        cursorPosition: Point.fromNative(raw.cursor_position),
      );
    }
    if (raw.typeAsInt ==
        c
            .native_window_drag_event_type_t
            .NATIVE_WINDOW_DRAG_EVENT_TYPE_CANCELLED
            .value) {
      return WindowDragCancelledEvent(
        windowId: raw.window_id,
        cursorPosition: Point.fromNative(raw.cursor_position),
      );
    }
    return null;
  }
}

/// The cursor moved while the drag was in progress.
///
/// When the session drives a window, the window has already been moved to follow the cursor by the time this event is emitted.
final class WindowDragMovedEvent extends WindowDragEvent {
  /// Creates a [WindowDragMovedEvent].
  const WindowDragMovedEvent({
    required this.windowId,
    required this.cursorPosition,
  });

  @override
  final WindowId windowId;
  @override
  final Point cursorPosition;
}

/// The primary mouse button was released; the drag is over.
final class WindowDragEndedEvent extends WindowDragEvent {
  /// Creates a [WindowDragEndedEvent].
  const WindowDragEndedEvent({
    required this.windowId,
    required this.cursorPosition,
  });

  @override
  final WindowId windowId;
  @override
  final Point cursorPosition;
}

/// The drag was stopped by WindowDragSession::Cancel(), or because the window being moved went away.
final class WindowDragCancelledEvent extends WindowDragEvent {
  /// Creates a [WindowDragCancelledEvent].
  const WindowDragCancelledEvent({
    required this.windowId,
    required this.cursorPosition,
  });

  @override
  final WindowId windowId;
  @override
  final Point cursorPosition;
}

/// Tracks a pointer drag globally and, optionally, moves a window with it.
///
/// This is the building block for tear-off tabs and dockable panels: a drag that begins inside one window has to keep going after its content moves to a different window, which the originating window's own mouse events cannot describe. A session follows the primary mouse button across the whole screen, independent of which window receives mouse events, until the button is released.
///
/// Typical tear-off flow:
/// 1. On mouse-down inside window A, `Start(nullptr, {})` to follow the cursor without moving anything; watch WindowDragMovedEvent for the cursor leaving the region the content may be dragged within.
/// 2. When it does, create window B for the content and call `Start(window_b, anchor)` on the same session. The session hands over without emitting an end event, and window B now tracks the cursor.
/// 3. While moving, use WindowManager::GetWindowAtPoint() with window B excluded to find what is under the cursor and highlight drop targets.
/// 4. On WindowDragEndedEvent, either leave window B where it is or move the content back into the window it was dropped on.
///
/// Events are emitted synchronously on the main thread. Listeners may call Start() or Cancel() from inside a callback.
///
/// Platform notes:
/// - macOS, Windows, and Linux (X11) are supported. On Wayland the global cursor position is not available to applications, so sessions end immediately.
/// - Android, iOS, and OpenHarmony do not support sessions; Start() returns false.
/// - On Windows, positions follow the library-wide convention of physical pixels divided by the scale factor of the monitor they fall on. The window is moved in physical pixels internally, so it stays glued to the cursor when it crosses monitors with different scale factors.
class WindowDragSession extends NativeHandle {
  /// Adopts a handle returned by the C API and releases it when this
  /// object becomes unreachable.
  WindowDragSession.fromHandle(int nativeHandle)
    : super.fromHandle(nativeHandle, c.native_window_drag_session_free);

  /// Wraps a handle owned elsewhere; releasing it stays the owner's job.
  WindowDragSession.borrowed(super.nativeHandle) : super.borrowed();

  /// Creates a new `WindowDragSession`; returns null if the native side failed.
  static WindowDragSession? create() {
    final handle = c.native_window_drag_session_create();
    if (handle == 0) return null;
    return WindowDragSession.fromHandle(handle);
  }

  /// Reports whether a host with an already-captured pointer should prefer WindowDragSession over Window::StartDragging().
  ///
  /// Returns: true where handing a captured gesture to the OS system-move loop is unreliable (Windows, losing native Snap/tiling); false otherwise, without guaranteeing system-loop availability.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Returns false
  /// - Windows: ✅ Returns true
  /// - Linux: ✅ Returns false
  /// - Android: ✅ Returns false
  /// - iOS: ✅ Returns false
  /// - OpenHarmony: ✅ Returns false
  /// - WASI: ✅ Returns false
  static bool isRecommendedForCapturedGesture() {
    return c.native_window_drag_session_is_recommended_for_captured_gesture();
  }

  /// Computes the client-coordinate hit rectangle for a window resize edge.
  ///
  /// Returns half-open bounds `[x, x + width) x [y, y + height)` in client coordinates (origin at the top-left of the client area, logical pixels). Corner handles take priority over side handles, and handle thickness is clamped to half of the corresponding client dimension so opposite handles never overlap. When clamping eliminates a side handle's span, an empty rectangle `{0, 0, 0, 0}` is returned.
  ///
  /// - `size`: Client area dimensions in logical pixels. Must be finite and strictly positive in both width and height.
  /// - `thickness`: Desired resize border thickness in logical pixels. Must be finite and strictly positive.
  /// - `edge`: Which of the eight resize edges or corners to compute.
  ///
  /// Returns: The half-open handle rectangle, or `{0, 0, 0, 0}` on invalid input or when the side handle collapses to zero extent.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported
  /// - Windows: ✅ Fully supported
  /// - Linux: ✅ Fully supported
  /// - Android: ✅ Fully supported
  /// - iOS: ✅ Fully supported
  /// - OpenHarmony: ✅ Fully supported
  /// - WASI: ✅ Fully supported
  static Rectangle getResizeHandleBounds(
    Size size,
    double thickness,
    ResizeEdge edge,
  ) {
    final sizePointer = size.allocNative();
    final raw = c.native_window_drag_session_get_resize_handle_bounds(
      sizePointer.ref,
      thickness,
      edge.raw,
    );
    Size.freeNative(sizePointer);
    return Rectangle.fromNative(raw);
  }

  /// Reports whether a pointer displacement has reached the drag threshold.
  ///
  /// Uses a Euclidean distance threshold of at least 2 logical pixels (`hypot(dx, dy) >= 2.0`).
  ///
  /// - `displacement`: Pointer displacement from the press origin in logical pixels.
  ///
  /// Returns: true if both components are finite and their Euclidean distance is at least 2 logical pixels; false otherwise (including NaN or infinity).
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported
  /// - Windows: ✅ Fully supported
  /// - Linux: ✅ Fully supported
  /// - Android: ✅ Fully supported
  /// - iOS: ✅ Fully supported
  /// - OpenHarmony: ✅ Fully supported
  /// - WASI: ✅ Fully supported
  static bool hasReachedDragThreshold(Point displacement) {
    final displacementPointer = displacement.allocNative();
    final result = c.native_window_drag_session_has_reached_drag_threshold(
      displacementPointer.ref,
    );
    Point.freeNative(displacementPointer);
    return result;
  }

  /// Start following the cursor until the primary mouse button is released.
  ///
  /// If the primary button is not held down when the session starts, the window is left where it is and the session ends right away with a WindowDragEndedEvent.
  ///
  /// Calling Start() on an active session retargets it: the previous target is released without a WindowDragEndedEvent or WindowDragCancelledEvent, so the same gesture can continue with a different window.
  ///
  /// - `window`: The window to move with the cursor, or nullptr to only track the cursor.
  /// - `anchor`: The point of the window, relative to its top-left frame corner, that stays under the cursor. Ignored without a window. Note that the frame includes the title bar; add the offset between Window::GetBounds() and Window::GetContentBounds() to anchor on a point inside the content.
  ///
  /// Returns: false if the platform cannot track the cursor globally.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported - Global cursor and button state
  /// - Windows: ✅ Fully supported - Global cursor and button state
  /// - Linux: ⚠️ X11 only - Returns false on a Wayland session, where a client can neither read the global pointer nor place its own windows; run under Xwayland (GDK_BACKEND=x11), or move a window with Window::StartDragging(), which the compositor carries out
  /// - Android: ❌ Not applicable - Always returns false
  /// - iOS: ❌ Not applicable - Always returns false
  /// - OpenHarmony: ❌ Not applicable - Always returns false
  bool start(Window? window, Point anchor) {
    final anchorPointer = anchor.allocNative();
    final result = c.native_window_drag_session_start(
      nativeHandle,
      window?.nativeHandle ?? 0,
      anchorPointer.ref,
    );
    Point.freeNative(anchorPointer);
    return result;
  }

  /// Stop the session without waiting for the mouse button to be released.
  ///
  /// Emits WindowDragCancelledEvent. The window, if any, stays where it is. Does nothing if the session is not active.
  void cancel() {
    c.native_window_drag_session_cancel(nativeHandle);
  }

  /// Whether the session is currently following the cursor.
  bool get isActive {
    return c.native_window_drag_session_is_active(nativeHandle);
  }

  /// The window being moved, or 0 when idle or tracking the pointer only.
  WindowId get windowId {
    return c.native_window_drag_session_get_window_id(nativeHandle);
  }

  /// The anchor passed to the most recent Start().
  Point get anchor {
    final raw = c.native_window_drag_session_get_anchor(nativeHandle);
    return Point.fromNative(raw);
  }

  /// Registers [callback] for every `WindowDragEvent` this `WindowDragSession` emits.
  ///
  /// Delivered on the registering isolate, including events from native UI threads.
  /// The callback may return a Future; borrowed handles stay valid until it completes.
  /// Events queued before removal are skipped if their callback has not started.
  ListenerId addListener(FutureOr<void> Function(WindowDragEvent) callback) {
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
                  : WindowDragEvent.fromNative(
                      event.cast<c.native_window_drag_event_t>().ref,
                    ),
              callback,
            ),
          );
        });
    return c.native_window_drag_session_add_listener_async(
      nativeHandle,
      callable.nativeFunction.cast(),
      NativeCallbacks.userData(callable),
      NativeCallbacks.release,
    );
  }

  /// Unregisters a listener. Returns false if unknown.
  bool removeListener(ListenerId listenerId) =>
      c.native_window_drag_session_remove_listener(nativeHandle, listenerId);
}
