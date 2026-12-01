// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

// ignore_for_file: unused_import, unnecessary_import

import 'dart:async';

import 'image.dart';
import 'support.dart';
import 'unsupported.dart';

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
}

/// One `TaskbarEvent`, in its concrete form.
sealed class TaskbarEvent {
  const TaskbarEvent();
}

final class TaskbarThumbnailButtonClickedEvent extends TaskbarEvent {
  const TaskbarThumbnailButtonClickedEvent({required this.buttonId});

  final TaskbarThumbnailButtonId buttonId;
}

class TaskbarThumbnailButton {
  TaskbarThumbnailButton.fromHandle(this.nativeHandle);
  TaskbarThumbnailButton.borrowed(this.nativeHandle);

  final int nativeHandle;

  void dispose() => unsupported();

  static TaskbarThumbnailButton? create(Image? icon, String tooltip) =>
      unsupported();

  TaskbarThumbnailButtonId get id => unsupported();

  set icon(Image? value) => unsupported();

  Image? get icon => unsupported();

  set tooltip(String value) => unsupported();

  String? get tooltip => unsupported();

  set isEnabled(bool value) => unsupported();

  bool get isEnabled => unsupported();

  set isVisible(bool value) => unsupported();

  bool get isVisible => unsupported();

  set isInteractive(bool value) => unsupported();

  bool get isInteractive => unsupported();

  set hasBackground(bool value) => unsupported();

  bool get hasBackground => unsupported();

  set isDismissOnClick(bool value) => unsupported();

  bool get isDismissOnClick => unsupported();

  ListenerId addListener(FutureOr<void> Function(TaskbarEvent) callback) =>
      unsupported();

  bool removeListener(ListenerId listenerId) => unsupported();
}

class WindowTaskbar {
  WindowTaskbar.fromHandle(this.nativeHandle);
  WindowTaskbar.borrowed(this.nativeHandle);

  final int nativeHandle;

  void dispose() => unsupported();

  static bool isSupported() => unsupported();

  static int getMaxThumbnailButtonCount() => unsupported();

  bool setProgressState(TaskbarProgressState state) => unsupported();

  TaskbarProgressState get progressState => unsupported();

  bool setProgressValue(double progress) => unsupported();

  double get progressValue => unsupported();

  bool setOverlayIcon(Image? icon, String description) => unsupported();

  Image? get overlayIcon => unsupported();

  String? get overlayIconDescription => unsupported();

  bool setThumbnail(Image? thumbnail) => unsupported();

  Image? get thumbnail => unsupported();

  bool resetThumbnail() => unsupported();

  bool addThumbnailButton(TaskbarThumbnailButton? button) => unsupported();

  bool insertThumbnailButton(int index, TaskbarThumbnailButton? button) =>
      unsupported();

  bool removeThumbnailButton(TaskbarThumbnailButton? button) => unsupported();

  bool removeThumbnailButtonById(TaskbarThumbnailButtonId buttonId) =>
      unsupported();

  bool removeThumbnailButtonAt(int index) => unsupported();

  void clearThumbnailButtons() => unsupported();

  int get thumbnailButtonCount => unsupported();

  TaskbarThumbnailButton? getThumbnailButtonAt(int index) => unsupported();

  TaskbarThumbnailButton? getThumbnailButtonById(
    TaskbarThumbnailButtonId buttonId,
  ) => unsupported();

  List<TaskbarThumbnailButton> get allThumbnailButtons => unsupported();

  bool startFlashing(TaskbarFlashOptions options) => unsupported();

  bool stopFlashing() => unsupported();

  ListenerId addListener(FutureOr<void> Function(TaskbarEvent) callback) =>
      unsupported();

  bool removeListener(ListenerId listenerId) => unsupported();
}
