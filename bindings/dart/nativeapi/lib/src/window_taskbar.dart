// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

// ignore_for_file: unused_import, unnecessary_import

import 'dart:async';
import 'dart:ffi' as ffi;

import 'package:cnativeapi/cnativeapi.dart' as c;
import 'package:ffi/ffi.dart' as pkg_ffi;

import 'image.dart';

import 'support.dart';

import 'callbacks.dart';

typedef TaskbarThumbnailButtonId = int;

enum TaskbarProgressState {
  none(0),
  indeterminate(1),
  normal(2),
  paused(3),
  error(4);

  const TaskbarProgressState(this.value);
  final int value;

  static TaskbarProgressState fromValue(int value) => switch (value) {
    0 => TaskbarProgressState.none,
    1 => TaskbarProgressState.indeterminate,
    2 => TaskbarProgressState.normal,
    3 => TaskbarProgressState.paused,
    4 => TaskbarProgressState.error,
    _ => TaskbarProgressState.none,
  };

  c.native_taskbar_progress_state_t get raw =>
      c.native_taskbar_progress_state_t.fromValue(value);
}

enum TaskbarFlashTarget {
  all(0),
  caption(1),
  taskbar(2);

  const TaskbarFlashTarget(this.value);
  final int value;

  static TaskbarFlashTarget fromValue(int value) => switch (value) {
    0 => TaskbarFlashTarget.all,
    1 => TaskbarFlashTarget.caption,
    2 => TaskbarFlashTarget.taskbar,
    _ => TaskbarFlashTarget.all,
  };

  c.native_taskbar_flash_target_t get raw =>
      c.native_taskbar_flash_target_t.fromValue(value);
}

class TaskbarFlashOptions {
  const TaskbarFlashOptions({
    required this.target,
    required this.count,
    required this.timeoutMs,
    required this.stopOnForeground,
  });

  final TaskbarFlashTarget target;
  final int count;
  final int timeoutMs;
  final bool stopOnForeground;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TaskbarFlashOptions &&
          other.target == target &&
          other.count == count &&
          other.timeoutMs == timeoutMs &&
          other.stopOnForeground == stopOnForeground);

  @override
  int get hashCode => Object.hash(target, count, timeoutMs, stopOnForeground);

  @override
  String toString() =>
      'TaskbarFlashOptions(target: $target, count: $count, timeoutMs: $timeoutMs, stopOnForeground: $stopOnForeground)';

  factory TaskbarFlashOptions.fromNative(
    c.native_taskbar_flash_options_t raw,
  ) => TaskbarFlashOptions(
    target: TaskbarFlashTarget.fromValue(raw.targetAsInt),
    count: raw.count,
    timeoutMs: raw.timeout_ms,
    stopOnForeground: raw.stop_on_foreground,
  );

  /// Allocates the C form; free it with [freeNative].
  ffi.Pointer<c.native_taskbar_flash_options_t> allocNative() {
    final pointer = pkg_ffi.calloc<c.native_taskbar_flash_options_t>();
    pointer.ref.targetAsInt = target.value;
    pointer.ref.count = count;
    pointer.ref.timeout_ms = timeoutMs;
    pointer.ref.stop_on_foreground = stopOnForeground;
    return pointer;
  }

  static void freeNative(
    ffi.Pointer<c.native_taskbar_flash_options_t> pointer,
  ) {
    pkg_ffi.calloc.free(pointer);
  }
}

/// One `TaskbarEvent`, in its concrete form.
sealed class TaskbarEvent {
  const TaskbarEvent();

  /// Reads the event out of its C form. Returns null for a variant this
  /// binding does not know about.
  static TaskbarEvent? fromNative(c.native_taskbar_event_t raw) {
    if (raw.typeAsInt ==
        c
            .native_taskbar_event_type_t
            .NATIVE_TASKBAR_EVENT_TYPE_THUMBNAIL_BUTTON_CLICKED
            .value) {
      return TaskbarThumbnailButtonClickedEvent(
        buttonId: raw.data.thumbnail_button_clicked.button_id,
      );
    }
    return null;
  }
}

final class TaskbarThumbnailButtonClickedEvent extends TaskbarEvent {
  const TaskbarThumbnailButtonClickedEvent({required this.buttonId});

  final TaskbarThumbnailButtonId buttonId;
}

class TaskbarThumbnailButton implements ffi.Finalizable {
  /// Adopts a handle returned by the C API and releases it when this
  /// object becomes unreachable.
  TaskbarThumbnailButton.fromHandle(this.nativeHandle) {
    _finalizer.attach(
      this,
      ffi.Pointer<ffi.Void>.fromAddress(nativeHandle),
      detach: this,
    );
  }

  /// Wraps a handle owned elsewhere; releasing it stays the owner's job.
  TaskbarThumbnailButton.borrowed(this.nativeHandle);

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
    c.native_taskbar_thumbnail_button_free(nativeHandle);
  }

  /// Creates a new `TaskbarThumbnailButton`; returns null if the native side failed.
  static TaskbarThumbnailButton? create(Image? icon, String tooltip) {
    final tooltipNative = tooltip.toNativeUtf8().cast<ffi.Char>();
    final handle = c.native_taskbar_thumbnail_button_create(
      icon?.nativeHandle ?? 0,
      tooltipNative,
    );
    pkg_ffi.calloc.free(tooltipNative);
    if (handle == 0) return null;
    return TaskbarThumbnailButton.fromHandle(handle);
  }

  TaskbarThumbnailButtonId get id {
    return c.native_taskbar_thumbnail_button_get_id(nativeHandle);
  }

  set icon(Image? value) {
    c.native_taskbar_thumbnail_button_set_icon(
      nativeHandle,
      value?.nativeHandle ?? 0,
    );
  }

  Image? get icon {
    final handle = c.native_taskbar_thumbnail_button_get_icon(nativeHandle);
    if (handle == 0) return null;
    return Image.fromHandle(handle);
  }

  set tooltip(String value) {
    final valueNative = value.toNativeUtf8().cast<ffi.Char>();
    c.native_taskbar_thumbnail_button_set_tooltip(nativeHandle, valueNative);
    pkg_ffi.calloc.free(valueNative);
  }

  String? get tooltip {
    final resultPointer = c.native_taskbar_thumbnail_button_get_tooltip(
      nativeHandle,
    );
    if (resultPointer == ffi.nullptr) return null;
    final result = resultPointer.cast<pkg_ffi.Utf8>().toDartString();
    c.free_c_str(resultPointer);
    return result;
  }

  set isEnabled(bool value) {
    c.native_taskbar_thumbnail_button_set_enabled(nativeHandle, value);
  }

  bool get isEnabled {
    return c.native_taskbar_thumbnail_button_is_enabled(nativeHandle);
  }

  set isVisible(bool value) {
    c.native_taskbar_thumbnail_button_set_visible(nativeHandle, value);
  }

  bool get isVisible {
    return c.native_taskbar_thumbnail_button_is_visible(nativeHandle);
  }

  set isInteractive(bool value) {
    c.native_taskbar_thumbnail_button_set_interactive(nativeHandle, value);
  }

  bool get isInteractive {
    return c.native_taskbar_thumbnail_button_is_interactive(nativeHandle);
  }

  set hasBackground(bool value) {
    c.native_taskbar_thumbnail_button_set_has_background(nativeHandle, value);
  }

  bool get hasBackground {
    return c.native_taskbar_thumbnail_button_has_background(nativeHandle);
  }

  set isDismissOnClick(bool value) {
    c.native_taskbar_thumbnail_button_set_dismiss_on_click(nativeHandle, value);
  }

  bool get isDismissOnClick {
    return c.native_taskbar_thumbnail_button_is_dismiss_on_click(nativeHandle);
  }

  /// Registers [callback] for every `TaskbarEvent` this `TaskbarThumbnailButton` emits.
  ///
  /// Delivered on the registering isolate, including events from native UI threads.
  /// The callback may return a Future; borrowed handles stay valid until it completes.
  /// Events queued before removal are skipped if their callback has not started.
  ListenerId addListener(FutureOr<void> Function(TaskbarEvent) callback) {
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
                  : TaskbarEvent.fromNative(
                      event.cast<c.native_taskbar_event_t>().ref,
                    ),
              callback,
            ),
          );
        });
    return c.native_taskbar_thumbnail_button_add_listener_async(
      nativeHandle,
      callable.nativeFunction.cast(),
      NativeCallbacks.userData(callable),
      NativeCallbacks.release,
    );
  }

  /// Unregisters a listener. Returns false if unknown.
  bool removeListener(ListenerId listenerId) =>
      c.native_taskbar_thumbnail_button_remove_listener(
        nativeHandle,
        listenerId,
      );
}

class WindowTaskbar implements ffi.Finalizable {
  /// Adopts a handle returned by the C API and releases it when this
  /// object becomes unreachable.
  WindowTaskbar.fromHandle(this.nativeHandle) {
    _finalizer.attach(
      this,
      ffi.Pointer<ffi.Void>.fromAddress(nativeHandle),
      detach: this,
    );
  }

  /// Wraps a handle owned elsewhere; releasing it stays the owner's job.
  WindowTaskbar.borrowed(this.nativeHandle);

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
    c.native_window_taskbar_free(nativeHandle);
  }

  static bool isSupported() {
    return c.native_window_taskbar_is_supported();
  }

  static int getMaxThumbnailButtonCount() {
    return c.native_window_taskbar_get_max_thumbnail_button_count();
  }

  bool setProgressState(TaskbarProgressState state) {
    return c.native_window_taskbar_set_progress_state(nativeHandle, state.raw);
  }

  TaskbarProgressState get progressState {
    final raw = c.native_window_taskbar_get_progress_state(nativeHandle);
    return TaskbarProgressState.fromValue(raw.value);
  }

  bool setProgressValue(double progress) {
    return c.native_window_taskbar_set_progress_value(nativeHandle, progress);
  }

  double get progressValue {
    return c.native_window_taskbar_get_progress_value(nativeHandle);
  }

  bool setOverlayIcon(Image? icon, String description) {
    final descriptionNative = description.toNativeUtf8().cast<ffi.Char>();
    final result = c.native_window_taskbar_set_overlay_icon(
      nativeHandle,
      icon?.nativeHandle ?? 0,
      descriptionNative,
    );
    pkg_ffi.calloc.free(descriptionNative);
    return result;
  }

  Image? get overlayIcon {
    final handle = c.native_window_taskbar_get_overlay_icon(nativeHandle);
    if (handle == 0) return null;
    return Image.fromHandle(handle);
  }

  String? get overlayIconDescription {
    final resultPointer = c.native_window_taskbar_get_overlay_icon_description(
      nativeHandle,
    );
    if (resultPointer == ffi.nullptr) return null;
    final result = resultPointer.cast<pkg_ffi.Utf8>().toDartString();
    c.free_c_str(resultPointer);
    return result;
  }

  bool setThumbnail(Image? thumbnail) {
    return c.native_window_taskbar_set_thumbnail(
      nativeHandle,
      thumbnail?.nativeHandle ?? 0,
    );
  }

  Image? get thumbnail {
    final handle = c.native_window_taskbar_get_thumbnail(nativeHandle);
    if (handle == 0) return null;
    return Image.fromHandle(handle);
  }

  bool resetThumbnail() {
    return c.native_window_taskbar_reset_thumbnail(nativeHandle);
  }

  bool addThumbnailButton(TaskbarThumbnailButton? button) {
    return c.native_window_taskbar_add_thumbnail_button(
      nativeHandle,
      button?.nativeHandle ?? 0,
    );
  }

  bool insertThumbnailButton(int index, TaskbarThumbnailButton? button) {
    return c.native_window_taskbar_insert_thumbnail_button(
      nativeHandle,
      index,
      button?.nativeHandle ?? 0,
    );
  }

  bool removeThumbnailButton(TaskbarThumbnailButton? button) {
    return c.native_window_taskbar_remove_thumbnail_button(
      nativeHandle,
      button?.nativeHandle ?? 0,
    );
  }

  bool removeThumbnailButtonById(TaskbarThumbnailButtonId buttonId) {
    return c.native_window_taskbar_remove_thumbnail_button_by_id(
      nativeHandle,
      buttonId,
    );
  }

  bool removeThumbnailButtonAt(int index) {
    return c.native_window_taskbar_remove_thumbnail_button_at(
      nativeHandle,
      index,
    );
  }

  void clearThumbnailButtons() {
    c.native_window_taskbar_clear_thumbnail_buttons(nativeHandle);
  }

  int get thumbnailButtonCount {
    return c.native_window_taskbar_get_thumbnail_button_count(nativeHandle);
  }

  TaskbarThumbnailButton? getThumbnailButtonAt(int index) {
    final handle = c.native_window_taskbar_get_thumbnail_button_at(
      nativeHandle,
      index,
    );
    if (handle == 0) return null;
    return TaskbarThumbnailButton.fromHandle(handle);
  }

  TaskbarThumbnailButton? getThumbnailButtonById(
    TaskbarThumbnailButtonId buttonId,
  ) {
    final handle = c.native_window_taskbar_get_thumbnail_button_by_id(
      nativeHandle,
      buttonId,
    );
    if (handle == 0) return null;
    return TaskbarThumbnailButton.fromHandle(handle);
  }

  List<TaskbarThumbnailButton> get allThumbnailButtons {
    final list = c.native_window_taskbar_get_all_thumbnail_buttons(
      nativeHandle,
    );
    final items = <TaskbarThumbnailButton>[];
    for (var i = 0; i < list.count; i++) {
      items.add(
        TaskbarThumbnailButton.fromHandle(list.taskbar_thumbnail_buttons[i]),
      );
    }
    final listPointer = pkg_ffi
        .calloc<c.native_taskbar_thumbnail_button_list_t>();
    listPointer.ref = list;
    // The handles now belong to `items`; free just the array.
    c.native_taskbar_thumbnail_button_list_release(listPointer);
    pkg_ffi.calloc.free(listPointer);
    return items;
  }

  bool startFlashing(TaskbarFlashOptions options) {
    final optionsPointer = options.allocNative();
    final result = c.native_window_taskbar_start_flashing(
      nativeHandle,
      optionsPointer.ref,
    );
    TaskbarFlashOptions.freeNative(optionsPointer);
    return result;
  }

  bool stopFlashing() {
    return c.native_window_taskbar_stop_flashing(nativeHandle);
  }

  /// Registers [callback] for every `TaskbarEvent` this `WindowTaskbar` emits.
  ///
  /// Delivered on the registering isolate, including events from native UI threads.
  /// The callback may return a Future; borrowed handles stay valid until it completes.
  /// Events queued before removal are skipped if their callback has not started.
  ListenerId addListener(FutureOr<void> Function(TaskbarEvent) callback) {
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
                  : TaskbarEvent.fromNative(
                      event.cast<c.native_taskbar_event_t>().ref,
                    ),
              callback,
            ),
          );
        });
    return c.native_window_taskbar_add_listener_async(
      nativeHandle,
      callable.nativeFunction.cast(),
      NativeCallbacks.userData(callable),
      NativeCallbacks.release,
    );
  }

  /// Unregisters a listener. Returns false if unknown.
  bool removeListener(ListenerId listenerId) =>
      c.native_window_taskbar_remove_listener(nativeHandle, listenerId);
}
