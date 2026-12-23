// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

// ignore_for_file: unused_import, unnecessary_import

import 'dart:ffi' as ffi;

import 'package:cnativeapi/cnativeapi.dart' as c;
import 'package:ffi/ffi.dart' as pkg_ffi;

import 'foundation/geometry.dart';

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
class Image implements ffi.Finalizable {
  /// Adopts a handle returned by the C API and releases it when this
  /// object becomes unreachable.
  Image.fromHandle(this.nativeHandle) : _owned = true {
    if (ffi.sizeOf<ffi.IntPtr>() >= 8) {
      _finalizer.attach(
        this,
        ffi.Pointer<ffi.Void>.fromAddress(nativeHandle),
        detach: this,
      );
    } else {
      final box = c.native_handle_box(nativeHandle);
      if (box != ffi.nullptr) {
        _finalizerBox = box;
        _boxedFinalizer.attach(this, box, detach: this);
      }
    }
  }

  /// Wraps a handle owned elsewhere; releasing it stays the owner's job.
  Image.borrowed(this.nativeHandle) : _owned = false;

  /// The underlying handle-table entry.
  final int nativeHandle;
  final bool _owned;
  bool _disposed = false;
  ffi.Pointer<ffi.Void>? _finalizerBox;

  static final _finalizer = ffi.NativeFinalizer(
    ffi.Native.addressOf<
      ffi.NativeFunction<ffi.Void Function(ffi.Pointer<ffi.Void>)>
    >(c.native_handle_finalize),
  );

  static final _boxedFinalizer = ffi.NativeFinalizer(
    ffi.Native.addressOf<
      ffi.NativeFunction<ffi.Void Function(ffi.Pointer<ffi.Void>)>
    >(c.native_handle_finalize_box),
  );

  /// Releases the Dart wrapper handle now instead of waiting for garbage
  /// collection.
  ///
  /// When wrapping an existing native object owned by the host (such as a
  /// Flutter window), this releases only the wrapper and its listeners and
  /// does not close or destroy the underlying native object.
  void dispose() {
    if (!_owned || _disposed) return;
    _disposed = true;
    if (ffi.sizeOf<ffi.IntPtr>() >= 8) {
      _finalizer.detach(this);
    } else {
      _boxedFinalizer.detach(this);
      final box = _finalizerBox;
      _finalizerBox = null;
      if (box != null && box != ffi.nullptr) {
        c.native_handle_box_free(box);
      }
    }
    c.native_image_free(nativeHandle);
  }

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
    if (resultPointer == ffi.nullptr) return null;
    final result = resultPointer.cast<pkg_ffi.Utf8>().toDartString();
    c.free_c_str(resultPointer);
    return result;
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
    if (resultPointer == ffi.nullptr) return null;
    final result = resultPointer.cast<pkg_ffi.Utf8>().toDartString();
    c.free_c_str(resultPointer);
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
