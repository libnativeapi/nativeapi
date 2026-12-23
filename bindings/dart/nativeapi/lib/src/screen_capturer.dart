// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

// ignore_for_file: unused_import, unnecessary_import

import 'dart:ffi' as ffi;

import 'package:cnativeapi/cnativeapi.dart' as c;
import 'package:ffi/ffi.dart' as pkg_ffi;

import 'capture_source.dart';
import 'foundation/geometry.dart';
import 'image.dart';
import 'window.dart';

import 'callbacks.dart';

/// Allowed source types and the owner of the system selection UI.
class CaptureSourceSelectionOptions {
  /// Creates a [CaptureSourceSelectionOptions] value.
  const CaptureSourceSelectionOptions({
    required this.allowDisplays,
    required this.allowWindows,
    this.parentWindow,
  });

  /// Allow a display; at least one source type must be allowed.
  final bool allowDisplays;

  /// Allow a window, including other applications' windows.
  final bool allowWindows;

  /// Owner of the picker, not the captured window; nullptr uses the current window.
  final Window? parentWindow;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CaptureSourceSelectionOptions &&
          other.allowDisplays == allowDisplays &&
          other.allowWindows == allowWindows &&
          other.parentWindow == parentWindow);

  @override
  int get hashCode => Object.hash(allowDisplays, allowWindows, parentWindow);

  @override
  String toString() =>
      'CaptureSourceSelectionOptions(allowDisplays: $allowDisplays, allowWindows: $allowWindows, parentWindow: $parentWindow)';

  /// Reads a [CaptureSourceSelectionOptions] from its native C form.
  factory CaptureSourceSelectionOptions.fromNative(
    c.native_capture_source_selection_options_t raw,
  ) => CaptureSourceSelectionOptions(
    allowDisplays: raw.allow_displays,
    allowWindows: raw.allow_windows,
    parentWindow: (() {
      final retained = raw.parent_window == 0
          ? 0
          : c.native_handle_retain(raw.parent_window);
      return retained == 0 ? null : Window.fromHandle(retained);
    })(),
  );

  /// Allocates the C form; free it with [freeNative].
  ffi.Pointer<c.native_capture_source_selection_options_t> allocNative() {
    final pointer = pkg_ffi
        .calloc<c.native_capture_source_selection_options_t>();
    pointer.ref.allow_displays = allowDisplays;
    pointer.ref.allow_windows = allowWindows;
    pointer.ref.parent_window = parentWindow?.nativeHandle ?? 0;
    return pointer;
  }

  /// Frees a native C struct previously allocated by [allocNative].
  static void freeNative(
    ffi.Pointer<c.native_capture_source_selection_options_t> pointer,
  ) {
    pkg_ffi.calloc.free(pointer);
  }
}

/// Shared screenshot and recording configuration, copied when submitted.
class ScreenCaptureOptions {
  /// Creates a [ScreenCaptureOptions] value.
  const ScreenCaptureOptions({
    required this.includeCursor,
    required this.excludeOwnWindows,
    required this.cropEnabled,
    required this.crop,
  });

  /// Include the pointer in the captured pixels; unsupported modes fail.
  final bool includeCursor;

  /// Exclude this application's own windows from display captures when supported.
  final bool excludeOwnWindows;

  /// Apply crop; when false the rectangle is ignored.
  final bool cropEnabled;

  /// Source-local physical pixels, top-left origin, not global logical coordinates. All components must be finite integers, x/y &gt;= 0, width/height &gt; 0, in bounds.
  final Rectangle crop;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ScreenCaptureOptions &&
          other.includeCursor == includeCursor &&
          other.excludeOwnWindows == excludeOwnWindows &&
          other.cropEnabled == cropEnabled &&
          other.crop == crop);

  @override
  int get hashCode =>
      Object.hash(includeCursor, excludeOwnWindows, cropEnabled, crop);

  @override
  String toString() =>
      'ScreenCaptureOptions(includeCursor: $includeCursor, excludeOwnWindows: $excludeOwnWindows, cropEnabled: $cropEnabled, crop: $crop)';

  /// Reads a [ScreenCaptureOptions] from its native C form.
  factory ScreenCaptureOptions.fromNative(
    c.native_screen_capture_options_t raw,
  ) => ScreenCaptureOptions(
    includeCursor: raw.include_cursor,
    excludeOwnWindows: raw.exclude_own_windows,
    cropEnabled: raw.crop_enabled,
    crop: Rectangle.fromNative(raw.crop),
  );

  /// Allocates the C form; free it with [freeNative].
  ffi.Pointer<c.native_screen_capture_options_t> allocNative() {
    final pointer = pkg_ffi.calloc<c.native_screen_capture_options_t>();
    pointer.ref.include_cursor = includeCursor;
    pointer.ref.exclude_own_windows = excludeOwnWindows;
    pointer.ref.crop_enabled = cropEnabled;
    final cropPointer = crop.allocNative();
    pointer.ref.crop = cropPointer.ref;
    pkg_ffi.calloc.free(cropPointer);
    return pointer;
  }

  /// Frees a native C struct previously allocated by [allocNative].
  static void freeNative(
    ffi.Pointer<c.native_screen_capture_options_t> pointer,
  ) {
    pkg_ffi.calloc.free(pointer);
  }
}

/// Asynchronously selects capture targets and obtains independent SDR images.
///
/// Calls use the host UI thread and require a running event loop. Completions run on a later UI-loop turn exactly once. Without a dispatcher, failure is delivered synchronously on the caller thread. An empty callback does nothing. Runtime shutdown can revoke pending deliveries. Queries never prompt for permission.
///
/// ```cpp
/// auto source = CaptureSource::FromDisplay(DisplayManager::GetInstance().GetPrimary());
/// ScreenCapturer::Capture(source, {}, [](bool ok, std::shared_ptr<Image> image) {
///   if (ok) image->SaveToFile("/tmp/screenshot.png");
/// });
/// ```
///
/// **Note:** Platform availability:
/// - macOS: ⚠️ ScreenCaptureKit on macOS 14+; selection uses the system sharing picker
/// - Windows: ⚠️ Windows 10 2004+; picker needs an owner window and both source types enabled; system-selected sources have type Unknown
/// - Linux: ❌ Not implemented - Queries return false and operations fail
/// - Android: ❌ Not implemented - Queries return false and operations fail
/// - iOS: ❌ Not implemented - Queries return false and operations fail
/// - OpenHarmony: ❌ Not implemented - Queries return false and operations fail
class ScreenCapturer {
  ScreenCapturer._();

  /// Checks for a usable capture backend, not permission or target validity.
  static bool isSupported() {
    return c.native_screen_capturer_is_supported();
  }

  /// Checks screen and system audio capture access without prompting.
  ///
  /// Returns: false for denied, undetermined or unavailable permission.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Screen Recording preflight, independent of Accessibility.
  /// - Windows: ⚠️ No shared grant. Returns false, check backend support separately.
  /// - Linux: ⚠️ No shared grant. Returns false, portal grants are per session.
  /// - Android: ❌ Unsupported.
  /// - iOS: ❌ Unsupported.
  /// - OpenHarmony: ❌ Unsupported.
  static bool hasPermission() {
    return c.native_screen_capturer_has_permission();
  }

  /// Requests system capture permission from the UI thread.
  ///
  /// Returns: false when not granted or no shared permission exists.
  ///
  /// **See also:** HasPermission() for platform availability.
  static bool requestPermission() {
    return c.native_screen_capturer_request_permission();
  }

  /// Opens the system recording privacy settings.
  ///
  /// Returns: false when no corresponding page exists or opening it failed.
  ///
  /// **See also:** HasPermission() for platform availability.
  static bool openPermissionSettings() {
    return c.native_screen_capturer_open_permission_settings();
  }

  /// Checks for an available interactive source selection backend.
  static bool isSourceSelectionSupported() {
    return c.native_screen_capturer_is_source_selection_supported();
  }

  /// Checks whether a target kind can be specified without the picker.
  ///
  /// - `type`: Kind to test; None always returns false.
  static bool isDirectCaptureSupported(CaptureSourceType type) {
    return c.native_screen_capturer_is_direct_capture_supported(type.raw);
  }

  /// Selects exactly one source in system UI; only one picker may be pending.
  ///
  /// - `options`: Allowed types and picker owner.
  /// - `callback`: (true, source) on selection, (true, nullptr) on user cancellation, (false, nullptr) on invalid input, denial, unsupported operation or failure.
  static void selectSource(
    CaptureSourceSelectionOptions options,
    void Function(bool, CaptureSource?) callback,
  ) {
    final optionsPointer = options.allocNative();
    final callbackCallable =
        ffi.NativeCallable<
          ffi.Void Function(
            ffi.Bool,
            ffi.Uint64,
            ffi.Uint64,
            ffi.Pointer<ffi.Void>,
          )
        >.listener((
          bool arg0,
          int arg1,
          int delivery,
          ffi.Pointer<ffi.Void> _,
        ) {
          var accept = false;
          try {
            if (!c.native_event_delivery_is_active(delivery)) return;
            callback(
              arg0,
              (() {
                final retained = arg1 == 0 ? 0 : c.native_handle_retain(arg1);
                return retained == 0
                    ? null
                    : CaptureSource.fromHandle(retained);
              })(),
            );
            accept = true;
          } finally {
            c.native_event_delivery_complete(delivery, accept);
          }
        });
    c.native_screen_capturer_select_source(
      optionsPointer.ref,
      callbackCallable.nativeFunction.cast(),
      NativeCallbacks.userData(callbackCallable),
      NativeCallbacks.release,
    );
    CaptureSourceSelectionOptions.freeNative(optionsPointer);
  }

  /// Captures a new frame, optionally cropping it, without saving a file.
  ///
  /// - `source`: Target retained until completion; null or busy sources fail.
  /// - `options`: Physical-pixel crop and cursor policy.
  /// - `callback`: (true, independent image) on success, (false, nullptr) on failure. A returned image remains usable after the source and native frame are released.
  static void capture(
    CaptureSource? source,
    ScreenCaptureOptions options,
    void Function(bool, Image?) callback,
  ) {
    final optionsPointer = options.allocNative();
    final callbackCallable =
        ffi.NativeCallable<
          ffi.Void Function(
            ffi.Bool,
            ffi.Uint64,
            ffi.Uint64,
            ffi.Pointer<ffi.Void>,
          )
        >.listener((
          bool arg0,
          int arg1,
          int delivery,
          ffi.Pointer<ffi.Void> _,
        ) {
          var accept = false;
          try {
            if (!c.native_event_delivery_is_active(delivery)) return;
            callback(
              arg0,
              (() {
                final retained = arg1 == 0 ? 0 : c.native_handle_retain(arg1);
                return retained == 0 ? null : Image.fromHandle(retained);
              })(),
            );
            accept = true;
          } finally {
            c.native_event_delivery_complete(delivery, accept);
          }
        });
    c.native_screen_capturer_capture(
      source?.nativeHandle ?? 0,
      optionsPointer.ref,
      callbackCallable.nativeFunction.cast(),
      NativeCallbacks.userData(callbackCallable),
      NativeCallbacks.release,
    );
    ScreenCaptureOptions.freeNative(optionsPointer);
  }
}
