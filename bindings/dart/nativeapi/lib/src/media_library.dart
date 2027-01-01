// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

// ignore_for_file: unused_import, unnecessary_import

import 'dart:ffi' as ffi;

import 'package:cnativeapi/cnativeapi.dart' as c;
import 'package:ffi/ffi.dart' as pkg_ffi;

import 'image.dart';

import 'shared_types.dart';
import 'callbacks.dart';

/// Raw C enum conversion for [MediaSaveStatus].
extension MediaSaveStatusNativeRaw on MediaSaveStatus {
  /// The corresponding raw C enum value.
  c.native_media_save_status_t get raw =>
      c.native_media_save_status_t.fromValue(value);
}

/// Result returned asynchronously by MediaLibrary save operations.
class MediaSaveResult {
  /// Creates a [MediaSaveResult] value.
  const MediaSaveResult({
    required this.status,
    required this.assetUri,
    required this.errorMessage,
  });

  /// Resulting save status.
  final MediaSaveStatus status;

  /// Platform URI of the saved asset (e.g. `content://`, `ph://`, `file://media/...`, or `file://`).
  final String? assetUri;

  /// Optional diagnostic error message; empty when status is MediaSaveStatus::Ok.
  final String? errorMessage;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MediaSaveResult &&
          other.status == status &&
          other.assetUri == assetUri &&
          other.errorMessage == errorMessage);

  @override
  int get hashCode => Object.hash(status, assetUri, errorMessage);

  @override
  String toString() =>
      'MediaSaveResult(status: $status, assetUri: $assetUri, errorMessage: $errorMessage)';

  /// Reads a [MediaSaveResult] from its native C form.
  factory MediaSaveResult.fromNative(c.native_media_save_result_t raw) =>
      MediaSaveResult(
        status: MediaSaveStatus.fromValue(raw.statusAsInt),
        assetUri: NativeFfi.fromCString(raw.asset_uri),
        errorMessage: NativeFfi.fromCString(raw.error_message),
      );

  /// Allocates the C form; free it with [freeNative].
  ffi.Pointer<c.native_media_save_result_t> allocNative() {
    final pointer = pkg_ffi.calloc<c.native_media_save_result_t>();
    pointer.ref.statusAsInt = status.value;
    pointer.ref.asset_uri = assetUri == null
        ? ffi.nullptr
        : assetUri!.toNativeUtf8().cast<ffi.Char>();
    pointer.ref.error_message = errorMessage == null
        ? ffi.nullptr
        : errorMessage!.toNativeUtf8().cast<ffi.Char>();
    return pointer;
  }

  /// Frees a native C struct previously allocated by [allocNative].
  static void freeNative(ffi.Pointer<c.native_media_save_result_t> pointer) {
    if (pointer.ref.asset_uri != ffi.nullptr) {
      pkg_ffi.calloc.free(pointer.ref.asset_uri);
    }
    if (pointer.ref.error_message != ffi.nullptr) {
      pkg_ffi.calloc.free(pointer.ref.error_message);
    }
    pkg_ffi.calloc.free(pointer);
  }
}

/// Zero-restricted-permission media library saver for images and videos.
///
/// Saves in-memory Image objects, image files, and video files into the system photo/video gallery (mobile) or user Pictures/Videos directory (desktop) without blocking the UI thread and without requiring restricted read/write permissions on modern OS versions.
///
/// All save operations execute file I/O off the UI thread and deliver their completion callback exactly once on the main thread via RunOnMainThread().
///
/// ```cpp
/// auto& library = nativeapi::MediaLibrary::GetInstance();
/// if (nativeapi::MediaLibrary::IsSupported()) {
///   auto image = nativeapi::Image::FromFile("/path/to/poster.png");
///   if (image) {
///     library.SaveImage(image, "MyApp", [](const nativeapi::MediaSaveResult& result) {
///       if (result.status == nativeapi::MediaSaveStatus::Ok) {
///         // Saved asset URI is available in result.asset_uri.
///       }
///     });
///   }
/// }
/// ```
///
/// **Note:** Platform availability:
/// - macOS: ✅ Fully supported - Uses Photos (`PHPhotoLibrary` add-only) in bundled apps with `NSPhotoLibraryAddUsageDescription`; otherwise atomically copies to `~/Pictures` or `~/Movies` and returns a `file://` URI
/// - Windows: ✅ Fully supported - Atomically copies to Known Folder `Pictures` or `Videos` (optional album subfolder) and returns a `file://` URI
/// - Linux: ✅ Fully supported - Atomically copies to `XDG_PICTURES_DIR` or `XDG_VIDEOS_DIR` (optional album subfolder) and returns a `file://` URI
/// - Android: ✅ Fully supported - Zero-permission `MediaStore` `IS_PENDING` streaming insert on API 29+; `WRITE_EXTERNAL_STORAGE` + `MediaScannerConnection` fallback on API 24-28
/// - iOS: ✅ Fully supported - `PHPhotoLibrary` with `PHAccessLevelAddOnly` (`NSPhotoLibraryAddUsageDescription` only) and `PHAssetCreationRequest`
/// - OpenHarmony: ✅ Fully supported - Zero-ACL `photoAccessHelper.showAssetsCreationDialog` + 64 KB worker-thread streaming copy via `@ohos.file.fs`
class MediaLibrary {
  const MediaLibrary._();

  /// The shared instance backed by the native singleton.
  static const MediaLibrary instance = MediaLibrary._();

  /// Checks whether saving media to the system library is supported on this platform.
  ///
  /// Returns: true on Android, iOS, macOS, OpenHarmony, Windows, and Linux; false on WASI.
  bool isSupported() {
    return c.native_media_library_is_supported();
  }

  /// Asynchronously saves an in-memory Image to the system media library.
  ///
  /// Encodes `image` as PNG and stores it into the platform media gallery or user Pictures directory without blocking the UI thread.
  ///
  /// - `image`: Non-null Image to save. Passing nullptr yields MediaSaveStatus::IoError.
  /// - `albumName`: Optional destination album/subfolder name; empty uses the default gallery root.
  /// - `callback`: Completion callback invoked once on the main thread with MediaSaveResult.
  void saveImage(
    Image? image,
    String albumName,
    void Function(MediaSaveResult) callback,
  ) {
    final albumNameNative = albumName.toNativeUtf8().cast<ffi.Char>();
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
              MediaSaveResult.fromNative(
                arg0.cast<c.native_media_save_result_t>().ref,
              ),
            );
            accept = true;
          } finally {
            c.native_event_delivery_complete(delivery, accept);
          }
        });
    c.native_media_library_save_image(
      image?.nativeHandle ?? 0,
      albumNameNative,
      callbackCallable.nativeFunction.cast(),
      NativeCallbacks.userData(callbackCallable),
      NativeCallbacks.release,
    );
    pkg_ffi.calloc.free(albumNameNative);
  }

  /// Asynchronously saves an image file on disk to the system media library.
  ///
  /// Streams the file at `file_path` into the platform media gallery or user Pictures directory without loading the whole file into memory.
  ///
  /// - `filePath`: Path to an existing readable image file.
  /// - `albumName`: Optional destination album/subfolder name; empty uses the default gallery root.
  /// - `callback`: Completion callback invoked once on the main thread with MediaSaveResult.
  void saveImageFile(
    String filePath,
    String albumName,
    void Function(MediaSaveResult) callback,
  ) {
    final filePathNative = filePath.toNativeUtf8().cast<ffi.Char>();
    final albumNameNative = albumName.toNativeUtf8().cast<ffi.Char>();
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
              MediaSaveResult.fromNative(
                arg0.cast<c.native_media_save_result_t>().ref,
              ),
            );
            accept = true;
          } finally {
            c.native_event_delivery_complete(delivery, accept);
          }
        });
    c.native_media_library_save_image_file(
      filePathNative,
      albumNameNative,
      callbackCallable.nativeFunction.cast(),
      NativeCallbacks.userData(callbackCallable),
      NativeCallbacks.release,
    );
    pkg_ffi.calloc.free(filePathNative);
    pkg_ffi.calloc.free(albumNameNative);
  }

  /// Asynchronously saves a video file on disk to the system media library.
  ///
  /// Streams the file at `file_path` in 64 KB chunks into the platform media gallery or user Videos directory without loading the whole video into memory.
  ///
  /// - `filePath`: Path to an existing readable video file.
  /// - `albumName`: Optional destination album/subfolder name; empty uses the default gallery root.
  /// - `callback`: Completion callback invoked once on the main thread with MediaSaveResult.
  void saveVideoFile(
    String filePath,
    String albumName,
    void Function(MediaSaveResult) callback,
  ) {
    final filePathNative = filePath.toNativeUtf8().cast<ffi.Char>();
    final albumNameNative = albumName.toNativeUtf8().cast<ffi.Char>();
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
              MediaSaveResult.fromNative(
                arg0.cast<c.native_media_save_result_t>().ref,
              ),
            );
            accept = true;
          } finally {
            c.native_event_delivery_complete(delivery, accept);
          }
        });
    c.native_media_library_save_video_file(
      filePathNative,
      albumNameNative,
      callbackCallable.nativeFunction.cast(),
      NativeCallbacks.userData(callbackCallable),
      NativeCallbacks.release,
    );
    pkg_ffi.calloc.free(filePathNative);
    pkg_ffi.calloc.free(albumNameNative);
  }
}
