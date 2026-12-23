// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

// ignore_for_file: unused_import, unnecessary_import

import 'dart:async';
import 'dart:ffi' as ffi;

import 'package:cnativeapi/cnativeapi.dart' as c;
import 'package:ffi/ffi.dart' as pkg_ffi;

import 'foundation/geometry.dart';
import 'image.dart';
import 'window.dart';

import 'support.dart';

import 'callbacks.dart';

/// What happens to dragged data when it is dropped.
///
/// A DragSource offers one operation and a DropTarget accepts one; a drop only happens when the two agree. Some SDKs cannot constrain the source offer; check DragSource::IsOperationSelectionSupported() for that capability.
enum DragOperation {
  /// Nothing: the drag was cancelled, or the target refused it.
  none(0),

  /// The target copies the data; the source keeps it.
  copy(1),

  /// The target takes the data; the source is expected to delete its copy.
  move(2),

  /// The target creates a link (alias, shortcut) to the data.
  link(3);

  /// Creates a [DragOperation] with its native integer [value].
  const DragOperation(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [DragOperation] matching [value], falling back to [DragOperation.none].
  static DragOperation fromValue(int value) => switch (value) {
    0 => DragOperation.none,
    1 => DragOperation.copy,
    2 => DragOperation.move,
    3 => DragOperation.link,
    _ => DragOperation.none,
  };

  /// The corresponding raw C enum value.
  c.native_drag_operation_t get raw =>
      c.native_drag_operation_t.fromValue(value);
}

/// Base class for events emitted by a DragSource.
///
/// Reported positions use the screen coordinate space of Window::GetPosition() (top-left origin, logical pixels). Sources that cannot report coordinates use the origin fallback; check DragSource::IsPositionSupported() first.
sealed class DragSourceEvent {
  /// Creates a [DragSourceEvent].
  const DragSourceEvent();

  /// The window the drag was started from.
  WindowId get windowId;

  /// The global cursor position in screen coordinates.
  ///
  /// Returns the origin when the native source cannot report an end position. Check DragSource::IsPositionSupported() before interpreting this value.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported - Native drag-ended screen point
  /// - Windows: ✅ Fully supported - Native cursor point when the drag ends
  /// - Linux: ✅ Fully supported - Native cursor point when the drag ends
  /// - Android: ❌ Not applicable - No native drag source events
  /// - iOS: ❌ Not applicable - No native drag source events
  /// - OpenHarmony: ❌ Not applicable - Origin fallback; end coordinates unavailable
  Point get position;

  /// Reads the event out of its C form. Returns null for a variant this
  /// binding does not know about.
  static DragSourceEvent? fromNative(c.native_drag_source_event_t raw) {
    if (raw.typeAsInt ==
        c
            .native_drag_source_event_type_t
            .NATIVE_DRAG_SOURCE_EVENT_TYPE_ENDED
            .value) {
      return DragSourceEndedEvent(
        windowId: raw.window_id,
        position: Point.fromNative(raw.position),
        operation: DragOperation.fromValue(raw.data.ended.operationAsInt),
      );
    }
    return null;
  }
}

/// The drag is over: the data was dropped, or the drag was cancelled.
final class DragSourceEndedEvent extends DragSourceEvent {
  /// Creates a [DragSourceEndedEvent].
  const DragSourceEndedEvent({
    required this.windowId,
    required this.position,
    required this.operation,
  });

  @override
  final WindowId windowId;
  @override
  final Point position;

  /// The operation the target performed, or DragOperation::None when nothing was dropped (the user cancelled, or no target accepted the data).
  final DragOperation operation;
}

/// Drags files and text out of a window, into other windows and other applications (a file manager, an editor, a mail composer).
///
/// Describe the data with SetFilePaths() and / or SetText(), then call StartDragging() while the primary pointer is held down — typically from a mouse-down or drag-start handler. The platform's drag loop takes over the mouse from there; a DragSourceEndedEvent reports how the drag ended.
///
/// ```cpp
/// auto source = std::make_shared<DragSource>();
/// source->SetFilePaths({"/Users/me/report.pdf"});
/// source->AddListener<DragSourceEndedEvent>([](const DragSourceEndedEvent& event) {
///   if (event.GetOperation() == DragOperation::None) {
///     // Nothing was dropped.
///   }
/// });
/// // In a mouse-down / drag-start handler:
/// source->StartDragging(window);
/// ```
///
/// Events are emitted on the main thread. The data may be changed between drags; changing it during a drag has no effect on that drag.
///
/// Platform notes:
/// - macOS (AppKit dragging session), Windows (OLE DoDragDrop) and Linux (GTK 3) are supported.
/// - OpenHarmony supports SDK-default public native ArkUI drag actions through an initialized ArkTS UI host, including ArkTS-only content. Start from an active primary pointer event. Explicit Move/Link preferences are refused; the SDK can still select Move at the receiver because a source-offer mask is unavailable. Ended events report the actual Copy/Move/None outcome. End notifications carry result/operation but no coordinates: IsPositionSupported() is false and event positions use the origin as an unavailable-value fallback.
/// - Android and iOS return false from IsSupported() and StartDragging().
/// - The platform drag loop consumes the mouse-up that ends the drag. So that the window's content does not keep treating the button as held, the window the drag started from receives a synthesized mouse-up when the drag ends (macOS, Windows).
class DragSource implements ffi.Finalizable {
  /// Adopts a handle returned by the C API and releases it when this
  /// object becomes unreachable.
  DragSource.fromHandle(this.nativeHandle) : _owned = true {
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
  DragSource.borrowed(this.nativeHandle) : _owned = false;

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
    c.native_drag_source_free(nativeHandle);
  }

  /// Creates a new `DragSource`; returns null if the native side failed.
  static DragSource? create() {
    final handle = c.native_drag_source_create();
    if (handle == 0) return null;
    return DragSource.fromHandle(handle);
  }

  /// Checks if dragging data out of a window is available on this platform.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported - AppKit source sessions
  /// - Windows: ✅ Fully supported - OLE source sessions
  /// - Linux: ✅ Fully supported - GTK source sessions
  /// - Android: ❌ Not applicable - Returns false
  /// - iOS: ❌ Not applicable - Returns false
  /// - OpenHarmony: ⚠️ Partial support - Initialized ArkTS UI host; SDK-default drag actions
  static bool isSupported() {
    return c.native_drag_source_is_supported();
  }

  /// Checks whether native drag-ended events report a screen position.
  ///
  /// When false, DragSourceEvent::GetPosition() returns the origin as a fallback. This query describes native source notifications, not user-constructed events.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported - Returns true
  /// - Windows: ✅ Fully supported - Returns true
  /// - Linux: ✅ Fully supported - Returns true
  /// - Android: ❌ Not applicable - Returns false
  /// - iOS: ❌ Not applicable - Returns false
  /// - OpenHarmony: ❌ Not applicable - Public drag-action notifications omit coordinates
  static bool isPositionSupported() {
    return c.native_drag_source_is_position_supported();
  }

  /// Checks whether a source can constrain the operation offered to targets.
  ///
  /// When false, the SDK receiver chooses the operation and the ended event reports its actual choice. Only the default Copy preference can start an OHOS source; that SDK cannot enforce a Copy-only offer and may report a Move completion. The backend never deletes the source files itself.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported - Returns true
  /// - Windows: ✅ Fully supported - Returns true
  /// - Linux: ✅ Fully supported - Returns true
  /// - Android: ❌ Not applicable - Returns false
  /// - iOS: ❌ Not applicable - Returns false
  /// - OpenHarmony: ❌ Not applicable - No public source-offer mask operation
  static bool isOperationSelectionSupported() {
    return c.native_drag_source_is_operation_selection_supported();
  }

  /// Sets the files to drag.
  ///
  /// - `value`: Absolute paths of existing files or directories. An empty list drags no files.
  set filePaths(List<String> value) {
    final valueItems = pkg_ffi.calloc<ffi.Pointer<ffi.Char>>(value.length);
    for (var i = 0; i < value.length; i++) {
      valueItems[i] = value[i].toNativeUtf8().cast<ffi.Char>();
    }
    final valueList = pkg_ffi.calloc<c.native_string_list_t>();
    valueList.ref.items = valueItems;
    valueList.ref.count = value.length;
    c.native_drag_source_set_file_paths(nativeHandle, valueList.ref);
    for (var i = 0; i < value.length; i++) {
      pkg_ffi.calloc.free(valueItems[i]);
    }
    pkg_ffi.calloc.free(valueItems);
    pkg_ffi.calloc.free(valueList);
  }

  /// The files the next drag carries.
  List<String> get filePaths {
    final list = c.native_drag_source_get_file_paths(nativeHandle);
    final items = <String>[];
    if (list.items != ffi.nullptr) {
      for (var i = 0; i < list.count; i++) {
        final item = list.items[i];
        items.add(
          item == ffi.nullptr ? '' : item.cast<pkg_ffi.Utf8>().toDartString(),
        );
      }
    }
    final listPointer = pkg_ffi.calloc<c.native_string_list_t>();
    listPointer.ref = list;
    c.native_string_list_free(listPointer);
    pkg_ffi.calloc.free(listPointer);
    return items;
  }

  /// Sets plain text to drag, alongside or instead of files.
  ///
  /// - `value`: UTF-8 text, or std::nullopt to drag no text.
  set text(String? value) {
    final valueNative = value == null
        ? ffi.nullptr
        : value.toNativeUtf8().cast<ffi.Char>();
    c.native_drag_source_set_text(nativeHandle, valueNative);
    if (valueNative != ffi.nullptr) pkg_ffi.calloc.free(valueNative);
  }

  /// The text the next drag carries, if any.
  String? get text {
    final resultPointer = c.native_drag_source_get_text(nativeHandle);
    if (resultPointer == ffi.nullptr) return null;
    final result = resultPointer.cast<pkg_ffi.Utf8>().toDartString();
    c.free_c_str(resultPointer);
    return result;
  }

  /// Sets the image shown under the cursor while dragging.
  ///
  /// - `value`: The drag image, or nullptr for the platform default (the file icons on macOS; the system drag cursor elsewhere).
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported - The image replaces the file icons
  /// - Windows: ✅ Fully supported - Shown through the shell drag image helper
  /// - Linux: ✅ Fully supported - Set as the drag icon
  /// - Android: ❌ Not applicable - Always ignored
  /// - iOS: ❌ Not applicable - Always ignored
  /// - OpenHarmony: ✅ Fully supported - PixelMap preview; nullptr uses a compact default tile
  set image(Image? value) {
    c.native_drag_source_set_image(nativeHandle, value?.nativeHandle ?? 0);
  }

  /// The drag image, or nullptr for the platform default.
  ///
  /// **See also:** SetImage() for platform availability.
  Image? get image {
    final handle = c.native_drag_source_get_image(nativeHandle);
    if (handle == 0) return null;
    return Image.fromHandle(handle);
  }

  /// Sets the requested operation offered to drop targets.
  ///
  /// - `value`: The operation to offer; defaults to DragOperation::Copy. DragOperation::Move tells file managers they may move the files away, so only offer it when that is intended.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported - Constrains the native source operation mask
  /// - Windows: ✅ Fully supported - Constrains the native source operation mask
  /// - Linux: ✅ Fully supported - Constrains the native source operation mask
  /// - Android: ❌ Not applicable - No native drag source
  /// - iOS: ❌ Not applicable - No native drag source
  /// - OpenHarmony: ⚠️ Partial support - Only default Copy may start; the SDK receiver can choose Copy or Move; see IsOperationSelectionSupported()
  set dragOperation(DragOperation value) {
    c.native_drag_source_set_drag_operation(nativeHandle, value.raw);
  }

  /// The requested operation offered to drop targets.
  ///
  /// **See also:** SetDragOperation() for platform availability.
  DragOperation get dragOperation {
    final raw = c.native_drag_source_get_drag_operation(nativeHandle);
    return DragOperation.fromValue(raw.value);
  }

  /// Starts dragging the data out of a window.
  ///
  /// The call returns right away; the drag continues in the platform's drag loop, and DragSourceEndedEvent is emitted when it is over.
  ///
  /// - `window`: The window the drag starts from. The drag image appears under the cursor.
  ///
  /// Returns: false if the platform does not support dragging, the window is gone, there is no data to drag (no files and no text), the operation is DragOperation::None, the primary pointer is not held down, a drag is already in progress, or the platform SDK rejects the data or request.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported - Starts an NSDraggingSession from the content view
  /// - Windows: ✅ Fully supported - Runs DoDragDrop on the next turn of the message loop
  /// - Linux: ✅ Fully supported - Starts a GTK drag on the window
  /// - Android: ❌ Not applicable - Returns false
  /// - iOS: ❌ Not applicable - Returns false
  /// - OpenHarmony: ⚠️ Partial support - Initialized ArkTS UI host; SDK receiver chooses operation, no end coordinates
  bool startDragging(Window? window) {
    return c.native_drag_source_start_dragging(
      nativeHandle,
      window?.nativeHandle ?? 0,
    );
  }

  /// Checks if a drag started by this source is in progress.
  bool get isDragging {
    return c.native_drag_source_is_dragging(nativeHandle);
  }

  /// Registers [callback] for every `DragSourceEvent` this `DragSource` emits.
  ///
  /// Delivered on the registering isolate, including events from native UI threads.
  /// The callback may return a Future; borrowed handles stay valid until it completes.
  /// Events queued before removal are skipped if their callback has not started.
  ListenerId addListener(FutureOr<void> Function(DragSourceEvent) callback) {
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
                  : DragSourceEvent.fromNative(
                      event.cast<c.native_drag_source_event_t>().ref,
                    ),
              callback,
            ),
          );
        });
    return c.native_drag_source_add_listener_async(
      nativeHandle,
      callable.nativeFunction.cast(),
      NativeCallbacks.userData(callable),
      NativeCallbacks.release,
    );
  }

  /// Unregisters a listener. Returns false if unknown.
  bool removeListener(ListenerId listenerId) =>
      c.native_drag_source_remove_listener(nativeHandle, listenerId);
}
