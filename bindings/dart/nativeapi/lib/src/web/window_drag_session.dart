// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

// ignore_for_file: unused_import, unnecessary_import

import 'dart:async';

import 'foundation/geometry.dart';
import 'window.dart';
import 'support.dart';
import 'unsupported.dart';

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
class WindowDragSession {
  /// Adopts a handle returned by the C API and releases it when this
  /// object becomes unreachable.
  WindowDragSession.fromHandle(this.nativeHandle);

  /// Wraps a handle owned elsewhere; releasing it stays the owner's job.
  WindowDragSession.borrowed(this.nativeHandle);

  /// The underlying handle-table entry.
  final int nativeHandle;

  /// Releases the handle now instead of at collection.
  void dispose() => unsupported();

  /// Creates a new `WindowDragSession`; returns null if the native side failed.
  static WindowDragSession? create() => unsupported();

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
  bool start(Window? window, Point anchor) => unsupported();

  /// Stop the session without waiting for the mouse button to be released.
  ///
  /// Emits WindowDragCancelledEvent. The window, if any, stays where it is. Does nothing if the session is not active.
  void cancel() => unsupported();

  /// Whether the session is currently following the cursor.
  bool get isActive => unsupported();

  /// The window being moved, or 0 when idle or tracking the pointer only.
  WindowId get windowId => unsupported();

  /// The anchor passed to the most recent Start().
  Point get anchor => unsupported();

  /// Registers [callback] for every `WindowDragEvent` this `WindowDragSession` emits.
  ListenerId addListener(FutureOr<void> Function(WindowDragEvent) callback) =>
      unsupported();

  /// Unregisters a listener. Returns false if unknown.
  bool removeListener(ListenerId listenerId) => unsupported();
}
