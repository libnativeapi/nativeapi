// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

// ignore_for_file: unused_import, unnecessary_import

import 'dart:async';
import 'dart:ffi' as ffi;

import 'package:cnativeapi/cnativeapi.dart' as c;
import 'package:ffi/ffi.dart' as pkg_ffi;

import 'drag_source.dart';
import 'foundation/geometry.dart';
import 'window.dart';

import 'support.dart';

import 'callbacks.dart';

/// Base class for events emitted by a DropTarget.
///
/// Every event carries the cursor position relative to the top-left corner of the window's content area, in logical pixels — the coordinate space of the window's own content (a Flutter view, a web view), not the screen.
sealed class DropTargetEvent {
  /// Creates a [DropTargetEvent].
  const DropTargetEvent();

  /// The window the target is attached to.
  WindowId get windowId;

  /// The cursor position relative to the window's content area.
  Point get position;

  /// Reads the event out of its C form. Returns null for a variant this
  /// binding does not know about.
  static DropTargetEvent? fromNative(c.native_drop_target_event_t raw) {
    if (raw.typeAsInt ==
        c
            .native_drop_target_event_type_t
            .NATIVE_DROP_TARGET_EVENT_TYPE_ENTERED
            .value) {
      return DropTargetEnteredEvent(
        windowId: raw.window_id,
        position: Point.fromNative(raw.position),
      );
    }
    if (raw.typeAsInt ==
        c
            .native_drop_target_event_type_t
            .NATIVE_DROP_TARGET_EVENT_TYPE_MOVED
            .value) {
      return DropTargetMovedEvent(
        windowId: raw.window_id,
        position: Point.fromNative(raw.position),
      );
    }
    if (raw.typeAsInt ==
        c
            .native_drop_target_event_type_t
            .NATIVE_DROP_TARGET_EVENT_TYPE_EXITED
            .value) {
      return DropTargetExitedEvent(
        windowId: raw.window_id,
        position: Point.fromNative(raw.position),
      );
    }
    if (raw.typeAsInt ==
        c
            .native_drop_target_event_type_t
            .NATIVE_DROP_TARGET_EVENT_TYPE_DROPPED
            .value) {
      return DropTargetDroppedEvent(
        windowId: raw.window_id,
        position: Point.fromNative(raw.position),
        filePaths: raw.data.dropped.file_paths.items == ffi.nullptr
            ? <String>[]
            : [
                for (var i = 0; i < raw.data.dropped.file_paths.count; i++)
                  raw.data.dropped.file_paths.items[i] == ffi.nullptr
                      ? ''
                      : raw.data.dropped.file_paths.items[i]
                            .cast<pkg_ffi.Utf8>()
                            .toDartString(),
              ],
        text: raw.data.dropped.text == ffi.nullptr
            ? null
            : raw.data.dropped.text.cast<pkg_ffi.Utf8>().toDartString(),
      );
    }
    if (raw.typeAsInt ==
        c
            .native_drop_target_event_type_t
            .NATIVE_DROP_TARGET_EVENT_TYPE_VALIDATING
            .value) {
      return DropTargetValidatingEvent(
        windowId: raw.window_id,
        position: Point.fromNative(raw.position),
      );
    }
    if (raw.typeAsInt ==
        c
            .native_drop_target_event_type_t
            .NATIVE_DROP_TARGET_EVENT_TYPE_RECEIVING
            .value) {
      return DropTargetReceivingEvent(
        windowId: raw.window_id,
        position: Point.fromNative(raw.position),
      );
    }
    if (raw.typeAsInt ==
        c
            .native_drop_target_event_type_t
            .NATIVE_DROP_TARGET_EVENT_TYPE_FAILED
            .value) {
      return DropTargetFailedEvent(
        windowId: raw.window_id,
        position: Point.fromNative(raw.position),
        message: raw.data.failed.message == ffi.nullptr
            ? null
            : raw.data.failed.message.cast<pkg_ffi.Utf8>().toDartString(),
      );
    }
    return null;
  }
}

/// A drag carrying files or text entered the window, and the target accepted it.
///
/// Drags the target does not support (no usable data, or an operation the source does not offer) produce no events at all.
final class DropTargetEnteredEvent extends DropTargetEvent {
  /// Creates a [DropTargetEnteredEvent].
  const DropTargetEnteredEvent({
    required this.windowId,
    required this.position,
  });

  @override
  final WindowId windowId;
  @override
  final Point position;
}

/// The cursor moved while an accepted drag is over the window.
final class DropTargetMovedEvent extends DropTargetEvent {
  /// Creates a [DropTargetMovedEvent].
  const DropTargetMovedEvent({required this.windowId, required this.position});

  @override
  final WindowId windowId;
  @override
  final Point position;
}

/// The drag left the window, or was cancelled, without dropping.
final class DropTargetExitedEvent extends DropTargetEvent {
  /// Creates a [DropTargetExitedEvent].
  const DropTargetExitedEvent({required this.windowId, required this.position});

  @override
  final WindowId windowId;
  @override
  final Point position;
}

/// The data was dropped on the window.
///
/// Ends the drag: no DropTargetExitedEvent follows.
final class DropTargetDroppedEvent extends DropTargetEvent {
  /// Creates a [DropTargetDroppedEvent].
  const DropTargetDroppedEvent({
    required this.windowId,
    required this.position,
    required this.filePaths,
    required this.text,
  });

  @override
  final WindowId windowId;
  @override
  final Point position;

  /// Absolute paths of the dropped files and directories; empty when the drag carried none.
  final List<String> filePaths;

  /// The dropped plain text (UTF-8); empty when the drag carried none.
  final String? text;
}

/// A supported drag is being evaluated, before highlighting the target. Synchronous listeners may call SetEnabled(false) to refuse it. Asynchronous listeners should update the enabled state when the page changes instead.
final class DropTargetValidatingEvent extends DropTargetEvent {
  /// Creates a [DropTargetValidatingEvent].
  const DropTargetValidatingEvent({
    required this.windowId,
    required this.position,
  });

  @override
  final WindowId windowId;
  @override
  final Point position;
}

/// A macOS file promise was accepted. Wait for Dropped or Failed.
final class DropTargetReceivingEvent extends DropTargetEvent {
  /// Creates a [DropTargetReceivingEvent].
  const DropTargetReceivingEvent({
    required this.windowId,
    required this.position,
  });

  @override
  final WindowId windowId;
  @override
  final Point position;
}

/// A macOS image or promised file could not be materialized.
final class DropTargetFailedEvent extends DropTargetEvent {
  /// Creates a [DropTargetFailedEvent].
  const DropTargetFailedEvent({
    required this.windowId,
    required this.position,
    required this.message,
  });

  @override
  final WindowId windowId;
  @override
  final Point position;

  /// Returns the failure description, including timeouts.
  final String? message;
}

/// Makes a window accept files and text dragged onto it — from a file manager, another application, or another window of this one.
///
/// The target is live while it has listeners: adding the first listener registers the window as a drop destination, removing the last one (or destroying the target) unregisters it. A window without a live target refuses drops.
///
/// A supported drag first produces DropTargetValidatingEvent. An accepted drag produces DropTargetEnteredEvent, any number of DropTargetMovedEvent, and then either DropTargetExitedEvent or DropTargetDroppedEvent. The dropped data is only delivered with DropTargetDroppedEvent; platforms do not reliably expose it earlier.
///
/// ```cpp
/// auto target = std::make_shared<DropTarget>(window);
/// target->AddListener<DropTargetDroppedEvent>([](const DropTargetDroppedEvent& event) {
///   for (const auto& path : event.GetFilePaths()) {
///     std::cout << "Dropped " << path << std::endl;
///   }
/// });
/// ```
///
/// Events are emitted on the main thread.
///
/// Platform notes:
/// - macOS: a mouse-transparent overlay also accepts raw images and file promises. Images and fulfilled files arrive as temporary file paths valid until target destruction. Copy files before then for continued use. Receiving replaces the synchronous drop for promises. It ends in Dropped or Failed (including a 60-second timeout). Removing the last listener abandons pending deliveries and removes their partial files.
/// - Windows: the top-level window is registered with OLE (RegisterDragDrop), which also covers child windows such as a Flutter view. Registration fails if another component already registered the same window.
/// - Linux: the GTK window is made a drag destination; child widgets that are drag destinations themselves take precedence.
/// - OpenHarmony: public native ArkUI events accept Copy drops on a mounted NativeAPI content root (ContentSlot); children with their own destination handlers take precedence. Create the listener after mounting the root. Arbitrary ArkTS-only/Flutter content is not automatically wrapped. Move and Link are refused. Files require a locally readable SDK-granted URI.
/// - Android and iOS: IsSupported() returns false and no events are emitted.
class DropTarget implements ffi.Finalizable {
  /// Adopts a handle returned by the C API and releases it when this
  /// object becomes unreachable.
  DropTarget.fromHandle(this.nativeHandle) : _owned = true {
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
  DropTarget.borrowed(this.nativeHandle) : _owned = false;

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
    c.native_drop_target_free(nativeHandle);
  }

  /// Creates a drop target for a window.
  ///
  /// - `window`: The window to accept drops on. The target keeps a reference to it.
  ///
  /// Returns `null` if the native side failed.
  static DropTarget? create(Window? window) {
    final handle = c.native_drop_target_create(window?.nativeHandle ?? 0);
    if (handle == 0) return null;
    return DropTarget.fromHandle(handle);
  }

  /// Checks if windows can accept drops on this platform.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported - AppKit content-view drop destination
  /// - Windows: ✅ Fully supported - OLE window drop destination
  /// - Linux: ✅ Fully supported - GTK window drop destination
  /// - Android: ❌ Not applicable - Returns false
  /// - iOS: ❌ Not applicable - Returns false
  /// - OpenHarmony: ⚠️ Partial support - Initialized ArkUI host; registration additionally requires a mounted NativeAPI content root; Copy only
  static bool isSupported() {
    return c.native_drop_target_is_supported();
  }

  /// The window the target is attached to, or 0 if it was created without one.
  WindowId get windowId {
    return c.native_drop_target_get_window_id(nativeHandle);
  }

  /// Sets the operation the target performs on a drop.
  ///
  /// - `value`: The operation to accept; defaults to DragOperation::Copy. A drag is only accepted when its source offers this operation. DragOperation::None refuses every drag.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported - Copy, Move and Link
  /// - Windows: ✅ Fully supported - Copy, Move and Link
  /// - Linux: ✅ Fully supported - Copy, Move and Link
  /// - Android: ❌ Not applicable - Destination never activates
  /// - iOS: ❌ Not applicable - Destination never activates
  /// - OpenHarmony: ⚠️ Partial support - Only Copy accepts drops; None, Move and Link retain their requested value but refuse all incoming drags
  set dropOperation(DragOperation value) {
    c.native_drop_target_set_drop_operation(nativeHandle, value.raw);
  }

  /// The operation the target performs on a drop.
  DragOperation get dropOperation {
    final raw = c.native_drop_target_get_drop_operation(nativeHandle);
    return DragOperation.fromValue(raw.value);
  }

  /// Sets whether new drags may enter (enabled by default).
  ///
  /// - `value`: Set false to refuse entry without showing a drop cursor.
  set isEnabled(bool value) {
    c.native_drop_target_set_enabled(nativeHandle, value);
  }

  /// Checks if new drags are enabled.
  ///
  /// Returns: false when disabled, independent of listener registration.
  bool get isEnabled {
    return c.native_drop_target_is_enabled(nativeHandle);
  }

  /// Checks if the window is currently registered as a drop destination.
  ///
  /// Returns: false while the target has no listeners, when the platform does not support drops, or when registration failed.
  bool get isActive {
    return c.native_drop_target_is_active(nativeHandle);
  }

  /// Registers [callback] for every `DropTargetEvent` this `DropTarget` emits.
  ///
  /// Delivered on the registering isolate, including events from native UI threads.
  /// The callback may return a Future; borrowed handles stay valid until it completes.
  /// Events queued before removal are skipped if their callback has not started.
  ListenerId addListener(FutureOr<void> Function(DropTargetEvent) callback) {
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
                  : DropTargetEvent.fromNative(
                      event.cast<c.native_drop_target_event_t>().ref,
                    ),
              callback,
            ),
          );
        });
    return c.native_drop_target_add_listener_async(
      nativeHandle,
      callable.nativeFunction.cast(),
      NativeCallbacks.userData(callable),
      NativeCallbacks.release,
    );
  }

  /// Unregisters a listener. Returns false if unknown.
  bool removeListener(ListenerId listenerId) =>
      c.native_drop_target_remove_listener(nativeHandle, listenerId);
}
