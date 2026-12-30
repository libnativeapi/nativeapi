// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

// ignore_for_file: unused_import, unnecessary_import

import 'dart:ffi' as ffi;

import 'package:cnativeapi/cnativeapi.dart' as c;
import 'package:ffi/ffi.dart' as pkg_ffi;

import 'capture_source.dart';
import 'foundation/geometry.dart';
import 'image.dart';
import 'view.dart';
import 'window.dart';

import 'shared_types.dart';
import 'callbacks.dart';

/// Raw C enum conversion for [ViewCaptureMethod].
extension ViewCaptureMethodNativeRaw on ViewCaptureMethod {
  /// The corresponding raw C enum value.
  c.native_view_capture_method_t get raw =>
      c.native_view_capture_method_t.fromValue(value);
}

/// Raw C enum conversion for [ViewCapturePixelFormat].
extension ViewCapturePixelFormatNativeRaw on ViewCapturePixelFormat {
  /// The corresponding raw C enum value.
  c.native_view_capture_pixel_format_t get raw =>
      c.native_view_capture_pixel_format_t.fromValue(value);
}

/// Raw C enum conversion for [ViewCaptureColorSpace].
extension ViewCaptureColorSpaceNativeRaw on ViewCaptureColorSpace {
  /// The corresponding raw C enum value.
  c.native_view_capture_color_space_t get raw =>
      c.native_view_capture_color_space_t.fromValue(value);
}

/// Raw C enum conversion for [ViewCaptureOcclusionBehavior].
extension ViewCaptureOcclusionBehaviorNativeRaw
    on ViewCaptureOcclusionBehavior {
  /// The corresponding raw C enum value.
  c.native_view_capture_occlusion_behavior_t get raw =>
      c.native_view_capture_occlusion_behavior_t.fromValue(value);
}

/// Raw C enum conversion for [ViewCaptureStatus].
extension ViewCaptureStatusNativeRaw on ViewCaptureStatus {
  /// The corresponding raw C enum value.
  c.native_view_capture_status_t get raw =>
      c.native_view_capture_status_t.fromValue(value);
}

/// Configuration for capturing a single View with ScreenCapturer::CaptureView().
///
/// Logical coordinates in `region` use the view-local coordinate system: origin at the view's top-left corner, y growing downwards, measured in logical points (DIPs).
///
/// Capture semantics:
/// - Subviews: child views are included in z-order.
/// - Parent clipping & scroll viewports: when `clip_to_ancestors` is true, the effective capture rectangle is intersected with every clipping ancestor (View::SetClipToBounds(true)), enclosing ScrollView viewport, and the owning window's content area. If the intersection is empty, the request fails with ViewCaptureStatus::EmptyRegion.
/// - Transforms: 2D scale and rotation transforms (View::SetTransform()) expand the effective axis-aligned bounding box in owning-window content coordinates on backends that natively apply transforms (macOS CALayer, Windows WinUI 3 CompositeTransform, Linux GTK 4 CSS transform); classic Win32 and GTK 3 store transforms without applying them natively.
/// - Logical-to-pixel rounding: given effective logical bounds `{x, y, width, height}` and actual scale factor `s > 0`, pixel boundaries are rounded outward with epsilon guarding: `left = floor(x * s + 1e-9)`, `top = floor(y * s + 1e-9)`, `right = ceil((x + width) * s - 1e-9)`, `bottom = ceil((y + height) * s - 1e-9)`, and clamped to the capture surface bounds when clipping applies.
class ViewCaptureOptions {
  /// Creates a [ViewCaptureOptions] value.
  const ViewCaptureOptions({
    required this.method,
    this.windowSource,
    required this.clipToAncestors,
    required this.preserveTransparency,
    required this.includeCursor,
    required this.regionEnabled,
    required this.region,
  });

  /// Capture strategy to use. Auto prefers DirectSnapshot where supported without prompting for OS screen-recording permission.
  final ViewCaptureMethod method;

  /// Optional authorized window capture source to reuse when `method` is ViewCaptureMethod::WindowCrop. Must refer to the target view's owning window; mismatched, non-window, unidentifiable, or busy sources fail cleanly without expanding capture scope. Passing a non-null source with ViewCaptureMethod::DirectSnapshot fails with ViewCaptureStatus::Unsupported.
  final CaptureSource? windowSource;

  /// Clip the captured bounds to clipping ancestors, ScrollView viewports, and the owning window's content area. Setting false requests unclipped view-local rendering and fails with ViewCaptureStatus::Unsupported on methods/backends that cannot render outside ancestor or window clips (including WindowCrop and classic Win32 DirectSnapshot).
  final bool clipToAncestors;

  /// Require transparent backgrounds to be preserved with per-pixel alpha. When true, backends or methods that flatten transparent backgrounds onto an opaque window surface (such as Windows.Graphics.Capture WindowCrop, classic Win32 GDI DirectSnapshot, or opaque macOS windows under WindowCrop) fail explicitly with ViewCaptureStatus::Unsupported instead of silently returning an opaque image. When false, transparent backgrounds are preserved whenever the chosen backend natively supports it, as reported by ViewCaptureResult::preserves_transparency.
  final bool preserveTransparency;

  /// Include the hardware pointer in the captured pixels when using WindowCrop. Always fails with ViewCaptureStatus::Unsupported when used with DirectSnapshot.
  final bool includeCursor;

  /// Capture only the view-local sub-rectangle `region` instead of the full view bounds. When false, `region` is ignored.
  final bool regionEnabled;

  /// Sub-rectangle in view-local logical points (top-left origin, y downwards). Must have finite components with x &gt;= 0, y &gt;= 0, width &gt; 0, height &gt; 0, and lie within the view's logical bounds when `region_enabled` is true.
  final Rectangle region;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ViewCaptureOptions &&
          other.method == method &&
          other.windowSource == windowSource &&
          other.clipToAncestors == clipToAncestors &&
          other.preserveTransparency == preserveTransparency &&
          other.includeCursor == includeCursor &&
          other.regionEnabled == regionEnabled &&
          other.region == region);

  @override
  int get hashCode => Object.hash(
    method,
    windowSource,
    clipToAncestors,
    preserveTransparency,
    includeCursor,
    regionEnabled,
    region,
  );

  @override
  String toString() =>
      'ViewCaptureOptions(method: $method, windowSource: $windowSource, clipToAncestors: $clipToAncestors, preserveTransparency: $preserveTransparency, includeCursor: $includeCursor, regionEnabled: $regionEnabled, region: $region)';

  /// Reads a [ViewCaptureOptions] from its native C form.
  factory ViewCaptureOptions.fromNative(c.native_view_capture_options_t raw) =>
      ViewCaptureOptions(
        method: ViewCaptureMethod.fromValue(raw.methodAsInt),
        windowSource: NativeFfi.retainOwned(
          raw.window_source,
          CaptureSource.fromHandle,
        ),
        clipToAncestors: raw.clip_to_ancestors,
        preserveTransparency: raw.preserve_transparency,
        includeCursor: raw.include_cursor,
        regionEnabled: raw.region_enabled,
        region: Rectangle.fromNative(raw.region),
      );

  /// Allocates the C form; free it with [freeNative].
  ffi.Pointer<c.native_view_capture_options_t> allocNative() {
    final pointer = pkg_ffi.calloc<c.native_view_capture_options_t>();
    pointer.ref.methodAsInt = method.value;
    pointer.ref.window_source = windowSource?.nativeHandle ?? 0;
    pointer.ref.clip_to_ancestors = clipToAncestors;
    pointer.ref.preserve_transparency = preserveTransparency;
    pointer.ref.include_cursor = includeCursor;
    pointer.ref.region_enabled = regionEnabled;
    final regionPointer = region.allocNative();
    pointer.ref.region = regionPointer.ref;
    pkg_ffi.calloc.free(regionPointer);
    return pointer;
  }

  /// Frees a native C struct previously allocated by [allocNative].
  static void freeNative(ffi.Pointer<c.native_view_capture_options_t> pointer) {
    pkg_ffi.calloc.free(pointer);
  }
}

/// Result and metadata delivered once when ScreenCapturer::CaptureView() settles.
///
/// When `status` is ViewCaptureStatus::Succeeded, `image` is a non-null independent SDR image whose dimensions equal `pixel_size` (and `pixel_bounds`.width x `pixel_bounds`.height). On any non-success status, `image` is nullptr and `error_message` provides a human-readable diagnostic.
class ViewCaptureResult {
  /// Creates a [ViewCaptureResult] value.
  const ViewCaptureResult({
    required this.status,
    required this.method,
    required this.viewBackend,
    this.image,
    required this.pixelSize,
    required this.scaleFactor,
    required this.pixelFormat,
    required this.colorSpace,
    required this.occlusionBehavior,
    required this.logicalBounds,
    required this.pixelBounds,
    required this.preservesTransparency,
    required this.errorMessage,
  });

  /// Machine-readable outcome status.
  final ViewCaptureStatus status;

  /// Actual capture method executed (DirectSnapshot or WindowCrop on success).
  final ViewCaptureMethod method;

  /// Actual UI toolkit backend of the target view (Native vs WinUI3).
  final ViewBackend viewBackend;

  /// Independent captured SDR image, or nullptr when status != Succeeded.
  final Image? image;

  /// Captured image dimensions in physical pixels, matching image-&gt;GetSize().
  final Size pixelSize;

  /// Actual backing pixel-to-logical scale factor (&gt; 0 on success, 0 on failure).
  final double scaleFactor;

  /// Pixel channel layout and alpha association of `image`.
  final ViewCapturePixelFormat pixelFormat;

  /// Color space of `image` (ViewCaptureColorSpace::Srgb on success).
  final ViewCaptureColorSpace colorSpace;

  /// Occlusion semantics of the capture path that produced `image`.
  final ViewCaptureOcclusionBehavior occlusionBehavior;

  /// Effective captured rectangle in owning-window content logical points (top-left origin, y downwards) after optional `region` selection and ancestor/viewport clipping.
  final Rectangle logicalBounds;

  /// Rounded integer physical-pixel rectangle corresponding to `logical_bounds` (in window-surface pixels for WindowCrop or content-aligned pixels for DirectSnapshot), using floor(min * scale + 1e-9) and ceil(max * scale - 1e-9).
  final Rectangle pixelBounds;

  /// True when the captured image preserves transparent backgrounds with alpha rather than flattening against an opaque window backdrop.
  final bool preservesTransparency;

  /// Human-readable diagnostic message on failure; empty on success.
  final String? errorMessage;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ViewCaptureResult &&
          other.status == status &&
          other.method == method &&
          other.viewBackend == viewBackend &&
          other.image == image &&
          other.pixelSize == pixelSize &&
          other.scaleFactor == scaleFactor &&
          other.pixelFormat == pixelFormat &&
          other.colorSpace == colorSpace &&
          other.occlusionBehavior == occlusionBehavior &&
          other.logicalBounds == logicalBounds &&
          other.pixelBounds == pixelBounds &&
          other.preservesTransparency == preservesTransparency &&
          other.errorMessage == errorMessage);

  @override
  int get hashCode => Object.hash(
    status,
    method,
    viewBackend,
    image,
    pixelSize,
    scaleFactor,
    pixelFormat,
    colorSpace,
    occlusionBehavior,
    logicalBounds,
    pixelBounds,
    preservesTransparency,
    errorMessage,
  );

  @override
  String toString() =>
      'ViewCaptureResult(status: $status, method: $method, viewBackend: $viewBackend, image: $image, pixelSize: $pixelSize, scaleFactor: $scaleFactor, pixelFormat: $pixelFormat, colorSpace: $colorSpace, occlusionBehavior: $occlusionBehavior, logicalBounds: $logicalBounds, pixelBounds: $pixelBounds, preservesTransparency: $preservesTransparency, errorMessage: $errorMessage)';

  /// Reads a [ViewCaptureResult] from its native C form.
  factory ViewCaptureResult.fromNative(c.native_view_capture_result_t raw) =>
      ViewCaptureResult(
        status: ViewCaptureStatus.fromValue(raw.statusAsInt),
        method: ViewCaptureMethod.fromValue(raw.methodAsInt),
        viewBackend: ViewBackend.fromValue(raw.view_backendAsInt),
        image: NativeFfi.retainOwned(raw.image, Image.fromHandle),
        pixelSize: Size.fromNative(raw.pixel_size),
        scaleFactor: raw.scale_factor,
        pixelFormat: ViewCapturePixelFormat.fromValue(raw.pixel_formatAsInt),
        colorSpace: ViewCaptureColorSpace.fromValue(raw.color_spaceAsInt),
        occlusionBehavior: ViewCaptureOcclusionBehavior.fromValue(
          raw.occlusion_behaviorAsInt,
        ),
        logicalBounds: Rectangle.fromNative(raw.logical_bounds),
        pixelBounds: Rectangle.fromNative(raw.pixel_bounds),
        preservesTransparency: raw.preserves_transparency,
        errorMessage: NativeFfi.fromCString(raw.error_message),
      );

  /// Allocates the C form; free it with [freeNative].
  ffi.Pointer<c.native_view_capture_result_t> allocNative() {
    final pointer = pkg_ffi.calloc<c.native_view_capture_result_t>();
    pointer.ref.statusAsInt = status.value;
    pointer.ref.methodAsInt = method.value;
    pointer.ref.view_backendAsInt = viewBackend.value;
    pointer.ref.image = image?.nativeHandle ?? 0;
    final pixelSizePointer = pixelSize.allocNative();
    pointer.ref.pixel_size = pixelSizePointer.ref;
    pkg_ffi.calloc.free(pixelSizePointer);
    pointer.ref.scale_factor = scaleFactor;
    pointer.ref.pixel_formatAsInt = pixelFormat.value;
    pointer.ref.color_spaceAsInt = colorSpace.value;
    pointer.ref.occlusion_behaviorAsInt = occlusionBehavior.value;
    final logicalBoundsPointer = logicalBounds.allocNative();
    pointer.ref.logical_bounds = logicalBoundsPointer.ref;
    pkg_ffi.calloc.free(logicalBoundsPointer);
    final pixelBoundsPointer = pixelBounds.allocNative();
    pointer.ref.pixel_bounds = pixelBoundsPointer.ref;
    pkg_ffi.calloc.free(pixelBoundsPointer);
    pointer.ref.preserves_transparency = preservesTransparency;
    pointer.ref.error_message = errorMessage == null
        ? ffi.nullptr
        : errorMessage!.toNativeUtf8().cast<ffi.Char>();
    return pointer;
  }

  /// Frees a native C struct previously allocated by [allocNative].
  static void freeNative(ffi.Pointer<c.native_view_capture_result_t> pointer) {
    if (pointer.ref.error_message != ffi.nullptr) {
      pkg_ffi.calloc.free(pointer.ref.error_message);
    }
    pkg_ffi.calloc.free(pointer);
  }
}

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
    parentWindow: NativeFfi.retainOwned(raw.parent_window, Window.fromHandle),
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
              NativeFfi.retainOwned(arg1, CaptureSource.fromHandle),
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
            callback(arg0, NativeFfi.retainOwned(arg1, Image.fromHandle));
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

  /// Checks whether single-view capture is supported for the default view backend.
  ///
  /// Equivalent to IsViewCaptureSupportedForBackend(View::GetDefaultBackend(), method). Never prompts for permission, never creates UI, and does not guarantee runtime permission or target validity.
  ///
  /// - `method`: Capture strategy to query (Auto, DirectSnapshot, or WindowCrop).
  ///
  /// Returns: true if the current platform and default view backend support `method`; false otherwise.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ DirectSnapshot supported via AppKit/CoreAnimation on all supported macOS versions; ⚠️ WindowCrop requires macOS 14+ ScreenCaptureKit and Screen Recording permission.
  /// - Windows: ✅ DirectSnapshot supported independently on both classic Win32 (PrintWindow/GDI, opaque surface) and WinUI 3 (RenderTargetBitmap, preserves per-pixel transparency when compiled with NATIVEAPI_ENABLE_WINUI3); ⚠️ WindowCrop requires Windows 10 2004+ Windows.Graphics.Capture in an interactive desktop session.
  /// - Linux: ✅ DirectSnapshot supported on GTK 4 (GtkWidgetPaintable/GSK) and GTK 3 (Cairo surface draw); ⚠️ WindowCrop supported on GTK 4 only (❌ on GTK 3).
  /// - Android: ❌ Not implemented - Always returns false.
  /// - iOS: ❌ Not implemented - Always returns false.
  /// - OpenHarmony: ❌ Not implemented - Always returns false.
  static bool isViewCaptureSupported(ViewCaptureMethod method) {
    return c.native_screen_capturer_is_view_capture_supported(method.raw);
  }

  /// Checks whether single-view capture is supported for a specific ViewBackend.
  ///
  /// Allows callers on Windows to query classic Win32 (ViewBackend::Native) and WinUI 3 (ViewBackend::WinUI3) capture capabilities independently without confusing the capture API with the view toolkit backend.
  ///
  /// - `backend`: View toolkit backend to test.
  /// - `method`: Capture strategy to test.
  ///
  /// Returns: true if `backend` is available in this build and supports `method`; false otherwise.
  ///
  /// **See also:** IsViewCaptureSupported() for platform availability.
  static bool isViewCaptureSupportedForBackend(
    ViewBackend backend,
    ViewCaptureMethod method,
  ) {
    return c.native_screen_capturer_is_view_capture_supported_for_backend(
      backend.raw,
      method.raw,
    );
  }

  /// Asynchronously captures a single View (or sub-region) into an independent SDR image.
  ///
  /// Calls use the host UI thread and require a running event loop. When the main-thread dispatcher is active, `callback` is invoked on a later UI-loop turn exactly once (never synchronously re-entrant on the caller stack), and IsViewCapturePending() returns false by the time `callback` runs. Without a dispatcher, `callback` is invoked synchronously on the caller thread with ViewCaptureStatus::Failed and 0 is returned. An empty `callback` does nothing and returns 0. Runtime shutdown may revoke pending deliveries.
  ///
  /// Failure and lifecycle guarantees:
  /// - Null or detached view -&gt; ViewCaptureStatus::NotMounted.
  /// - Hidden view, hidden ancestor, hidden window, or minimized window -&gt; ViewCaptureStatus::Hidden.
  /// - Zero-size view or region clipped to empty -&gt; ViewCaptureStatus::EmptyRegion.
  /// - Non-finite, negative, zero-area, or out-of-view `region` -&gt; ViewCaptureStatus::InvalidRegion.
  /// - Unauthorized WindowCrop -&gt; ViewCaptureStatus::PermissionDenied (never bypasses platform authorization or falls back to DirectSnapshot).
  /// - Owning window closed/destroyed while in flight -&gt; ViewCaptureStatus::WindowDestroyed.
  /// - Cancelled via CancelViewCapture() -&gt; ViewCaptureStatus::Cancelled.
  /// - Unsupported backend, method, or option combination (e.g., include_cursor with DirectSnapshot, clip_to_ancestors == false with WindowCrop/Win32, or preserve_transparency == true on opaque backends) -&gt; ViewCaptureStatus::Unsupported.
  ///
  /// - `view`: Target view to capture; retained weakly/safely so destruction is detected.
  /// - `options`: Method, clipping, transparency, cursor, optional window source, and view-local logical sub-region configuration (copied when submitted).
  /// - `callback`: Completion callback invoked once with the image and full capture metadata.
  ///
  /// Returns: Non-zero request identifier for querying or cancelling the in-flight capture, or 0 if `callback` is empty or settled synchronously without a dispatcher.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ ViewBackend::Native DirectSnapshot renders the NSView/CALayer subtree into an sRGB Bgra8Premultiplied bitmap at NSWindow.backingScaleFactor, preserving transparent backgrounds, nested semi-transparent subviews, parent masksToBounds, NSScrollView viewport clipping, and CALayer transforms, immune to external window occlusion. WindowCrop (macOS 14+) captures via ScreenCaptureKit with initWithDesktopIndependentWindow: (occlusion excluded, requires Screen Recording permission, preserves alpha only when NSWindow.opaque is false).
  /// - Windows (Classic Win32 / ViewBackend::Native): ✅ DirectSnapshot renders the owning window client surface via PrintWindow (PW_CLIENTONLY | PW_RENDERFULLCONTENT) at Per-Monitor V2 DPI and crops to the view's clipped HWND bounds (Bgra8Straight, sRGB, occlusion excluded; flattens transparent backgrounds to opaque so preserve_transparency == true and clip_to_ancestors == false report Unsupported; child HWND transforms are stored only). WindowCrop uses Windows.Graphics.Capture (Bgra8Straight, sRGB, occlusion excluded, opaque).
  /// - Windows (WinUI 3 / ViewBackend::WinUI3): ✅ DirectSnapshot renders the XAML UIElement via RenderTargetBitmap at XamlRoot.RasterizationScale (unpremultiplied to Bgra8Straight, sRGB, occlusion excluded, preserves per-pixel transparent backgrounds, nested semi-transparent controls, ScrollViewer clipping, Clip, and CompositeTransform; supports both clip_to_ancestors true and false). WindowCrop uses Windows.Graphics.Capture cropped to TransformToVisual bounds (Bgra8Straight, sRGB, occlusion excluded, opaque).
  /// - Linux: ✅ ViewBackend::Native DirectSnapshot uses GtkWidgetPaintable + GSK Cairo renderer on GTK 4 or gtk_widget_draw to a Cairo ARGB32 surface on GTK 3 at gtk_widget_get_scale_factor (Rgba8Straight, sRGB, occlusion excluded, preserves transparent backgrounds, ScrollView/overflow clipping, and GTK 4 CSS transforms). WindowCrop is supported on GTK 4 (GtkWindow paintable crop) and unsupported on GTK 3.
  /// - Android: ❌ Not implemented - Completes with ViewCaptureStatus::Unsupported.
  /// - iOS: ❌ Not implemented - Completes with ViewCaptureStatus::Unsupported.
  /// - OpenHarmony: ❌ Not implemented - Completes with ViewCaptureStatus::Unsupported.
  static ViewCaptureRequestId captureView(
    View? view,
    ViewCaptureOptions options,
    void Function(ViewCaptureResult) callback,
  ) {
    final optionsPointer = options.allocNative();
    final callbackCallable =
        ffi.NativeCallable<
          ffi.Void Function(
            ffi.Pointer<ffi.Void>,
            ffi.Uint64,
            ffi.Pointer<ffi.Void>,
          )
        >.listener((
          ffi.Pointer<ffi.Void> arg0,
          int delivery,
          ffi.Pointer<ffi.Void> _,
        ) {
          var accept = false;
          try {
            if (!c.native_event_delivery_is_active(delivery)) return;
            if (arg0 == ffi.nullptr) return;
            callback(
              ViewCaptureResult.fromNative(
                arg0.cast<c.native_view_capture_result_t>().ref,
              ),
            );
            accept = true;
          } finally {
            c.native_event_delivery_complete(delivery, accept);
          }
        });
    final result = c.native_screen_capturer_capture_view(
      view?.nativeHandle ?? 0,
      optionsPointer.ref,
      callbackCallable.nativeFunction.cast(),
      NativeCallbacks.userData(callbackCallable),
      NativeCallbacks.release,
    );
    ViewCaptureOptions.freeNative(optionsPointer);
    return result;
  }

  /// Cancels an in-flight asynchronous view capture request.
  ///
  /// When `request_id` refers to a pending request, aborts underlying native capture work where possible and delivers ViewCaptureStatus::Cancelled exactly once to the request's callback on the main thread. Safe to call multiple times or after settlement.
  ///
  /// - `requestId`: Identifier returned by CaptureView().
  ///
  /// Returns: true if the request was pending and cancellation was accepted; false if `request_id` is 0, unknown, or already settled.
  static bool cancelViewCapture(ViewCaptureRequestId requestId) {
    return c.native_screen_capturer_cancel_view_capture(requestId);
  }

  /// Checks whether a view capture request is still in flight.
  ///
  /// - `requestId`: Identifier returned by CaptureView().
  ///
  /// Returns: true while the request has not yet settled or been cancelled; false otherwise.
  static bool isViewCapturePending(ViewCaptureRequestId requestId) {
    return c.native_screen_capturer_is_view_capture_pending(requestId);
  }
}
