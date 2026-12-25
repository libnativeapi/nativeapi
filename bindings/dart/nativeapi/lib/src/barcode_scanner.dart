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

/// Raw C enum conversion for [BarcodeFormat].
extension BarcodeFormatNativeRaw on BarcodeFormat {
  /// The corresponding raw C enum value.
  c.native_barcode_format_t get raw =>
      c.native_barcode_format_t.fromValue(value);
}

/// Raw C enum conversion for [BarcodeScanStatus].
extension BarcodeScanStatusNativeRaw on BarcodeScanStatus {
  /// The corresponding raw C enum value.
  c.native_barcode_scan_status_t get raw =>
      c.native_barcode_scan_status_t.fromValue(value);
}

/// Configuration options for launching the interactive system barcode scanner UI.
class BarcodeScanOptions {
  /// Creates a [BarcodeScanOptions] value.
  const BarcodeScanOptions({
    required this.formatMask,
    required this.allowGalleryImport,
    required this.enableAutoZoom,
  });

  /// Bitwise OR of BarcodeFormat values; 0 means detect all supported formats.
  final int formatMask;

  /// Whether to allow selecting an image from the photo gallery inside the scanner UI.
  final bool allowGalleryImport;

  /// Whether to enable automatic camera zoom when the OS scanner supports it.
  final bool enableAutoZoom;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is BarcodeScanOptions &&
          other.formatMask == formatMask &&
          other.allowGalleryImport == allowGalleryImport &&
          other.enableAutoZoom == enableAutoZoom);

  @override
  int get hashCode =>
      Object.hash(formatMask, allowGalleryImport, enableAutoZoom);

  @override
  String toString() =>
      'BarcodeScanOptions(formatMask: $formatMask, allowGalleryImport: $allowGalleryImport, enableAutoZoom: $enableAutoZoom)';

  /// Reads a [BarcodeScanOptions] from its native C form.
  factory BarcodeScanOptions.fromNative(c.native_barcode_scan_options_t raw) =>
      BarcodeScanOptions(
        formatMask: raw.format_mask,
        allowGalleryImport: raw.allow_gallery_import,
        enableAutoZoom: raw.enable_auto_zoom,
      );

  /// Allocates the C form; free it with [freeNative].
  ffi.Pointer<c.native_barcode_scan_options_t> allocNative() {
    final pointer = pkg_ffi.calloc<c.native_barcode_scan_options_t>();
    pointer.ref.format_mask = formatMask;
    pointer.ref.allow_gallery_import = allowGalleryImport;
    pointer.ref.enable_auto_zoom = enableAutoZoom;
    return pointer;
  }

  /// Frees a native C struct previously allocated by [allocNative].
  static void freeNative(ffi.Pointer<c.native_barcode_scan_options_t> pointer) {
    pkg_ffi.calloc.free(pointer);
  }
}

/// Single decoded barcode result (IdTypeTag = 49).
///
/// Represents one barcode decoded either from an interactive camera scan or from static image detection. Instances are immutable and created by BarcodeScanner.
///
/// ```cpp
/// auto& scanner = nativeapi::BarcodeScanner::GetInstance();
/// auto img = scanner.GenerateBarcode("https://example.com", nativeapi::BarcodeFormat::QrCode,
///                                    {256, 256});
/// scanner.DetectInImage(img, 0, [](std::shared_ptr<nativeapi::BarcodeScanSession> session) {
///   if (session && session->GetStatus() == nativeapi::BarcodeScanStatus::Ok) {
///     for (const auto& code : session->GetBarcodes()) {
///       auto text = code->GetText();
///       auto fmt = code->GetFormat();
///     }
///   }
/// });
/// ```
class Barcode extends NativeHandle {
  /// Adopts a handle returned by the C API and releases it when this
  /// object becomes unreachable.
  Barcode.fromHandle(int nativeHandle)
    : super.fromHandle(nativeHandle, c.native_barcode_free);

  /// Wraps a handle owned elsewhere; releasing it stays the owner's job.
  Barcode.borrowed(super.nativeHandle) : super.borrowed();

  /// Returns the symbology format of this decoded barcode.
  BarcodeFormat get format {
    final raw = c.native_barcode_get_format(nativeHandle);
    return BarcodeFormat.fromValue(raw.value);
  }

  /// Returns the decoded UTF-8 text payload, or empty string if unavailable.
  String? get text {
    final resultPointer = c.native_barcode_get_text(nativeHandle);
    return NativeFfi.consumeCString(resultPointer);
  }

  /// Returns the raw payload bytes encoded as standard Base64, or empty string if unavailable.
  String? get rawBytesBase64 {
    final resultPointer = c.native_barcode_get_raw_bytes_base64(nativeHandle);
    return NativeFfi.consumeCString(resultPointer);
  }

  /// Returns the bounding rectangle of the barcode in image pixel coordinates with top-left origin, or `{0, 0, 0, 0}` if bounds are unavailable.
  Rectangle get bounds {
    final raw = c.native_barcode_get_bounds(nativeHandle);
    return Rectangle.fromNative(raw);
  }
}

/// Immutable snapshot of a barcode scan or image detection operation (IdTypeTag = 50).
///
/// Delivered asynchronously to callbacks passed to BarcodeScanner::ScanWithSystemUi() and BarcodeScanner::DetectInImage().
///
/// ```cpp
/// auto& scanner = nativeapi::BarcodeScanner::GetInstance();
/// nativeapi::BarcodeScanOptions options;
/// options.format_mask = static_cast<uint32_t>(nativeapi::BarcodeFormat::QrCode);
/// scanner.ScanWithSystemUi(options, [](std::shared_ptr<nativeapi::BarcodeScanSession> session) {
///   if (session && session->GetStatus() == nativeapi::BarcodeScanStatus::Ok) {
///     auto barcodes = session->GetBarcodes();
///   }
/// });
/// ```
class BarcodeScanSession extends NativeHandle {
  /// Adopts a handle returned by the C API and releases it when this
  /// object becomes unreachable.
  BarcodeScanSession.fromHandle(int nativeHandle)
    : super.fromHandle(nativeHandle, c.native_barcode_scan_session_free);

  /// Wraps a handle owned elsewhere; releasing it stays the owner's job.
  BarcodeScanSession.borrowed(super.nativeHandle) : super.borrowed();

  /// Returns the terminal status of this scan or detection session.
  BarcodeScanStatus get status {
    final raw = c.native_barcode_scan_session_get_status(nativeHandle);
    return BarcodeScanStatus.fromValue(raw.value);
  }

  /// Returns a diagnostic error message when status is not Ok, or empty string otherwise.
  String? get errorMessage {
    final resultPointer = c.native_barcode_scan_session_get_error_message(
      nativeHandle,
    );
    return NativeFfi.consumeCString(resultPointer);
  }

  /// Returns all barcodes detected during this session (may be empty).
  List<Barcode> get barcodes {
    final list = c.native_barcode_scan_session_get_barcodes(nativeHandle);
    final items = <Barcode>[];
    if (list.barcodes != ffi.nullptr) {
      for (var i = 0; i < list.count; i++) {
        final handle = list.barcodes[i];
        if (handle != 0) items.add(Barcode.fromHandle(handle));
      }
    }
    final listPointer = pkg_ffi.calloc<c.native_barcode_list_t>();
    listPointer.ref = list;
    // The handles now belong to `items`; free just the array.
    c.native_barcode_list_release(listPointer);
    pkg_ffi.calloc.free(listPointer);
    return items;
  }
}

/// Unified cross-platform system barcode scanner, static image barcode detector, and local barcode image generator.
///
/// Combines three barcode capabilities in a single singleton without requiring applications to build a custom camera preview pipeline:
/// - Interactive system/modal camera scanning on mobile platforms (`ScanWithSystemUi`)
/// - Offline barcode detection from an existing `Image` (`DetectInImage`)
/// - Local 2D/1D barcode rendering into an `Image` (`GenerateBarcode`)
///
/// Asynchronous completion callbacks are always delivered once on the main thread via RunOnMainThread().
///
/// ```cpp
/// auto& scanner = nativeapi::BarcodeScanner::GetInstance();
/// auto qr = scanner.GenerateBarcode("hello", nativeapi::BarcodeFormat::QrCode, {256, 256});
/// if (qr && nativeapi::BarcodeScanner::IsImageDetectionSupported()) {
///   scanner.DetectInImage(qr, 0, [](std::shared_ptr<nativeapi::BarcodeScanSession> session) {
///     if (session && session->GetStatus() == nativeapi::BarcodeScanStatus::Ok) {
///       auto results = session->GetBarcodes();
///     }
///   });
/// }
/// ```
///
/// **Note:** Platform availability:
/// - macOS: ⚠️ Image detection (Vision) and generation (CoreImage + built-in 1D) supported; system camera scanner unsupported
/// - Windows: ⚠️ Offline image detection and generation via built-in portable C++ codec; system camera scanner unsupported
/// - Linux: ⚠️ Offline image detection and generation via built-in portable C++ codec; system camera scanner unsupported
/// - Android: ✅ Fully supported - Reflection-based Google Code Scanner (zero GMS hard dep) with no-GMS camera fallback and built-in C++ codec
/// - iOS: ✅ Fully supported - AVFoundation modal camera scanner (with NSCameraUsageDescription guard), Vision image detection, CoreImage + built-in 1D generation
/// - OpenHarmony: ✅ Fully supported - @kit.ScanKit system scanner (zero camera permission), image detection, and barcode generation with portable C++ fallback
class BarcodeScanner {
  const BarcodeScanner._();

  /// The shared instance backed by the native singleton.
  static const BarcodeScanner instance = BarcodeScanner._();

  /// Checks whether interactive camera-based scanning via ScanWithSystemUi() is supported on the current platform and device.
  ///
  /// Returns: true when interactive scanning can be presented; false on desktop platforms (macOS, Windows, Linux), WASI, or mobile devices without scanner support.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ❌ Not supported - Always returns false
  /// - Windows: ❌ Not supported - Always returns false
  /// - Linux: ❌ Not supported - Always returns false
  /// - Android: ✅ Supported when Android runtime is initialized and GMS scanner or camera hardware is available
  /// - iOS: ✅ Supported on devices with a video capture camera
  /// - OpenHarmony: ✅ Supported when OpenHarmony runtime is initialized with ScanKit
  bool isSystemScannerSupported() {
    return c.native_barcode_scanner_is_system_scanner_supported();
  }

  /// Checks whether static image barcode detection via DetectInImage() is supported on the current platform.
  ///
  /// Returns: true on macOS, iOS, Android, OpenHarmony, Windows, and Linux; false on WASI.
  bool isImageDetectionSupported() {
    return c.native_barcode_scanner_is_image_detection_supported();
  }

  /// Presents the platform's system or modal barcode scanner UI.
  ///
  /// The `callback` is always invoked once on the main thread with a non-null BarcodeScanSession describing the outcome (Ok, Cancelled, PermissionDenied, Failed, or Unsupported).
  ///
  /// - `options`: Scanner configuration including format filter mask, gallery import, and auto-zoom preferences.
  /// - `callback`: Completion callback invoked once on the main thread.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ❌ Not supported - Delivers BarcodeScanStatus::Unsupported
  /// - Windows: ❌ Not supported - Delivers BarcodeScanStatus::Unsupported
  /// - Linux: ❌ Not supported - Delivers BarcodeScanStatus::Unsupported
  /// - Android: ✅ Prefers reflection-loaded Google Code Scanner (zero camera permission), falling back to camera capture + built-in C++ decoder on no-GMS devices
  /// - iOS: ✅ Presents AVFoundation modal scanner controller (checks NSCameraUsageDescription and camera permission)
  /// - OpenHarmony: ✅ Invokes @kit.ScanKit scanBarcode.startScanForResult (zero camera permission)
  void scanWithSystemUi(
    BarcodeScanOptions options,
    void Function(BarcodeScanSession?) callback,
  ) {
    final optionsPointer = options.allocNative();
    final callbackCallable =
        ffi.NativeCallable<
          ffi.Void Function(ffi.Uint64, ffi.Uint64, ffi.Pointer<ffi.Void>)
        >.listener((int arg0, int delivery, ffi.Pointer<ffi.Void> _) {
          var accept = false;
          try {
            if (!c.native_event_delivery_is_active(delivery)) return;
            callback(
              NativeFfi.retainOwned(arg0, BarcodeScanSession.fromHandle),
            );
            accept = true;
          } finally {
            c.native_event_delivery_complete(delivery, accept);
          }
        });
    c.native_barcode_scanner_scan_with_system_ui(
      optionsPointer.ref,
      callbackCallable.nativeFunction.cast(),
      NativeCallbacks.userData(callbackCallable),
      NativeCallbacks.release,
    );
    BarcodeScanOptions.freeNative(optionsPointer);
  }

  /// Asynchronously detects barcodes in a static `image` without blocking the UI thread.
  ///
  /// The `callback` is always invoked once on the main thread with a non-null BarcodeScanSession. Passing a null `image` delivers BarcodeScanStatus::Failed.
  ///
  /// - `image`: Source image to inspect for barcodes.
  /// - `formatMask`: Bitwise OR of BarcodeFormat values to detect; 0 detects all supported formats.
  /// - `callback`: Completion callback invoked once on the main thread.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Uses Vision VNDetectBarcodesRequest with built-in C++ codec fallback
  /// - Windows: ✅ Uses built-in portable C++ barcode decoder on a background thread
  /// - Linux: ✅ Uses built-in portable C++ barcode decoder on a background thread
  /// - Android: ✅ Uses built-in portable C++ barcode decoder on a background thread
  /// - iOS: ✅ Uses Vision VNDetectBarcodesRequest with built-in C++ codec fallback
  /// - OpenHarmony: ✅ Uses @kit.ScanKit detectBarcode.decode with built-in C++ codec fallback
  void detectInImage(
    Image? image,
    int formatMask,
    void Function(BarcodeScanSession?) callback,
  ) {
    final callbackCallable =
        ffi.NativeCallable<
          ffi.Void Function(ffi.Uint64, ffi.Uint64, ffi.Pointer<ffi.Void>)
        >.listener((int arg0, int delivery, ffi.Pointer<ffi.Void> _) {
          var accept = false;
          try {
            if (!c.native_event_delivery_is_active(delivery)) return;
            callback(
              NativeFfi.retainOwned(arg0, BarcodeScanSession.fromHandle),
            );
            accept = true;
          } finally {
            c.native_event_delivery_complete(delivery, accept);
          }
        });
    c.native_barcode_scanner_detect_in_image(
      image?.nativeHandle ?? 0,
      formatMask,
      callbackCallable.nativeFunction.cast(),
      NativeCallbacks.userData(callbackCallable),
      NativeCallbacks.release,
    );
  }

  /// Synchronously generates a barcode image for `content` in `format`.
  ///
  /// - `content`: Text payload to encode; must be non-empty and valid for `format`.
  /// - `format`: Target barcode symbology (must not be BarcodeFormat::Unknown).
  /// - `pixelSize`: Requested output dimensions in pixels (width and height must be &gt; 0).
  ///
  /// Returns: A newly generated Image, or nullptr if parameters are invalid, `content` cannot be encoded in `format`, or generation is unsupported on this platform.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ CoreImage CIFilter (QR, Code128, PDF417, Aztec) + built-in C++ encoder for 1D formats
  /// - Windows: ✅ Built-in portable C++ encoder (QR, Code128, EAN-13, EAN-8, UPC-A, Code39, Code93, Codabar, ITF)
  /// - Linux: ✅ Built-in portable C++ encoder (QR, Code128, EAN-13, EAN-8, UPC-A, Code39, Code93, Codabar, ITF)
  /// - Android: ✅ Built-in portable C++ encoder (zero GMS dependency)
  /// - iOS: ✅ CoreImage CIFilter (QR, Code128, PDF417, Aztec) + built-in C++ encoder for 1D formats
  /// - OpenHarmony: ✅ @kit.ScanKit generateBarcode.createBarcode (off UI thread) with built-in C++ encoder fallback
  Image? generateBarcode(String content, BarcodeFormat format, Size pixelSize) {
    final contentNative = content.toNativeUtf8().cast<ffi.Char>();
    final pixelSizePointer = pixelSize.allocNative();
    final handle = c.native_barcode_scanner_generate_barcode(
      contentNative,
      format.raw,
      pixelSizePointer.ref,
    );
    pkg_ffi.calloc.free(contentNative);
    Size.freeNative(pixelSizePointer);
    if (handle == 0) return null;
    return Image.fromHandle(handle);
  }
}
