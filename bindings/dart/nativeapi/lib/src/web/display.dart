// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

// ignore_for_file: unused_import, unnecessary_import

import 'foundation/geometry.dart';
import 'unsupported.dart';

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
class Display {
  /// Adopts a handle returned by the C API and releases it when this
  /// object becomes unreachable.
  Display.fromHandle(this.nativeHandle);

  /// Wraps a handle owned elsewhere; releasing it stays the owner's job.
  Display.borrowed(this.nativeHandle);

  /// The underlying handle-table entry.
  final int nativeHandle;

  /// Releases the Dart wrapper handle now instead of waiting for garbage
  /// collection.
  ///
  /// When wrapping an existing native object owned by the host (such as a
  /// Flutter window), this releases only the wrapper and its listeners and
  /// does not close or destroy the underlying native object.
  void dispose() => unsupported();

  DisplayId get id => unsupported();

  String? get name => unsupported();

  Point get position => unsupported();

  Size get size => unsupported();

  Rectangle get workArea => unsupported();

  double get scaleFactor => unsupported();

  bool get isPrimary => unsupported();

  DisplayOrientation get orientation => unsupported();

  int get refreshRate => unsupported();

  /// Gets framebuffer bit depth, or 0 when the platform cannot report it.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ⚠️ Returns the conventional default of 32
  /// - Windows: ⚠️ Returns the conventional default of 32
  /// - Linux: ⚠️ Returns the conventional default of 32
  /// - Android: ⚠️ Returns the conventional default of 24
  /// - iOS: ⚠️ Returns the conventional default of 32
  /// - OpenHarmony: ❌ The public NDK does not expose bit depth - Returns 0
  int get bitDepth => unsupported();
}
