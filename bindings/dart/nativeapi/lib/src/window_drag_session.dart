// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

// ignore_for_file: unused_import, unnecessary_import

import 'dart:async';
import 'dart:ffi' as ffi;

import 'package:cnativeapi/cnativeapi.dart' as c;
import 'package:ffi/ffi.dart' as pkg_ffi;

import 'foundation/geometry.dart';
import 'window.dart';

import 'support.dart';

import 'callbacks.dart';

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
class WindowDragSession implements ffi.Finalizable {
  /// Adopts a handle returned by the C API and releases it when this
  /// object becomes unreachable.
  WindowDragSession.fromHandle(this.nativeHandle) : _owned = true {
    if (ffi.sizeOf<ffi.IntPtr>() >= 8) {
      _finalizer.attach(
        this,
        ffi.Pointer<ffi.Void>.fromAddress(nativeHandle),
        detach: this,
      );
    } else {
      final box = c.native_handle_box(nativeHandle);
      if (box != ffi.nullptr) {
        _finalizerBox = box;
        _boxedFinalizer.attach(this, box, detach: this);
      }
    }
  }

  /// Wraps a handle owned elsewhere; releasing it stays the owner's job.
  WindowDragSession.borrowed(this.nativeHandle) : _owned = false;

  /// The underlying handle-table entry.
  final int nativeHandle;
  final bool _owned;
  bool _disposed = false;
  ffi.Pointer<ffi.Void>? _finalizerBox;

  static final _finalizer = ffi.NativeFinalizer(
    ffi.Native.addressOf<
      ffi.NativeFunction<ffi.Void Function(ffi.Pointer<ffi.Void>)>
    >(c.native_handle_finalize),
  );

  static final _boxedFinalizer = ffi.NativeFinalizer(
    ffi.Native.addressOf<
      ffi.NativeFunction<ffi.Void Function(ffi.Pointer<ffi.Void>)>
    >(c.native_handle_finalize_box),
  );

  /// Releases the handle now instead of at collection.
  void dispose() {
    if (!_owned || _disposed) return;
    _disposed = true;
    if (ffi.sizeOf<ffi.IntPtr>() >= 8) {
      _finalizer.detach(this);
    } else {
      _boxedFinalizer.detach(this);
      final box = _finalizerBox;
      _finalizerBox = null;
      if (box != null && box != ffi.nullptr) {
        c.native_handle_box_free(box);
      }
    }
    c.native_window_drag_session_free(nativeHandle);
  }

  /// Creates a new `WindowDragSession`; returns null if the native side failed.
  static WindowDragSession? create() {
    final handle = c.native_window_drag_session_create();
    if (handle == 0) return null;
    return WindowDragSession.fromHandle(handle);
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
