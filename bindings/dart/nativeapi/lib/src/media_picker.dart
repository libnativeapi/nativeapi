// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

// ignore_for_file: unused_import, unnecessary_import

import 'dart:ffi' as ffi;

import 'package:cnativeapi/cnativeapi.dart' as c;
import 'package:ffi/ffi.dart' as pkg_ffi;

import 'foundation/geometry.dart';
import 'image.dart';

import 'shared_types.dart';
import 'callbacks.dart';

/// Raw C enum conversion for [MediaType].
extension MediaTypeNativeRaw on MediaType {
  /// The corresponding raw C enum value.
  c.native_media_type_t get raw => c.native_media_type_t.fromValue(value);
}

/// Raw C enum conversion for [MediaFilter].
extension MediaFilterNativeRaw on MediaFilter {
  /// The corresponding raw C enum value.
  c.native_media_filter_t get raw => c.native_media_filter_t.fromValue(value);
}

/// Raw C enum conversion for [CameraDevice].
extension CameraDeviceNativeRaw on CameraDevice {
  /// The corresponding raw C enum value.
  c.native_camera_device_t get raw => c.native_camera_device_t.fromValue(value);
}

/// Raw C enum conversion for [MediaPickStatus].
extension MediaPickStatusNativeRaw on MediaPickStatus {
  /// The corresponding raw C enum value.
  c.native_media_pick_status_t get raw =>
      c.native_media_pick_status_t.fromValue(value);
}

/// Configuration options for MediaPicker::PickMedia().
class MediaPickOptions {
  /// Creates a [MediaPickOptions] value.
  const MediaPickOptions({
    required this.filter,
    required this.maxSelection,
    required this.includeLivePhoto,
    required this.maxDimensionPx,
    required this.imageQuality,
  });

  /// Media types shown in the picker.
  final MediaFilter filter;

  /// Maximum number of items selectable in one session (1 = single-select; &lt;= 0 = unlimited).
  final int maxSelection;

  /// Whether to request Live Photo / Moving Photo paired video extraction when supported.
  final bool includeLivePhoto;

  /// Optional maximum pixel dimension for picked images; 0 keeps original resolution.
  final int maxDimensionPx;

  /// JPEG/re-encoding quality in (0.0, 1.0\] used when downscaling images.
  final double imageQuality;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MediaPickOptions &&
          other.filter == filter &&
          other.maxSelection == maxSelection &&
          other.includeLivePhoto == includeLivePhoto &&
          other.maxDimensionPx == maxDimensionPx &&
          other.imageQuality == imageQuality);

  @override
  int get hashCode => Object.hash(
    filter,
    maxSelection,
    includeLivePhoto,
    maxDimensionPx,
    imageQuality,
  );

  @override
  String toString() =>
      'MediaPickOptions(filter: $filter, maxSelection: $maxSelection, includeLivePhoto: $includeLivePhoto, maxDimensionPx: $maxDimensionPx, imageQuality: $imageQuality)';

  /// Reads a [MediaPickOptions] from its native C form.
  factory MediaPickOptions.fromNative(c.native_media_pick_options_t raw) =>
      MediaPickOptions(
        filter: MediaFilter.fromValue(raw.filterAsInt),
        maxSelection: raw.max_selection,
        includeLivePhoto: raw.include_live_photo,
        maxDimensionPx: raw.max_dimension_px,
        imageQuality: raw.image_quality,
      );

  /// Allocates the C form; free it with [freeNative].
  ffi.Pointer<c.native_media_pick_options_t> allocNative() {
    final pointer = pkg_ffi.calloc<c.native_media_pick_options_t>();
    pointer.ref.filterAsInt = filter.value;
    pointer.ref.max_selection = maxSelection;
    pointer.ref.include_live_photo = includeLivePhoto;
    pointer.ref.max_dimension_px = maxDimensionPx;
    pointer.ref.image_quality = imageQuality;
    return pointer;
  }

  /// Frees a native C struct previously allocated by [allocNative].
  static void freeNative(ffi.Pointer<c.native_media_pick_options_t> pointer) {
    pkg_ffi.calloc.free(pointer);
  }
}

/// Configuration options for MediaPicker::CaptureFromCamera().
class CameraCaptureOptions {
  /// Creates a [CameraCaptureOptions] value.
  const CameraCaptureOptions({
    required this.captureType,
    required this.preferredCamera,
    required this.maxVideoDurationSeconds,
    required this.imageQuality,
  });

  /// Capture mode: MediaType::Image for still photography or MediaType::Video for recording.
  final MediaType captureType;

  /// Preferred camera facing direction (Rear or Front).
  final CameraDevice preferredCamera;

  /// Maximum video recording duration in seconds (ignored for still image capture).
  final double maxVideoDurationSeconds;

  /// JPEG encoding quality in (0.0, 1.0\] used for captured still images.
  final double imageQuality;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CameraCaptureOptions &&
          other.captureType == captureType &&
          other.preferredCamera == preferredCamera &&
          other.maxVideoDurationSeconds == maxVideoDurationSeconds &&
          other.imageQuality == imageQuality);

  @override
  int get hashCode => Object.hash(
    captureType,
    preferredCamera,
    maxVideoDurationSeconds,
    imageQuality,
  );

  @override
  String toString() =>
      'CameraCaptureOptions(captureType: $captureType, preferredCamera: $preferredCamera, maxVideoDurationSeconds: $maxVideoDurationSeconds, imageQuality: $imageQuality)';

  /// Reads a [CameraCaptureOptions] from its native C form.
  factory CameraCaptureOptions.fromNative(
    c.native_camera_capture_options_t raw,
  ) => CameraCaptureOptions(
    captureType: MediaType.fromValue(raw.capture_typeAsInt),
    preferredCamera: CameraDevice.fromValue(raw.preferred_cameraAsInt),
    maxVideoDurationSeconds: raw.max_video_duration_seconds,
    imageQuality: raw.image_quality,
  );

  /// Allocates the C form; free it with [freeNative].
  ffi.Pointer<c.native_camera_capture_options_t> allocNative() {
    final pointer = pkg_ffi.calloc<c.native_camera_capture_options_t>();
    pointer.ref.capture_typeAsInt = captureType.value;
    pointer.ref.preferred_cameraAsInt = preferredCamera.value;
    pointer.ref.max_video_duration_seconds = maxVideoDurationSeconds;
    pointer.ref.image_quality = imageQuality;
    return pointer;
  }

  /// Frees a native C struct previously allocated by [allocNative].
  static void freeNative(
    ffi.Pointer<c.native_camera_capture_options_t> pointer,
  ) {
    pkg_ffi.calloc.free(pointer);
  }
}

/// Outcome of a MediaPicker::CaptureFromCamera() operation.
class CameraCaptureResult {
  /// Creates a [CameraCaptureResult] value.
  const CameraCaptureResult({
    required this.status,
    this.asset,
    required this.errorMessage,
  });

  /// Outcome status of the camera capture.
  final MediaPickStatus status;

  /// Captured media asset when status is Ok; nullptr otherwise.
  final MediaAsset? asset;

  /// Diagnostic error message on failure or permission denial; empty otherwise.
  final String? errorMessage;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CameraCaptureResult &&
          other.status == status &&
          other.asset == asset &&
          other.errorMessage == errorMessage);

  @override
  int get hashCode => Object.hash(status, asset, errorMessage);

  @override
  String toString() =>
      'CameraCaptureResult(status: $status, asset: $asset, errorMessage: $errorMessage)';

  /// Reads a [CameraCaptureResult] from its native C form.
  factory CameraCaptureResult.fromNative(
    c.native_camera_capture_result_t raw,
  ) => CameraCaptureResult(
    status: MediaPickStatus.fromValue(raw.statusAsInt),
    asset: NativeFfi.retainOwned(raw.asset, MediaAsset.fromHandle),
    errorMessage: NativeFfi.fromCString(raw.error_message),
  );

  /// Allocates the C form; free it with [freeNative].
  ffi.Pointer<c.native_camera_capture_result_t> allocNative() {
    final pointer = pkg_ffi.calloc<c.native_camera_capture_result_t>();
    pointer.ref.statusAsInt = status.value;
    pointer.ref.asset = asset?.nativeHandle ?? 0;
    pointer.ref.error_message = errorMessage == null
        ? ffi.nullptr
        : errorMessage!.toNativeUtf8().cast<ffi.Char>();
    return pointer;
  }

  /// Frees a native C struct previously allocated by [allocNative].
  static void freeNative(
    ffi.Pointer<c.native_camera_capture_result_t> pointer,
  ) {
    if (pointer.ref.error_message != ffi.nullptr) {
      pkg_ffi.calloc.free(pointer.ref.error_message);
    }
    pkg_ffi.calloc.free(pointer);
  }
}

/// Picked or captured media asset cached locally (IdTypeTag = 46).
///
/// Represents an immutable media item copied into the application's temporary or cache sandbox directory (`nativeapi_media/`) via 64 KB chunked streaming so large videos never exhaust process memory. Call ReleaseLocalCopy() when the cached file is no longer needed.
///
/// ```cpp
/// auto& picker = nativeapi::MediaPicker::GetInstance();
/// nativeapi::MediaPickOptions opts;
/// opts.filter = nativeapi::MediaFilter::ImagesAndVideos;
/// opts.max_selection = 4;
/// picker.PickMedia(opts, [](std::shared_ptr<nativeapi::MediaPickSession> session) {
///   if (!session || session->GetStatus() != nativeapi::MediaPickStatus::Ok) {
///     return;
///   }
///   for (const auto& asset : session->GetAssets()) {
///     asset->LoadThumbnail(256, [](bool ok, std::shared_ptr<nativeapi::Image> thumb) {
///       if (ok && thumb) {
///         auto size = thumb->GetSize();
///         (void)size;
///       }
///     });
///   }
/// });
/// ```
class MediaAsset extends NativeHandle {
  /// Adopts a handle returned by the C API and releases it when this
  /// object becomes unreachable.
  MediaAsset.fromHandle(int nativeHandle)
    : super.fromHandle(nativeHandle, c.native_media_asset_free);

  /// Wraps a handle owned elsewhere; releasing it stays the owner's job.
  MediaAsset.borrowed(super.nativeHandle) : super.borrowed();

  /// Returns the resolved media type of this asset.
  MediaType get mediaType {
    final raw = c.native_media_asset_get_media_type(nativeHandle);
    return MediaType.fromValue(raw.value);
  }

  /// Returns the original platform URI or path reported by the picker or camera.
  String? get sourceUri {
    final resultPointer = c.native_media_asset_get_source_uri(nativeHandle);
    return NativeFfi.consumeCString(resultPointer);
  }

  /// Returns the local readable cache file path, or empty string if released/unavailable.
  String? get localPath {
    final resultPointer = c.native_media_asset_get_local_path(nativeHandle);
    return NativeFfi.consumeCString(resultPointer);
  }

  /// Returns the display file name of this asset.
  String? get fileName {
    final resultPointer = c.native_media_asset_get_file_name(nativeHandle);
    return NativeFfi.consumeCString(resultPointer);
  }

  /// Returns the MIME type of this asset (for example, "image/jpeg" or "video/mp4").
  String? get mimeType {
    final resultPointer = c.native_media_asset_get_mime_type(nativeHandle);
    return NativeFfi.consumeCString(resultPointer);
  }

  /// Returns the byte size of the local cached copy, or 0 if unknown.
  int get byteSize {
    return c.native_media_asset_get_byte_size(nativeHandle);
  }

  /// Returns the media pixel dimensions (width x height), or Size{0, 0} if unknown.
  Size get pixelSize {
    final raw = c.native_media_asset_get_pixel_size(nativeHandle);
    return Size.fromNative(raw);
  }

  /// Returns the video duration in seconds, or 0.0 for still images or unknown durations.
  double get duration {
    return c.native_media_asset_get_duration(nativeHandle);
  }

  /// Returns the local cached path of the paired video for Live Photo / Moving Photo assets.
  ///
  /// Returns: Local file path of the paired video, or std::nullopt if this asset has no paired video.
  String? get pairedVideoLocalPath {
    final resultPointer = c.native_media_asset_get_paired_video_local_path(
      nativeHandle,
    );
    return NativeFfi.consumeCString(resultPointer);
  }

  /// Asynchronously decodes a scaled thumbnail Image for this asset without blocking the UI thread.
  ///
  /// Generates a downscaled thumbnail (or first keyframe for videos) fitting within `max_dimension_px` on its longer edge, then invokes `callback` once on the main thread with `(true, image)` on success or `(false, nullptr)` on failure.
  ///
  /// - `maxDimensionPx`: Maximum width or height in pixels; values &lt;= 0 default to 256.
  /// - `callback`: Completion callback receiving success flag and thumbnail Image (or nullptr).
  void loadThumbnail(int maxDimensionPx, void Function(bool, Image?) callback) {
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
    c.native_media_asset_load_thumbnail(
      nativeHandle,
      maxDimensionPx,
      callbackCallable.nativeFunction.cast(),
      NativeCallbacks.userData(callbackCallable),
      NativeCallbacks.release,
    );
  }

  /// Deletes the local cached copy (and any paired video copy) managed by this asset.
  ///
  /// Returns: true if a cached file was deleted; false if already released, absent, or deletion failed.
  bool releaseLocalCopy() {
    return c.native_media_asset_release_local_copy(nativeHandle);
  }
}

/// Immutable snapshot of a MediaPicker::PickMedia() operation (IdTypeTag = 47).
class MediaPickSession extends NativeHandle {
  /// Adopts a handle returned by the C API and releases it when this
  /// object becomes unreachable.
  MediaPickSession.fromHandle(int nativeHandle)
    : super.fromHandle(nativeHandle, c.native_media_pick_session_free);

  /// Wraps a handle owned elsewhere; releasing it stays the owner's job.
  MediaPickSession.borrowed(super.nativeHandle) : super.borrowed();

  /// Returns the outcome status of the pick operation.
  MediaPickStatus get status {
    final raw = c.native_media_pick_session_get_status(nativeHandle);
    return MediaPickStatus.fromValue(raw.value);
  }

  /// Returns a diagnostic error message when GetStatus() is Failed or PermissionDenied, or empty string otherwise.
  String? get errorMessage {
    final resultPointer = c.native_media_pick_session_get_error_message(
      nativeHandle,
    );
    return NativeFfi.consumeCString(resultPointer);
  }

  /// Returns the picked media assets in user-selected order; empty unless GetStatus() == MediaPickStatus::Ok.
  List<MediaAsset> get assets {
    final list = c.native_media_pick_session_get_assets(nativeHandle);
    final items = <MediaAsset>[];
    if (list.media_assets != ffi.nullptr) {
      for (var i = 0; i < list.count; i++) {
        final handle = list.media_assets[i];
        if (handle != 0) items.add(MediaAsset.fromHandle(handle));
      }
    }
    final listPointer = pkg_ffi.calloc<c.native_media_asset_list_t>();
    listPointer.ref = list;
    // The handles now belong to `items`; free just the array.
    c.native_media_asset_list_release(listPointer);
    pkg_ffi.calloc.free(listPointer);
    return items;
  }
}

/// Zero-gallery-permission system photo/video picker and system camera capture manager.
///
/// Uses each operating system's out-of-process security picker for gallery selection so mobile apps never need to request broad photo library read permissions (`READ_MEDIA_IMAGES`, `NSPhotoLibraryUsageDescription`, or OpenHarmony restricted ACL `ohos.permission.READ_IMAGEVIDEO`). Selected and captured media are streamed in 64 KB chunks into the app cache directory so 100 MB+ videos do not spike memory usage.
///
/// ```cpp
/// auto& picker = nativeapi::MediaPicker::GetInstance();
/// if (nativeapi::MediaPicker::IsSupported()) {
///   nativeapi::MediaPickOptions options;
///   options.filter = nativeapi::MediaFilter::Images;
///   options.max_selection = 3;
///   picker.PickMedia(options, [](std::shared_ptr<nativeapi::MediaPickSession> session) {
///     if (session && session->GetStatus() == nativeapi::MediaPickStatus::Ok) {
///       for (const auto& asset : session->GetAssets()) {
///         asset->ReleaseLocalCopy();
///       }
///     }
///   });
/// }
/// ```
///
/// **Note:** Platform availability:
/// - macOS: ✅ Gallery picking via NSOpenPanel (filtered by media extensions) with ImageIO/AVAsset metadata and thumbnails; IsCameraSupported() returns false
/// - Windows: ✅ Gallery picking via native FileDialog (filtered by media extensions) with WIC/Media Foundation metadata and thumbnails; IsCameraSupported() returns false
/// - Linux: ✅ Gallery picking via GTK FileDialog (filtered by media extensions) with GDK-Pixbuf/header metadata and thumbnails; IsCameraSupported() returns false
/// - Android: ✅ Android Photo Picker (ACTION_PICK_IMAGES on API 33+/R-ext, zero storage permissions) with SAF fallback, plus MediaStore camera capture via FileProvider
/// - iOS: ✅ PHPickerViewController (zero NSPhotoLibraryUsageDescription) with Live Photo paired video extraction, plus UIImagePickerController camera capture (requires NSCameraUsageDescription)
/// - OpenHarmony: ✅ Zero-ACL PhotoViewPicker (@ohos.file.photoAccessHelper) and system cameraPicker.pick (@ohos.multimedia.cameraPicker) with 64 KB @ohos.file.fs streaming copy
class MediaPicker {
  const MediaPicker._();

  /// The shared instance backed by the native singleton.
  static const MediaPicker instance = MediaPicker._();

  /// Checks whether system media gallery picking is supported on this platform.
  ///
  /// Returns: true on macOS, Windows, Linux, Android, iOS, and OpenHarmony (when host is initialized); false on WASI or unavailable hosts.
  bool isSupported() {
    return c.native_media_picker_is_supported();
  }

  /// Checks whether system camera capture is supported on the current platform and device.
  ///
  /// Returns: true on mobile platforms with camera hardware/picker support; false on desktop and WASI.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ❌ Not applicable - Always returns false
  /// - Windows: ❌ Not applicable - Always returns false
  /// - Linux: ❌ Not applicable - Always returns false
  /// - Android: ✅ Checks PackageManager.FEATURE_CAMERA_ANY
  /// - iOS: ✅ Checks UIImagePickerController camera source availability
  /// - OpenHarmony: ✅ Checks @ohos.multimedia.cameraPicker availability
  bool isCameraSupported() {
    return c.native_media_picker_is_camera_supported();
  }

  /// Asynchronously opens the system media gallery picker without requesting broad photo permissions.
  ///
  /// Selected items are streamed in 64 KB chunks into the application cache directory on a worker thread and delivered once on the main thread via `callback`.
  ///
  /// - `options`: Picker filter, selection limit, Live Photo, and optional image downscaling settings.
  /// - `callback`: Completion callback receiving a non-null MediaPickSession snapshot.
  void pickMedia(
    MediaPickOptions options,
    void Function(MediaPickSession?) callback,
  ) {
    final optionsPointer = options.allocNative();
    final callbackCallable =
        ffi.NativeCallable<
          ffi.Void Function(ffi.Uint64, ffi.Uint64, ffi.Pointer<ffi.Void>)
        >.listener((int arg0, int delivery, ffi.Pointer<ffi.Void> _) {
          var accept = false;
          try {
            if (!c.native_event_delivery_is_active(delivery)) return;
            callback(NativeFfi.retainOwned(arg0, MediaPickSession.fromHandle));
            accept = true;
          } finally {
            c.native_event_delivery_complete(delivery, accept);
          }
        });
    c.native_media_picker_pick_media(
      optionsPointer.ref,
      callbackCallable.nativeFunction.cast(),
      NativeCallbacks.userData(callbackCallable),
      NativeCallbacks.release,
    );
    MediaPickOptions.freeNative(optionsPointer);
  }

  /// Asynchronously opens the system camera UI to capture a photo or video.
  ///
  /// Delivers the captured asset (or status) once on the main thread via `callback`. On platforms where IsCameraSupported() is false, completes immediately with MediaPickStatus::Unsupported.
  ///
  /// - `options`: Capture media type (Image or Video), preferred camera lens, duration limit, and quality.
  /// - `callback`: Completion callback receiving a CameraCaptureResult.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ❌ Not supported - Completes with MediaPickStatus::Unsupported
  /// - Windows: ❌ Not supported - Completes with MediaPickStatus::Unsupported
  /// - Linux: ❌ Not supported - Completes with MediaPickStatus::Unsupported
  /// - Android: ✅ Launches ACTION_IMAGE_CAPTURE / ACTION_VIDEO_CAPTURE with FileProvider output URI
  /// - iOS: ✅ Launches UIImagePickerController in Camera mode (requires NSCameraUsageDescription)
  /// - OpenHarmony: ✅ Launches @ohos.multimedia.cameraPicker.pick() (zero camera permission prompt)
  void captureFromCamera(
    CameraCaptureOptions options,
    void Function(CameraCaptureResult) callback,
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
              CameraCaptureResult.fromNative(
                arg0.cast<c.native_camera_capture_result_t>().ref,
              ),
            );
            accept = true;
          } finally {
            c.native_event_delivery_complete(delivery, accept);
          }
        });
    c.native_media_picker_capture_from_camera(
      optionsPointer.ref,
      callbackCallable.nativeFunction.cast(),
      NativeCallbacks.userData(callbackCallable),
      NativeCallbacks.release,
    );
    CameraCaptureOptions.freeNative(optionsPointer);
  }
}
