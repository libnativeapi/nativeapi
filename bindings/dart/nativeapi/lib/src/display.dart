// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

// ignore_for_file: unused_import, unnecessary_import

import 'dart:ffi' as ffi;

import 'package:cnativeapi/cnativeapi.dart' as c;
import 'package:ffi/ffi.dart' as pkg_ffi;

import 'foundation/geometry.dart';

/// Unique identifier for a display instance.
///
/// Allocated from IdAllocator when the Display object is created. Stable for as long as the display stays connected: DisplayManager hands out the same Display instance (and therefore the same id) on every enumeration. A display that is disconnected and reconnected gets a fresh instance with a fresh id.
typedef DisplayId = int;

/// Display orientation enumeration
enum DisplayOrientation {
  portrait(0),
  landscape(90),
  portraitFlipped(180),
  landscapeFlipped(270);

  /// Creates a [DisplayOrientation] with its native integer [value].
  const DisplayOrientation(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [DisplayOrientation] matching [value], falling back to [DisplayOrientation.portrait].
  static DisplayOrientation fromValue(int value) => switch (value) {
    0 => DisplayOrientation.portrait,
    90 => DisplayOrientation.landscape,
    180 => DisplayOrientation.portraitFlipped,
    270 => DisplayOrientation.landscapeFlipped,
    _ => DisplayOrientation.portrait,
  };

  /// The corresponding raw C enum value.
  c.native_display_orientation_t get raw =>
      c.native_display_orientation_t.fromValue(value);
}

/// Base class for all display-related events
///
/// This class provides common functionality for display events, including access to the display that triggered the event.
sealed class DisplayEvent {
  /// Creates a [DisplayEvent].
  const DisplayEvent();

  /// Get the display associated with this event
  ///
  /// Returns: Shared pointer to the display
  Display get display;

  /// Reads the event out of its C form. Returns null for a variant this
  /// binding does not know about.
  static DisplayEvent? fromNative(c.native_display_event_t raw) {
    if (raw.typeAsInt ==
        c.native_display_event_type_t.NATIVE_DISPLAY_EVENT_TYPE_ADDED.value) {
      return DisplayAddedEvent(display: Display.borrowed(raw.display));
    }
    if (raw.typeAsInt ==
        c.native_display_event_type_t.NATIVE_DISPLAY_EVENT_TYPE_REMOVED.value) {
      return DisplayRemovedEvent(display: Display.borrowed(raw.display));
    }
    if (raw.typeAsInt ==
        c.native_display_event_type_t.NATIVE_DISPLAY_EVENT_TYPE_CHANGED.value) {
      return DisplayChangedEvent(display: Display.borrowed(raw.display));
    }
    return null;
  }
}

/// Event class for display addition
///
/// This event is emitted when a new display is connected to the system.
final class DisplayAddedEvent extends DisplayEvent {
  /// Creates a [DisplayAddedEvent].
  const DisplayAddedEvent({required this.display});

  @override
  final Display display;
}

/// Event class for display removal
///
/// This event is emitted when a display is disconnected from the system. The carried Display instance is the last reference to the now-disconnected display; its id is no longer resolvable through DisplayManager.
final class DisplayRemovedEvent extends DisplayEvent {
  /// Creates a [DisplayRemovedEvent].
  const DisplayRemovedEvent({required this.display});

  @override
  final Display display;
}

/// Event class for display configuration changes
///
/// This event is emitted when a display's properties change (resolution, orientation, etc.). Displays are identity objects whose properties are read live, so the carried instance already reflects the new configuration.
final class DisplayChangedEvent extends DisplayEvent {
  /// Creates a [DisplayChangedEvent].
  const DisplayChangedEvent({required this.display});

  @override
  final Display display;
}

/// Representation of a display/monitor.
///
/// Display is an identity object: it stands for one physical display, is managed through std::shared_ptr, and is identified by an integer DisplayId. Instances are created and cached by DisplayManager — asking the manager twice for the same physical display returns the same Display object. Properties are read live from the underlying platform display, so a held instance always reflects the current configuration.
///
/// Display is not copyable. Share the std::shared_ptr instead.
class Display implements ffi.Finalizable {
  /// Adopts a handle returned by the C API and releases it when this
  /// object becomes unreachable.
  Display.fromHandle(this.nativeHandle) : _owned = true {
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
  Display.borrowed(this.nativeHandle) : _owned = false;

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
    c.native_display_free(nativeHandle);
  }

  /// Constructor that wraps an existing native display object.
  ///
  /// - `display`: Pointer to the platform-specific display object (NSScreen* on macOS, HMONITOR on Windows, GdkMonitor* on Linux). The native object stays owned by the platform. On OpenHarmony this is an opaque token encoding the system display ID plus one; it must not be dereferenced or freed.
  ///
  /// Returns `null` if the native side failed.
  ///
  /// **Note:** Prefer obtaining displays from DisplayManager, which deduplicates instances; construct one directly only to wrap a native object you already hold.
  static Display? create(ffi.Pointer<ffi.Void> display) {
    final handle = c.native_display_create(display);
    if (handle == 0) return null;
    return Display.fromHandle(handle);
  }

  DisplayId get id {
    return c.native_display_get_id(nativeHandle);
  }

  String? get name {
    final resultPointer = c.native_display_get_name(nativeHandle);
    if (resultPointer == ffi.nullptr) return null;
    final result = resultPointer.cast<pkg_ffi.Utf8>().toDartString();
    c.free_c_str(resultPointer);
    return result;
  }

  Point get position {
    final raw = c.native_display_get_position(nativeHandle);
    return Point.fromNative(raw);
  }

  Size get size {
    final raw = c.native_display_get_size(nativeHandle);
    return Size.fromNative(raw);
  }

  Rectangle get workArea {
    final raw = c.native_display_get_work_area(nativeHandle);
    return Rectangle.fromNative(raw);
  }

  double get scaleFactor {
    return c.native_display_get_scale_factor(nativeHandle);
  }

  bool get isPrimary {
    return c.native_display_is_primary(nativeHandle);
  }

  DisplayOrientation get orientation {
    final raw = c.native_display_get_orientation(nativeHandle);
    return DisplayOrientation.fromValue(raw.value);
  }

  int get refreshRate {
    return c.native_display_get_refresh_rate(nativeHandle);
  }

  /// Gets framebuffer bit depth, or 0 when the platform cannot report it.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ⚠️ Returns the conventional default of 32
  /// - Windows: ⚠️ Returns the conventional default of 32
  /// - Linux: ⚠️ Returns the conventional default of 32
  /// - Android: ⚠️ Returns the conventional default of 24
  /// - iOS: ⚠️ Returns the conventional default of 32
  /// - OpenHarmony: ❌ The public NDK does not expose bit depth - Returns 0
  int get bitDepth {
    return c.native_display_get_bit_depth(nativeHandle);
  }

  /// Platform-specific native object behind this handle.
  ffi.Pointer<ffi.Void> get nativeObject =>
      c.native_display_get_native_object(nativeHandle);
}
