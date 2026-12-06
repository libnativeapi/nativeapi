// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

// ignore_for_file: unused_import, unnecessary_import

import 'dart:async';

import 'foundation/geometry.dart';
import 'image.dart';
import 'window.dart';
import 'support.dart';
import 'unsupported.dart';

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
class DragSource {
  /// Adopts a handle returned by the C API and releases it when this
  /// object becomes unreachable.
  DragSource.fromHandle(this.nativeHandle);

  /// Wraps a handle owned elsewhere; releasing it stays the owner's job.
  DragSource.borrowed(this.nativeHandle);

  /// The underlying handle-table entry.
  final int nativeHandle;

  /// Releases the handle now instead of at collection.
  void dispose() => unsupported();

  /// Creates a new `DragSource`; returns null if the native side failed.
  static DragSource? create() => unsupported();

  /// Checks if dragging data out of a window is available on this platform.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported - AppKit source sessions
  /// - Windows: ✅ Fully supported - OLE source sessions
  /// - Linux: ✅ Fully supported - GTK source sessions
  /// - Android: ❌ Not applicable - Returns false
  /// - iOS: ❌ Not applicable - Returns false
  /// - OpenHarmony: ⚠️ Partial support - Initialized ArkTS UI host; SDK-default drag actions
  static bool isSupported() => unsupported();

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
  static bool isPositionSupported() => unsupported();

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
  static bool isOperationSelectionSupported() => unsupported();

  /// Sets the files to drag.
  ///
  /// - `value`: Absolute paths of existing files or directories. An empty list drags no files.
  set filePaths(List<String> value) => unsupported();

  /// The files the next drag carries.
  List<String> get filePaths => unsupported();

  /// Sets plain text to drag, alongside or instead of files.
  ///
  /// - `value`: UTF-8 text, or std::nullopt to drag no text.
  set text(String? value) => unsupported();

  /// The text the next drag carries, if any.
  String? get text => unsupported();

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
  set image(Image? value) => unsupported();

  /// The drag image, or nullptr for the platform default.
  ///
  /// **See also:** SetImage() for platform availability.
  Image? get image => unsupported();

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
  set dragOperation(DragOperation value) => unsupported();

  /// The requested operation offered to drop targets.
  ///
  /// **See also:** SetDragOperation() for platform availability.
  DragOperation get dragOperation => unsupported();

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
  bool startDragging(Window? window) => unsupported();

  /// Checks if a drag started by this source is in progress.
  bool get isDragging => unsupported();

  /// Registers [callback] for every `DragSourceEvent` this `DragSource` emits.
  ListenerId addListener(FutureOr<void> Function(DragSourceEvent) callback) =>
      unsupported();

  /// Unregisters a listener. Returns false if unknown.
  bool removeListener(ListenerId listenerId) => unsupported();
}
