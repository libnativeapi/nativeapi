// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

// ignore_for_file: unused_import, unnecessary_import

import 'dart:async';

import 'image.dart';
import 'support.dart';
import 'unsupported.dart';

/// Unique identifier for a taskbar thumbnail toolbar button.
typedef TaskbarThumbnailButtonId = int;

/// Progress indicator state shown on a window's taskbar button.
///
/// **See also:** WindowTaskbar::SetProgressState() for platform availability.
enum TaskbarProgressState {
  /// No progress indicator is shown.
  none(0),

  /// Busy / marquee progress indicator without a determinate value.
  indeterminate(1),

  /// Normal progress indicator (green on Windows).
  normal(2),

  /// Paused progress indicator (yellow on Windows).
  paused(3),

  /// Error progress indicator (red on Windows).
  error(4);

  /// Creates a [TaskbarProgressState] with its native integer [value].
  const TaskbarProgressState(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [TaskbarProgressState] matching [value], falling back to [TaskbarProgressState.none].
  static TaskbarProgressState fromValue(int value) => switch (value) {
    0 => TaskbarProgressState.none,
    1 => TaskbarProgressState.indeterminate,
    2 => TaskbarProgressState.normal,
    3 => TaskbarProgressState.paused,
    4 => TaskbarProgressState.error,
    _ => TaskbarProgressState.none,
  };
}

/// Visual target to flash when requesting user attention.
///
/// **See also:** WindowTaskbar::StartFlashing() for platform availability.
enum TaskbarFlashTarget {
  /// Flash both the window caption (title bar) and the taskbar button.
  all(0),

  /// Flash only the window caption (title bar).
  caption(1),

  /// Flash only the taskbar button.
  taskbar(2);

  /// Creates a [TaskbarFlashTarget] with its native integer [value].
  const TaskbarFlashTarget(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [TaskbarFlashTarget] matching [value], falling back to [TaskbarFlashTarget.all].
  static TaskbarFlashTarget fromValue(int value) => switch (value) {
    0 => TaskbarFlashTarget.all,
    1 => TaskbarFlashTarget.caption,
    2 => TaskbarFlashTarget.taskbar,
    _ => TaskbarFlashTarget.all,
  };
}

/// Configuration for WindowTaskbar::StartFlashing().
///
/// Defaults flash both the window caption and taskbar button continuously at the system blink rate until the window comes to the foreground.
class TaskbarFlashOptions {
  /// Creates a [TaskbarFlashOptions] value.
  const TaskbarFlashOptions({
    required this.target,
    required this.count,
    required this.timeoutMs,
    required this.stopOnForeground,
  });

  /// Which parts of the window to flash.
  final TaskbarFlashTarget target;

  /// Number of flashes; 0 flashes continuously until stopped or focused.
  final int count;

  /// Flash interval in milliseconds; 0 uses the system default blink rate.
  final int timeoutMs;

  /// Automatically stop flashing when the window comes to the foreground.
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

/// Base class for all window taskbar events.
sealed class TaskbarEvent {
  /// Creates a [TaskbarEvent].
  const TaskbarEvent();
}

/// Event emitted when a taskbar thumbnail toolbar button is clicked.
///
/// Emitted asynchronously on the UI thread to both the clicked TaskbarThumbnailButton and its owning WindowTaskbar.
final class TaskbarThumbnailButtonClickedEvent extends TaskbarEvent {
  /// Creates a [TaskbarThumbnailButtonClickedEvent].
  const TaskbarThumbnailButtonClickedEvent({required this.buttonId});

  /// Gets the ID of the thumbnail toolbar button that was clicked.
  ///
  /// Returns: The clicked button's unique TaskbarThumbnailButtonId.
  final TaskbarThumbnailButtonId buttonId;
}

/// An interactive button shown in a window's taskbar thumbnail preview.
///
/// Mirrors MenuItem in lifecycle and event handling: create a button, configure its icon, tooltip, and behavior flags, subscribe to TaskbarThumbnailButtonClickedEvent, and add it to a WindowTaskbar (up to 7 buttons per window on Windows). Mutating properties while attached immediately updates the native thumbnail toolbar.
///
/// A button can be attached to at most one WindowTaskbar at a time.
///
/// ```cpp
/// auto play = std::make_shared<TaskbarThumbnailButton>(
///     Image::FromFile("play.png"), "Play");
/// play->AddListener<TaskbarThumbnailButtonClickedEvent>(
///     [](const TaskbarThumbnailButtonClickedEvent&) {
///       // Handle click
///     });
/// if (auto taskbar = window->GetTaskbar()) {
///   taskbar->AddThumbnailButton(play);
/// }
/// ```
class TaskbarThumbnailButton {
  /// Adopts a handle returned by the C API and releases it when this
  /// object becomes unreachable.
  TaskbarThumbnailButton.fromHandle(this.nativeHandle);

  /// Wraps a handle owned elsewhere; releasing it stays the owner's job.
  TaskbarThumbnailButton.borrowed(this.nativeHandle);

  /// The underlying handle-table entry.
  final int nativeHandle;

  /// Releases the handle now instead of at collection.
  void dispose() => unsupported();

  /// Creates a thumbnail toolbar button.
  ///
  /// - `icon`: Button icon, or nullptr for no icon.
  /// - `tooltip`: Hover tooltip text (truncated to 259 UTF-16 code units on Windows).
  ///
  /// Returns `null` if the native side failed.
  static TaskbarThumbnailButton? create(Image? icon, String tooltip) =>
      unsupported();

  /// Gets the unique identifier for this button.
  ///
  /// Returns: The button's TaskbarThumbnailButtonId.
  TaskbarThumbnailButtonId get id => unsupported();

  /// Sets the button icon, or nullptr to clear it.
  ///
  /// - `value`: Image to display, or nullptr.
  set icon(Image? value) => unsupported();

  /// Gets the current button icon, or nullptr if unset.
  ///
  /// Returns: The button's icon image, or nullptr.
  Image? get icon => unsupported();

  /// Sets the tooltip displayed when hovering over this button.
  ///
  /// - `value`: Tooltip text (UTF-8).
  set tooltip(String value) => unsupported();

  /// Gets the button's tooltip text.
  ///
  /// Returns: The current tooltip text.
  String? get tooltip => unsupported();

  /// Sets whether the button is enabled and clickable.
  ///
  /// - `value`: true to enable, false to disable (THBF_DISABLED). Default: true.
  set isEnabled(bool value) => unsupported();

  /// Checks if the button is enabled.
  ///
  /// Returns: true if enabled, false if disabled.
  bool get isEnabled => unsupported();

  /// Sets whether the button is visible in the thumbnail toolbar.
  ///
  /// - `value`: true to show, false to hide (THBF_HIDDEN). Default: true.
  set isVisible(bool value) => unsupported();

  /// Checks if the button is visible.
  ///
  /// Returns: true if visible, false if hidden.
  bool get isVisible => unsupported();

  /// Sets whether the button responds to clicks and hover highlights.
  ///
  /// - `value`: true for normal buttons, false for static status indicators (THBF_NONINTERACTIVE). Default: true.
  set isInteractive(bool value) => unsupported();

  /// Checks if the button is interactive.
  ///
  /// Returns: true if interactive, false otherwise.
  bool get isInteractive => unsupported();

  /// Sets whether the system draws the default button border/background.
  ///
  /// - `value`: true for default chrome, false for icon-only (THBF_NOBACKGROUND). Default: true.
  set hasBackground(bool value) => unsupported();

  /// Checks if the button draws a background border.
  ///
  /// Returns: true if the button draws a background border, false otherwise.
  bool get hasBackground => unsupported();

  /// Sets whether clicking this button dismisses the thumbnail preview.
  ///
  /// - `value`: true to dismiss the preview on click (THBF_DISMISSONCLICK), false to keep it open. Default: false.
  set isDismissOnClick(bool value) => unsupported();

  /// Checks if clicking this button dismisses the thumbnail preview.
  ///
  /// Returns: true if clicking dismisses the preview, false otherwise.
  bool get isDismissOnClick => unsupported();

  /// Registers [callback] for every `TaskbarEvent` this `TaskbarThumbnailButton` emits.
  ListenerId addListener(FutureOr<void> Function(TaskbarEvent) callback) =>
      unsupported();

  /// Unregisters a listener. Returns false if unknown.
  bool removeListener(ListenerId listenerId) => unsupported();
}

/// Controls a window's representation on the operating system taskbar.
///
/// Obtained via Window::GetTaskbar(). On Windows, wraps ITaskbarList3 and FlashWindowEx for the owning top-level HWND and automatically replays configured state when the taskbar button is created, recreated after hiding, or restored after Explorer restarts.
///
/// ```cpp
/// if (WindowTaskbar::IsSupported()) {
///   auto taskbar = window->GetTaskbar();
///   taskbar->SetProgressState(TaskbarProgressState::Normal);
///   taskbar->SetProgressValue(0.5);
/// }
/// ```
class WindowTaskbar {
  /// Adopts a handle returned by the C API and releases it when this
  /// object becomes unreachable.
  WindowTaskbar.fromHandle(this.nativeHandle);

  /// Wraps a handle owned elsewhere; releasing it stays the owner's job.
  WindowTaskbar.borrowed(this.nativeHandle);

  /// The underlying handle-table entry.
  final int nativeHandle;

  /// Releases the handle now instead of at collection.
  void dispose() => unsupported();

  /// Checks whether per-window taskbar customization is supported here.
  ///
  /// Returns: true on Windows with a running taskbar shell, false elsewhere.
  static bool isSupported() => unsupported();

  /// Gets the maximum number of thumbnail toolbar buttons supported.
  ///
  /// Returns: 7 on Windows, 0 on unsupported platforms.
  static int getMaxThumbnailButtonCount() => unsupported();

  /// Sets the taskbar progress indicator state.
  ///
  /// Switching between Normal, Paused, and Error preserves the last progress value set via SetProgressValue(). On Windows, this shares the primary window's taskbar progress indicator with Application::SetProgressBar(); the most recent call wins.
  ///
  /// - `state`: Desired progress state; TaskbarProgressState::None hides it.
  ///
  /// Returns: true if applied or recorded for taskbar creation; false if unsupported, invalid enum value, or the native window is gone.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ❌ Not supported - Always returns false (use Application::SetProgressBar).
  /// - Windows: ✅ Fully supported - ITaskbarList3::SetProgressState.
  /// - Linux: ❌ Not supported - Always returns false (use Application::SetProgressBar).
  /// - Android: ❌ Not applicable - Always returns false.
  /// - iOS: ❌ Not applicable - Always returns false.
  /// - OpenHarmony: ❌ Not applicable - Always returns false.
  bool setProgressState(TaskbarProgressState state) => unsupported();

  /// Gets the current taskbar progress state.
  ///
  /// Returns: The active state, or TaskbarProgressState::None when unset, unsupported, or the native window is gone.
  ///
  /// **See also:** SetProgressState() for platform availability.
  TaskbarProgressState get progressState => unsupported();

  /// Sets the determinate progress fraction in the range 0.0 to 1.0.
  ///
  /// If the current state is None or Indeterminate, promotes the state to Normal. If the current state is Paused or Error, updates the value while preserving that state.
  ///
  /// - `progress`: Finite value in the range 0.0 to 1.0. Non-finite or out-of-range values return false without changing state.
  ///
  /// Returns: true if applied; false if invalid, unsupported, or the native window is gone.
  ///
  /// **See also:** SetProgressState() for platform availability.
  bool setProgressValue(double progress) => unsupported();

  /// Gets the last progress fraction set via SetProgressValue().
  ///
  /// Returns: Value in the range 0.0 to 1.0, or 0.0 when unset, unsupported, or the native window is gone.
  ///
  /// **See also:** SetProgressState() for platform availability.
  double get progressValue => unsupported();

  /// Sets a small overlay badge icon over the window's taskbar button.
  ///
  /// On Windows, this shares the primary window's overlay slot with Application::SetBadgeLabel(); the most recent call wins. Windows does not display overlay icons when small taskbar buttons are enabled in OS settings, though the call still succeeds.
  ///
  /// - `icon`: Image to display (recommended 16x16 at 96 DPI), or nullptr to remove the overlay icon.
  /// - `description`: Accessibility description read by screen readers. Ignored when `icon` is nullptr.
  ///
  /// Returns: true if applied; false if unsupported, image conversion failed, or the native window is gone.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ❌ Not supported - Always returns false (use Application::SetBadgeLabel).
  /// - Windows: ✅ Fully supported - ITaskbarList3::SetOverlayIcon.
  /// - Linux: ❌ Not supported - Always returns false (use Application::SetBadgeLabel).
  /// - Android: ❌ Not applicable - Always returns false.
  /// - iOS: ❌ Not applicable - Always returns false.
  /// - OpenHarmony: ❌ Not applicable - Always returns false.
  bool setOverlayIcon(Image? icon, String description) => unsupported();

  /// Gets the current overlay icon, or nullptr if none is set.
  ///
  /// Returns: Shared pointer to the overlay Image, or nullptr if unset, unsupported, or the native window is gone.
  ///
  /// **See also:** SetOverlayIcon() for platform availability.
  Image? get overlayIcon => unsupported();

  /// Gets the accessibility description of the current overlay icon.
  ///
  /// Returns: The description text, or empty string if unset or unsupported.
  ///
  /// **See also:** SetOverlayIcon() for platform availability.
  String? get overlayIconDescription => unsupported();

  /// Sets a custom taskbar thumbnail image, or restores the system default.
  ///
  /// On Windows, enables DWM iconic thumbnail representation so hovering over the taskbar button displays `thumbnail` (aspect-ratio preserved) while retaining Aero Peek live preview: hovering over the thumbnail captures the live window content when visible, or composites a centered preview from `thumbnail` when minimized. Passing nullptr restores the default system thumbnail and live preview.
  ///
  /// - `thumbnail`: Image to display as the taskbar thumbnail, or nullptr to restore the system default.
  ///
  /// Returns: true if applied; false if unsupported, the image cannot be converted, or the native window is gone.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ❌ Not supported - Always returns false.
  /// - Windows: ✅ Fully supported - DwmSetIconicThumbnail & DwmSetIconicLivePreviewBitmap.
  /// - Linux: ❌ Not supported - Always returns false.
  /// - Android: ❌ Not applicable - Always returns false.
  /// - iOS: ❌ Not applicable - Always returns false.
  /// - OpenHarmony: ❌ Not applicable - Always returns false.
  bool setThumbnail(Image? thumbnail) => unsupported();

  /// Gets the current custom taskbar thumbnail image, or nullptr if using the system default.
  ///
  /// Returns: Shared pointer to the custom thumbnail Image, or nullptr if unset, unsupported, or the native window is gone.
  ///
  /// **See also:** SetThumbnail() for platform availability.
  Image? get thumbnail => unsupported();

  /// Resets the taskbar thumbnail back to the system default preview.
  ///
  /// Equivalent to calling SetThumbnail(nullptr).
  ///
  /// Returns: true if reset (including when already using the default) on a supported platform; false if unsupported or the native window is gone.
  ///
  /// **See also:** SetThumbnail() for platform availability.
  bool resetThumbnail() => unsupported();

  /// Appends a button to the window's thumbnail toolbar.
  ///
  /// - `button`: Button to add; must be non-null and not already attached to a WindowTaskbar.
  ///
  /// Returns: true if added; false if null, already attached, at the platform button limit (7 on Windows), unsupported, or the native window is gone.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ❌ Not supported - Always returns false.
  /// - Windows: ✅ Fully supported - ITaskbarList3 thumbnail toolbar (max 7).
  /// - Linux: ❌ Not supported - Always returns false.
  /// - Android: ❌ Not applicable - Always returns false.
  /// - iOS: ❌ Not applicable - Always returns false.
  /// - OpenHarmony: ❌ Not applicable - Always returns false.
  bool addThumbnailButton(TaskbarThumbnailButton? button) => unsupported();

  /// Inserts a button at the given zero-based index.
  ///
  /// - `index`: Insertion position in \[0, GetThumbnailButtonCount()\].
  /// - `button`: Button to insert; must be non-null and not already attached.
  ///
  /// Returns: true if inserted; false if index is out of range, button is null or already attached, at the platform limit, unsupported, or the native window is gone.
  ///
  /// **See also:** AddThumbnailButton() for platform availability.
  bool insertThumbnailButton(int index, TaskbarThumbnailButton? button) =>
      unsupported();

  /// Removes the specified button from the thumbnail toolbar.
  ///
  /// - `button`: Button to remove.
  ///
  /// Returns: true if the button was found and removed, false otherwise.
  ///
  /// **See also:** AddThumbnailButton() for platform availability.
  bool removeThumbnailButton(TaskbarThumbnailButton? button) => unsupported();

  /// Removes the thumbnail button with the given ID.
  ///
  /// - `buttonId`: Identifier of the button to remove.
  ///
  /// Returns: true if a matching button was found and removed, false otherwise.
  ///
  /// **See also:** AddThumbnailButton() for platform availability.
  bool removeThumbnailButtonById(TaskbarThumbnailButtonId buttonId) =>
      unsupported();

  /// Removes the thumbnail button at the given zero-based index.
  ///
  /// - `index`: Position of the button to remove.
  ///
  /// Returns: true if index was valid and the button was removed, false otherwise.
  ///
  /// **See also:** AddThumbnailButton() for platform availability.
  bool removeThumbnailButtonAt(int index) => unsupported();

  /// Removes all buttons from the thumbnail toolbar.
  ///
  /// **See also:** AddThumbnailButton() for platform availability.
  void clearThumbnailButtons() => unsupported();

  /// Gets the number of buttons currently in the thumbnail toolbar.
  ///
  /// Returns: Button count, or 0 when empty, unsupported, or window is gone.
  ///
  /// **See also:** AddThumbnailButton() for platform availability.
  int get thumbnailButtonCount => unsupported();

  /// Gets the thumbnail button at the given zero-based index.
  ///
  /// - `index`: Position in the toolbar.
  ///
  /// Returns: Shared pointer to the button, or nullptr if index is out of range.
  ///
  /// **See also:** AddThumbnailButton() for platform availability.
  TaskbarThumbnailButton? getThumbnailButtonAt(int index) => unsupported();

  /// Gets the thumbnail button with the given ID.
  ///
  /// - `buttonId`: Identifier to look up.
  ///
  /// Returns: Shared pointer to the button, or nullptr if not found.
  ///
  /// **See also:** AddThumbnailButton() for platform availability.
  TaskbarThumbnailButton? getThumbnailButtonById(
    TaskbarThumbnailButtonId buttonId,
  ) => unsupported();

  /// Gets all buttons currently in the thumbnail toolbar in display order.
  ///
  /// Returns: Vector of shared pointers to the attached buttons.
  ///
  /// **See also:** AddThumbnailButton() for platform availability.
  List<TaskbarThumbnailButton> get allThumbnailButtons => unsupported();

  /// Flashes the window caption and/or taskbar button to draw attention.
  ///
  /// - `options`: Flash target, count, interval, and foreground auto-stop policy. Negative count or timeout_ms, or an invalid target enum, returns false.
  ///
  /// Returns: true if the flash request was accepted; false if unsupported, invalid options, or the native window is gone.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ❌ Not supported - Always returns false.
  /// - Windows: ✅ Fully supported - FlashWindowEx.
  /// - Linux: ❌ Not supported - Always returns false.
  /// - Android: ❌ Not applicable - Always returns false.
  /// - iOS: ❌ Not applicable - Always returns false.
  /// - OpenHarmony: ❌ Not applicable - Always returns false.
  bool startFlashing(TaskbarFlashOptions options) => unsupported();

  /// Stops any ongoing flashing started on this window.
  ///
  /// Returns: true if stopped (including when not flashing) on a supported platform; false if unsupported or the native window is gone.
  ///
  /// **See also:** StartFlashing() for platform availability.
  bool stopFlashing() => unsupported();

  /// Registers [callback] for every `TaskbarEvent` this `WindowTaskbar` emits.
  ListenerId addListener(FutureOr<void> Function(TaskbarEvent) callback) =>
      unsupported();

  /// Unregisters a listener. Returns false if unknown.
  bool removeListener(ListenerId listenerId) => unsupported();
}
