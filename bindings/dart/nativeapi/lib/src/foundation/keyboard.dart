// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

// ignore_for_file: unused_import, unnecessary_import

import 'dart:ffi' as ffi;

import 'package:cnativeapi/cnativeapi.dart' as c;
import 'package:ffi/ffi.dart' as pkg_ffi;

/// Enumeration of keyboard modifier keys.
///
/// Defines the various modifier keys that can be combined with regular keys to create keyboard shortcuts and accelerators. Modifiers can be combined using bitwise OR operations.
enum ModifierKey {
  /// No modifier keys pressed.
  none(0),

  /// Shift key modifier.
  shift(1),

  /// Control key modifier (Ctrl on Windows/Linux).
  ctrl(2),

  /// Alt key modifier (Option on macOS).
  alt(4),

  /// Meta key modifier (Windows key on Windows, Command key on macOS, Super on Linux).
  meta(8),

  /// Function key modifier (Fn key, typically on laptops).
  fn(16),

  /// Caps Lock state indicator.
  capsLock(32),

  /// Num Lock state indicator.
  numLock(64),

  /// Scroll Lock state indicator.
  scrollLock(128);

  /// Creates a [ModifierKey] with its native integer [value].
  const ModifierKey(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [ModifierKey] matching [value], falling back to [ModifierKey.none].
  static ModifierKey fromValue(int value) => switch (value) {
    0 => ModifierKey.none,
    1 => ModifierKey.shift,
    2 => ModifierKey.ctrl,
    4 => ModifierKey.alt,
    8 => ModifierKey.meta,
    16 => ModifierKey.fn,
    32 => ModifierKey.capsLock,
    64 => ModifierKey.numLock,
    128 => ModifierKey.scrollLock,
    _ => ModifierKey.none,
  };

  /// The corresponding raw C enum value.
  c.native_modifier_key_t get raw => c.native_modifier_key_t.fromValue(value);
}

/// Keyboard accelerator for menu items and shortcuts.
///
/// Represents a keyboard shortcut that can trigger a menu item or action. Supports modifier keys and regular keys in a platform-independent way.
class KeyboardAccelerator {
  /// Creates a [KeyboardAccelerator] value.
  const KeyboardAccelerator({required this.modifiers, required this.key});

  /// Combination of modifier flags.
  final ModifierKey modifiers;

  /// The main key code (e.g., 'A', 'F1', etc.).
  final String? key;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is KeyboardAccelerator &&
          other.modifiers == modifiers &&
          other.key == key);

  @override
  int get hashCode => Object.hash(modifiers, key);

  @override
  String toString() => 'KeyboardAccelerator(modifiers: $modifiers, key: $key)';

  /// Reads a [KeyboardAccelerator] from its native C form.
  factory KeyboardAccelerator.fromNative(c.native_keyboard_accelerator_t raw) =>
      KeyboardAccelerator(
        modifiers: ModifierKey.fromValue(raw.modifiersAsInt),
        key: raw.key == ffi.nullptr
            ? null
            : raw.key.cast<pkg_ffi.Utf8>().toDartString(),
      );

  /// Allocates the C form; free it with [freeNative].
  ffi.Pointer<c.native_keyboard_accelerator_t> allocNative() {
    final pointer = pkg_ffi.calloc<c.native_keyboard_accelerator_t>();
    pointer.ref.modifiersAsInt = modifiers.value;
    pointer.ref.key = key == null
        ? ffi.nullptr
        : key!.toNativeUtf8().cast<ffi.Char>();
    return pointer;
  }

  /// Frees a native C struct previously allocated by [allocNative].
  static void freeNative(ffi.Pointer<c.native_keyboard_accelerator_t> pointer) {
    if (pointer.ref.key != ffi.nullptr) {
      pkg_ffi.calloc.free(pointer.ref.key);
    }
    pkg_ffi.calloc.free(pointer);
  }
}

/// Base class for all keyboard-related events
///
/// This class provides common functionality for keyboard events, including access to the keycode that triggered the event.
sealed class KeyboardEvent {
  /// Creates a [KeyboardEvent].
  const KeyboardEvent();

  /// Get the keycode associated with this event
  ///
  /// Returns: The keycode value
  int get keycode;

  /// Reads the event out of its C form. Returns null for a variant this
  /// binding does not know about.
  static KeyboardEvent? fromNative(c.native_keyboard_event_t raw) {
    if (raw.typeAsInt ==
        c
            .native_keyboard_event_type_t
            .NATIVE_KEYBOARD_EVENT_TYPE_KEY_PRESSED
            .value) {
      return KeyPressedEvent(keycode: raw.keycode);
    }
    if (raw.typeAsInt ==
        c
            .native_keyboard_event_type_t
            .NATIVE_KEYBOARD_EVENT_TYPE_KEY_RELEASED
            .value) {
      return KeyReleasedEvent(keycode: raw.keycode);
    }
    if (raw.typeAsInt ==
        c
            .native_keyboard_event_type_t
            .NATIVE_KEYBOARD_EVENT_TYPE_MODIFIER_KEYS_CHANGED
            .value) {
      return ModifierKeysChangedEvent(
        keycode: raw.keycode,
        modifierKeys: raw.data.modifier_keys_changed.modifier_keys,
      );
    }
    return null;
  }
}

/// Event class for key press
///
/// This event is emitted when a key is pressed down.
final class KeyPressedEvent extends KeyboardEvent {
  /// Creates a [KeyPressedEvent].
  const KeyPressedEvent({required this.keycode});

  @override
  final int keycode;
}

/// Event class for key release
///
/// This event is emitted when a key is released.
final class KeyReleasedEvent extends KeyboardEvent {
  /// Creates a [KeyReleasedEvent].
  const KeyReleasedEvent({required this.keycode});

  @override
  final int keycode;
}

/// Event class for modifier keys change
///
/// This event is emitted when modifier keys (Ctrl, Alt, Shift, etc.) change state.
final class ModifierKeysChangedEvent extends KeyboardEvent {
  /// Creates a [ModifierKeysChangedEvent].
  const ModifierKeysChangedEvent({
    required this.keycode,
    required this.modifierKeys,
  });

  @override
  final int keycode;

  /// Get the modifier keys state
  ///
  /// Returns: The modifier keys bitmask
  final int modifierKeys;
}
