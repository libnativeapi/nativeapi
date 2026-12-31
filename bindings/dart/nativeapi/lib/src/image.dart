// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

// ignore_for_file: unused_import, unnecessary_import

import 'dart:ffi' as ffi;
import 'dart:typed_data';

import 'package:cnativeapi/cnativeapi.dart' as c;
import 'package:ffi/ffi.dart' as pkg_ffi;

import 'foundation/geometry.dart';

import 'shared_types.dart';
import 'callbacks.dart';

/// Orientation-normalized RGBA8888 pixel buffer returned by Image::DecodeOrientedRGBA().
///
/// `pixels` holds tightly packed row-major 8-bit RGBA pixels (`width * height * 4` bytes) with EXIF orientation already applied. When decoding fails or the image is invalid, `width` and `height` are `0` and `pixels` is empty.
class ImageRGBABuffer {
  /// Creates a [ImageRGBABuffer] value.
  const ImageRGBABuffer({
    required this.width,
    required this.height,
    required this.pixels,
  });

  /// Decoded image width in pixels (0 on failure).
  final int width;

  /// Decoded image height in pixels (0 on failure).
  final int height;

  /// Tightly packed RGBA8888 pixel bytes (`width * height * 4` bytes).
  final Uint8List pixels;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ImageRGBABuffer &&
          other.width == width &&
          other.height == height &&
          _listEquals(other.pixels, pixels));

  @override
  int get hashCode => Object.hash(width, height, Object.hashAll(pixels));

  @override
  String toString() =>
      'ImageRGBABuffer(width: $width, height: $height, pixels: $pixels)';

  static bool _listEquals<T>(List<T> a, List<T> b) {
    if (a.length != b.length) return false;
    for (var i = 0; i < a.length; i++) {
      if (a[i] != b[i]) return false;
    }
    return true;
  }

  /// Reads a [ImageRGBABuffer] from its native C form.
  factory ImageRGBABuffer.fromNative(c.native_image_rgba_buffer_t raw) =>
      ImageRGBABuffer(
        width: raw.width,
        height: raw.height,
        pixels: NativeFfi.readBytes(raw.pixels),
      );

  /// Allocates the C form; free it with [freeNative].
  ffi.Pointer<c.native_image_rgba_buffer_t> allocNative() {
    final pointer = pkg_ffi.calloc<c.native_image_rgba_buffer_t>();
    pointer.ref.width = width;
    pointer.ref.height = height;
    pointer.ref.pixels.data = NativeFfi.allocBytesBuffer(pixels);
    pointer.ref.pixels.length = pixels.length;
    return pointer;
  }

  /// Frees a native C struct previously allocated by [allocNative].
  static void freeNative(ffi.Pointer<c.native_image_rgba_buffer_t> pointer) {
    if (pointer.ref.pixels.data != ffi.nullptr) {
      pkg_ffi.calloc.free(pointer.ref.pixels.data);
    }
    pkg_ffi.calloc.free(pointer);
  }
}

/// Image class for cross-platform image handling.
///
/// This class provides a unified interface for working with images across different platforms. It supports multiple initialization methods including file paths, base64-encoded data, and system icons.
///
/// The Image class is designed to be used with UI components like TrayIcon and MenuItem that require icon images.
///
/// Features:
/// - Load images from file paths
/// - Load images from base64-encoded strings
/// - Automatic format detection and conversion
/// - Memory-efficient internal representation
///
/// **Example**
///
/// ```cpp
/// // Create image from file path
/// auto image1 = Image::FromFile("/path/to/icon.png");
///
/// // Create image from base64 string
/// auto image2 = Image::FromBase64("data:image/png;base64,iVBORw0KGgo...");
///
/// // Use with TrayIcon
/// trayIcon->SetIcon(image1);
///
/// // Use with MenuItem
/// menuItem->SetIcon(image2);
///
/// // Empty/null image representation
/// std::shared_ptr<Image> emptyImage = nullptr;
///
/// // Assignment using shared_ptr (recommended)
/// auto newImage = image1;  // Creates a new shared_ptr pointing to same object
///
/// // Get image dimensions
/// auto size = image1->GetSize();
/// if (size.width > 0 && size.height > 0) {
///     std::cout << "Image size: " << size.width << "x" << size.height <<
/// std::endl;
/// }
///
/// // Get image format for debugging
/// std::string format = image1->GetFormat();
/// std::cout << "Image format: " << format << std::endl;
/// ```
///
/// **Note:** This class uses the PIMPL idiom to hide platform-specific implementation details and ensure binary compatibility.
///
/// **Note:** All Image instances must be created using static factory methods (FromFile, FromBase64). Empty/null images are represented using std::shared_ptr&lt;Image&gt;{nullptr}.
///
/// **Note:** Assignment operations are not supported to avoid resource management issues with platform-specific native objects. Use shared_ptr assignment instead: `auto newImage = oldImage;`
class Image extends NativeHandle {
  /// Adopts a handle returned by the C API and releases it when this
  /// object becomes unreachable.
  Image.fromHandle(int nativeHandle)
    : super.fromHandle(nativeHandle, c.native_image_free);

  /// Wraps a handle owned elsewhere; releasing it stays the owner's job.
  Image.borrowed(super.nativeHandle) : super.borrowed();

  /// Create an image from a file path.
  ///
  /// Loads an image from the specified file path on disk. The image format is automatically detected based on the file contents.
  ///
  /// **Example**
  ///
  /// ```cpp
  /// auto image = Image::FromFile("/path/to/icon.png");
  /// if (image && image->IsValid()) {
  ///     trayIcon->SetIcon(image);
  /// }
  /// ```
  ///
  /// - `filePath`: Path to the image file
  ///
  /// Returns: A shared pointer to the created Image, or nullptr if loading failed
  ///
  /// **Note:** Supported formats depend on the platform:
  /// - macOS: PNG, JPEG, GIF, TIFF, BMP, ICO, PDF
  /// - Windows: PNG, JPEG, BMP, GIF, TIFF, ICO
  /// - Linux: PNG, JPEG, BMP, GIF, SVG, XPM (depends on system libraries)
  /// - OpenHarmony: public Image NDK codecs; the first frame of an encoded image. Format comes from native decoded source information, not the extension.
  static Image? fromFile(String filePath) {
    final filePathNative = filePath.toNativeUtf8().cast<ffi.Char>();
    final handle = c.native_image_from_file(filePathNative);
    pkg_ffi.calloc.free(filePathNative);
    if (handle == 0) return null;
    return Image.fromHandle(handle);
  }

  /// Create an image from base64-encoded data.
  ///
  /// Decodes and loads an image from a base64-encoded string. The string can optionally include a data URI prefix (e.g., "data:image/png;base64,").
  ///
  /// **Example**
  ///
  /// ```cpp
  /// // With data URI prefix
  /// auto image1 = Image::FromBase64("data:image/png;base64,iVBORw0KGgo...");
  ///
  /// // Without data URI prefix
  /// auto image2 = Image::FromBase64("iVBORw0KGgo...");
  /// ```
  ///
  /// - `base64Data`: Base64-encoded image data, with or without data URI prefix
  ///
  /// Returns: A shared pointer to the created Image, or nullptr if decoding failed
  ///
  /// **Note:** The image format is automatically detected from the decoded data.
  static Image? fromBase64(String base64Data) {
    final base64DataNative = base64Data.toNativeUtf8().cast<ffi.Char>();
    final handle = c.native_image_from_base64(base64DataNative);
    pkg_ffi.calloc.free(base64DataNative);
    if (handle == 0) return null;
    return Image.fromHandle(handle);
  }

  /// Create an image directly from encoded binary image bytes.
  ///
  /// Decodes PNG, JPEG, WebP, TIFF, GIF, BMP, or other platform-supported image formats directly from raw bytes without Base64 encoding overhead.
  ///
  /// - `data`: Raw encoded image bytes
  ///
  /// Returns: A shared pointer to the created Image, or nullptr if decoding failed
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported - ImageIO / AppKit (PNG, JPEG, WebP, TIFF, GIF, BMP, HEIC, ICO)
  /// - Windows: ✅ Fully supported - GDI+ bitmap decoder (PNG, JPEG, BMP, GIF, TIFF, ICO)
  /// - Linux: ✅ Fully supported - GdkPixbuf stream decoder
  /// - Android: ✅ Fully supported - BitmapFactory.decodeByteArray
  /// - iOS: ✅ Fully supported - ImageIO / UIKit
  /// - OpenHarmony: ✅ Fully supported - Image NDK OH_ImageSourceNative_CreateFromData
  static Image? fromBytes(Uint8List data) {
    final dataBuffer = NativeFfi.allocBytesBuffer(data);
    final dataView = pkg_ffi.calloc<c.native_bytes_view_t>();
    dataView.ref.data = dataBuffer;
    dataView.ref.length = data.length;
    final handle = c.native_image_from_bytes(dataView.ref);
    if (dataBuffer != ffi.nullptr) pkg_ffi.calloc.free(dataBuffer);
    pkg_ffi.calloc.free(dataView);
    if (handle == 0) return null;
    return Image.fromHandle(handle);
  }

  /// Get the size of the image in pixels.
  ///
  /// Returns: The image size with width and height as double values, or Size(0,0) if the image is invalid
  Size get size {
    final raw = c.native_image_get_size(nativeHandle);
    return Size.fromNative(raw);
  }

  /// Get the image format string for debugging purposes.
  ///
  /// Returns: The image format (e.g., "PNG", "JPEG", "GIF"), or empty string if unknown
  String? get format {
    final resultPointer = c.native_image_get_format(nativeHandle);
    return NativeFfi.consumeCString(resultPointer);
  }

  /// Convert the image to base64-encoded PNG data.
  ///
  /// Encodes the image as PNG and returns it as a base64 string with the data URI prefix.
  ///
  /// **Example**
  ///
  /// ```cpp
  /// auto image = Image::FromFile("/path/to/icon.png");
  /// std::string base64 = image->ToBase64();
  /// // Result: "data:image/png;base64,iVBORw0KGgo..."
  /// ```
  ///
  /// Returns: Base64-encoded PNG data with data URI prefix, or empty string on error
  String? toBase64() {
    final resultPointer = c.native_image_to_base64(nativeHandle);
    return NativeFfi.consumeCString(resultPointer);
  }

  /// Encode the image directly to raw PNG bytes.
  ///
  /// Returns PNG-encoded bytes without Base64 encoding overhead.
  ///
  /// Returns: Raw PNG bytes, or an empty vector if encoding failed
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported - ImageIO PNG destination
  /// - Windows: ✅ Fully supported - GDI+ PNG encoder
  /// - Linux: ✅ Fully supported - GdkPixbuf PNG buffer encoder
  /// - Android: ✅ Fully supported - Bitmap.compress(CompressFormat.PNG)
  /// - iOS: ✅ Fully supported - UIImagePNGRepresentation
  /// - OpenHarmony: ✅ Fully supported - OH_ImagePackerNative PNG encoder
  Uint8List toPngData() {
    final raw = c.native_image_to_png_data(nativeHandle);
    return NativeFfi.consumeBytes(raw);
  }

  /// Generate an aspect-preserving, EXIF-orientation-corrected thumbnail.
  ///
  /// Downsamples the image so its longest edge is at most `max_pixel_size` pixels without upscaling smaller images. Uses native thumbnail pipelines (such as Apple ImageIO `CGImageSourceCreateThumbnailAtIndex`) when source bytes or file backing are available to avoid decoding full-resolution bitmaps.
  ///
  /// - `maxPixelSize`: Maximum width or height in pixels (must be &gt; 0)
  ///
  /// Returns: A shared pointer to the thumbnail Image, or nullptr if `max_pixel_size` is non-positive or thumbnail generation failed
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported - ImageIO `CGImageSourceCreateThumbnailAtIndex` with transform, falling back to CoreGraphics scaled rendering
  /// - Windows: ✅ Fully supported - EXIF-oriented GDI+ high-quality bicubic scaling
  /// - Linux: ✅ Fully supported - `gdk_pixbuf_apply_embedded_orientation` + scaling
  /// - Android: ✅ Fully supported - EXIF-oriented Bitmap matrix scaling
  /// - iOS: ✅ Fully supported - ImageIO `CGImageSourceCreateThumbnailAtIndex` with transform, falling back to CoreGraphics scaled rendering
  /// - OpenHarmony: ✅ Fully supported - PixelMap RGBA downsampling
  Image? makeThumbnail(int maxPixelSize) {
    final handle = c.native_image_make_thumbnail(nativeHandle, maxPixelSize);
    if (handle == 0) return null;
    return Image.fromHandle(handle);
  }

  /// Decode the image into orientation-normalized RGBA8888 pixel bytes.
  ///
  /// Applies EXIF orientation metadata so pixels are upright in top-left row-major RGBA8888 order (`width * height * 4` bytes). When `max_dimension` is greater than 0 and the longest edge exceeds `max_dimension`, the output is proportionally downsampled to fit without upscaling smaller images.
  ///
  /// - `maxDimension`: Maximum output width or height in pixels; 0 preserves the original pixel dimensions
  ///
  /// Returns: Decoded RGBA8888 pixel buffer (empty with 0x0 size on failure or negative `max_dimension`)
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported - ImageIO + CoreGraphics sRGB RGBA8888 decode
  /// - Windows: ✅ Fully supported - GDI+ EXIF orientation + RGBA8888 conversion
  /// - Linux: ✅ Fully supported - GdkPixbuf embedded orientation + RGBA8888 extraction
  /// - Android: ✅ Fully supported - EXIF-oriented Bitmap ARGB-to-RGBA8888 extraction
  /// - iOS: ✅ Fully supported - ImageIO + CoreGraphics sRGB RGBA8888 decode
  /// - OpenHarmony: ✅ Fully supported - PixelMap RGBA8888 readout + optional downsampling
  ImageRGBABuffer decodeOrientedRgba(int maxDimension) {
    final raw = c.native_image_decode_oriented_rgba(nativeHandle, maxDimension);
    final result = ImageRGBABuffer.fromNative(raw);
    final rawPointer = pkg_ffi.calloc<c.native_image_rgba_buffer_t>();
    rawPointer.ref = raw;
    c.native_image_rgba_buffer_free(rawPointer);
    pkg_ffi.calloc.free(rawPointer);
    return result;
  }

  /// Save the image to a file.
  ///
  /// Saves the image to the specified file path. The format is determined by the file extension.
  ///
  /// **Example**
  ///
  /// ```cpp
  /// auto image = Image::FromBase64("data:image/png;base64,iVBORw0KGgo...");
  /// image->SaveToFile("/path/to/output.png");
  /// ```
  ///
  /// - `filePath`: Path where the image should be saved
  ///
  /// Returns: true if saved successfully, false otherwise
  ///
  /// **Note:** Supported output formats depend on the platform but typically include PNG, JPEG, BMP, and TIFF. OpenHarmony output uses the SDK encoder for the selected extension; PNG, JPEG and WebP are verified on its emulators. Unsupported codecs or inaccessible paths return false.
  bool saveToFile(String filePath) {
    final filePathNative = filePath.toNativeUtf8().cast<ffi.Char>();
    final result = c.native_image_save_to_file(nativeHandle, filePathNative);
    pkg_ffi.calloc.free(filePathNative);
    return result;
  }

  /// Platform-specific native object behind this handle.
  ffi.Pointer<ffi.Void> get nativeObject =>
      c.native_image_get_native_object(nativeHandle);
}
