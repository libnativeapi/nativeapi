// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

// ignore_for_file: unused_import, unnecessary_import

import 'dart:ffi' as ffi;

import 'package:cnativeapi/cnativeapi.dart' as c;
import 'package:ffi/ffi.dart' as pkg_ffi;

import 'callbacks.dart';

typedef ShortcutId = int;

/// Defines the scope of a keyboard shortcut.
///
/// This enum specifies whether a shortcut is active globally (system-wide) or only when the application has focus (application-local).
enum ShortcutScope {
  /// Global shortcut that works system-wide.
  ///
  /// The shortcut will be triggered regardless of which application has focus. This requires appropriate system permissions on some platforms.
  global(0),

  /// Application-local shortcut.
  ///
  /// The shortcut will only be triggered when the application has focus. This is less intrusive and doesn't require special permissions.
  application(1);

  /// Creates a [ShortcutScope] with its native integer [value].
  const ShortcutScope(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [ShortcutScope] matching [value], falling back to [ShortcutScope.global].
  static ShortcutScope fromValue(int value) => switch (value) {
    0 => ShortcutScope.global,
    1 => ShortcutScope.application,
    _ => ShortcutScope.global,
  };

  /// The corresponding raw C enum value.
  c.native_shortcut_scope_t get raw =>
      c.native_shortcut_scope_t.fromValue(value);
}

/// Configuration options for creating a keyboard shortcut.
///
/// This structure contains all the parameters needed to register a new keyboard shortcut, including the key combination, callback function, and optional metadata.
class ShortcutOptions {
  /// Creates a [ShortcutOptions] value.
  const ShortcutOptions({
    required this.accelerator,
    this.callback,
    required this.description,
    required this.scope,
    required this.enabled,
  });

  /// The keyboard shortcut string (e.g., "Ctrl+Shift+A").
  ///
  /// Follows Electron-style accelerator format:
  /// - Modifiers: Ctrl, Alt, Shift, Cmd (macOS), Super (Linux), Meta
  /// - Keys: A-Z, 0-9, F1-F12, Space, Tab, Enter, Escape, etc.
  /// - Examples: "Ctrl+C", "Cmd+Shift+4", "Alt+F4"
  /// - macOS also accepts CapsLock and Fn modifiers. Registration fails on platforms that cannot represent those modifiers.
  /// - Linux also accepts CapsLock. NativeKey&lt;number&gt; selects a platform keycode (Carbon virtual keycode on macOS, Windows virtual key, X11 KeySym on Linux). These explicit native keys use native repeat behavior, including automatic repetition on Windows; portable named accelerators keep their default policy. Native keycodes are not portable across operating systems.
  final String? accelerator;

  /// Function to call when the shortcut is activated.
  ///
  /// This callback will be invoked on the main thread when the user presses the registered key combination.
  final void Function()? callback;

  /// Optional human-readable description of the shortcut's purpose.
  ///
  /// This can be used for displaying shortcut lists or help documentation.
  final String? description;

  /// The scope of the shortcut (global or application-local).
  ///
  /// Defaults to Global for system-wide shortcuts.
  final ShortcutScope scope;

  /// Whether the shortcut is initially enabled.
  ///
  /// Defaults to true. Disabled shortcuts remain registered but won't trigger their callbacks until enabled.
  final bool enabled;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ShortcutOptions &&
          other.accelerator == accelerator &&
          other.description == description &&
          other.scope == scope &&
          other.enabled == enabled);

  @override
  int get hashCode => Object.hash(accelerator, description, scope, enabled);

  @override
  String toString() =>
      'ShortcutOptions(accelerator: $accelerator, description: $description, scope: $scope, enabled: $enabled)';

  /// Reads a [ShortcutOptions] from its native C form.
  factory ShortcutOptions.fromNative(c.native_shortcut_options_t raw) =>
      ShortcutOptions(
        accelerator: raw.accelerator == ffi.nullptr
            ? null
            : raw.accelerator.cast<pkg_ffi.Utf8>().toDartString(),
        description: raw.description == ffi.nullptr
            ? null
            : raw.description.cast<pkg_ffi.Utf8>().toDartString(),
        scope: ShortcutScope.fromValue(raw.scopeAsInt),
        enabled: raw.enabled,
      );

  /// Allocates the C form; free it with [freeNative].
  ffi.Pointer<c.native_shortcut_options_t> allocNative() {
    final pointer = pkg_ffi.calloc<c.native_shortcut_options_t>();
    pointer.ref.accelerator = accelerator == null
        ? ffi.nullptr
        : accelerator!.toNativeUtf8().cast<ffi.Char>();
    final callback = this.callback;
    final callbackCallable = callback == null
        ? null
        : ffi.NativeCallable<ffi.Void Function(ffi.Pointer<ffi.Void>)>.listener(
            (ffi.Pointer<ffi.Void> _) {
              callback();
            },
          );
    pointer.ref.callback = callbackCallable?.nativeFunction ?? ffi.nullptr;
    pointer.ref.callback_user_data = NativeCallbacks.userData(callbackCallable);
    pointer.ref.callback_release_user_data = NativeCallbacks.release;
    pointer.ref.description = description == null
        ? ffi.nullptr
        : description!.toNativeUtf8().cast<ffi.Char>();
    pointer.ref.scopeAsInt = scope.value;
    pointer.ref.enabled = enabled;
    return pointer;
  }

  /// Frees a native C struct previously allocated by [allocNative].
  static void freeNative(ffi.Pointer<c.native_shortcut_options_t> pointer) {
    if (pointer.ref.accelerator != ffi.nullptr) {
      pkg_ffi.calloc.free(pointer.ref.accelerator);
    }
    if (pointer.ref.description != ffi.nullptr) {
      pkg_ffi.calloc.free(pointer.ref.description);
    }
    pkg_ffi.calloc.free(pointer);
  }
}

/// Base class for all shortcut-related events.
///
/// This class provides common functionality for shortcut events, including access to the shortcut ID and accelerator string that triggered the event.
sealed class ShortcutEvent {
  /// Creates a [ShortcutEvent].
  const ShortcutEvent();

  /// Get the shortcut ID associated with this event.
  ///
  /// Returns: The unique identifier of the shortcut
  ShortcutId get shortcutId;

  /// Get the accelerator string associated with this event.
  ///
  /// Returns the keyboard shortcut string that was pressed, such as "Ctrl+Shift+A" or "Cmd+Space".
  ///
  /// Returns: The accelerator string
  String? get accelerator;

  /// Reads the event out of its C form. Returns null for a variant this
  /// binding does not know about.
  static ShortcutEvent? fromNative(c.native_shortcut_event_t raw) {
    if (raw.typeAsInt ==
        c
            .native_shortcut_event_type_t
            .NATIVE_SHORTCUT_EVENT_TYPE_ACTIVATED
            .value) {
      return ShortcutActivatedEvent(
        shortcutId: raw.shortcut_id,
        accelerator: raw.accelerator == ffi.nullptr
            ? null
            : raw.accelerator.cast<pkg_ffi.Utf8>().toDartString(),
      );
    }
    if (raw.typeAsInt ==
        c
            .native_shortcut_event_type_t
            .NATIVE_SHORTCUT_EVENT_TYPE_REGISTERED
            .value) {
      return ShortcutRegisteredEvent(
        shortcutId: raw.shortcut_id,
        accelerator: raw.accelerator == ffi.nullptr
            ? null
            : raw.accelerator.cast<pkg_ffi.Utf8>().toDartString(),
      );
    }
    if (raw.typeAsInt ==
        c
            .native_shortcut_event_type_t
            .NATIVE_SHORTCUT_EVENT_TYPE_UNREGISTERED
            .value) {
      return ShortcutUnregisteredEvent(
        shortcutId: raw.shortcut_id,
        accelerator: raw.accelerator == ffi.nullptr
            ? null
            : raw.accelerator.cast<pkg_ffi.Utf8>().toDartString(),
      );
    }
    if (raw.typeAsInt ==
        c
            .native_shortcut_event_type_t
            .NATIVE_SHORTCUT_EVENT_TYPE_REGISTRATION_FAILED
            .value) {
      return ShortcutRegistrationFailedEvent(
        shortcutId: raw.shortcut_id,
        accelerator: raw.accelerator == ffi.nullptr
            ? null
            : raw.accelerator.cast<pkg_ffi.Utf8>().toDartString(),
        errorMessage: raw.data.registration_failed.error_message == ffi.nullptr
            ? null
            : raw.data.registration_failed.error_message
                  .cast<pkg_ffi.Utf8>()
                  .toDartString(),
      );
    }
    if (raw.typeAsInt ==
        c
            .native_shortcut_event_type_t
            .NATIVE_SHORTCUT_EVENT_TYPE_RELEASED
            .value) {
      return ShortcutReleasedEvent(
        shortcutId: raw.shortcut_id,
        accelerator: raw.accelerator == ffi.nullptr
            ? null
            : raw.accelerator.cast<pkg_ffi.Utf8>().toDartString(),
      );
    }
    return null;
  }
}

/// Event emitted when a keyboard shortcut is activated.
///
/// This event is emitted when a registered keyboard shortcut is triggered by the user pressing the corresponding key combination. The event is emitted before the shortcut's callback is invoked, allowing listeners to perform additional actions or logging.
///
/// **Example**
///
/// ```cpp
/// auto& manager = ShortcutManager::GetInstance();
///
/// // Listen for shortcut activations
/// manager.AddListener<ShortcutActivatedEvent>([](const ShortcutActivatedEvent& event) {
///     std::cout << "Shortcut activated: " << event.GetAccelerator() << std::endl;
///     std::cout << "Shortcut ID: " << event.GetShortcutId() << std::endl;
/// });
///
/// // Register a shortcut
/// auto shortcut = manager.Register("Ctrl+Shift+Q", []() {
///     std::cout << "Quick action!" << std::endl;
/// });
/// ```
final class ShortcutActivatedEvent extends ShortcutEvent {
  /// Creates a [ShortcutActivatedEvent].
  const ShortcutActivatedEvent({
    required this.shortcutId,
    required this.accelerator,
  });

  @override
  final ShortcutId shortcutId;
  @override
  final String? accelerator;
}

/// Event emitted when a keyboard shortcut is successfully registered.
///
/// This event is emitted by the ShortcutManager when a new shortcut is successfully registered with the system. It allows listeners to track which shortcuts are active and perform any necessary setup.
///
/// **Example**
///
/// ```cpp
/// auto& manager = ShortcutManager::GetInstance();
///
/// // Listen for shortcut registrations
/// manager.AddListener<ShortcutRegisteredEvent>([](const ShortcutRegisteredEvent& event) {
///     std::cout << "Shortcut registered: " << event.GetAccelerator() << std::endl;
///     // Update UI to show available shortcuts
/// });
/// ```
final class ShortcutRegisteredEvent extends ShortcutEvent {
  /// Creates a [ShortcutRegisteredEvent].
  const ShortcutRegisteredEvent({
    required this.shortcutId,
    required this.accelerator,
  });

  @override
  final ShortcutId shortcutId;
  @override
  final String? accelerator;
}

/// Event emitted when a keyboard shortcut is unregistered.
///
/// This event is emitted by the ShortcutManager when a shortcut is unregistered and removed from the system. It allows listeners to track shortcut lifecycle and perform cleanup.
///
/// **Example**
///
/// ```cpp
/// auto& manager = ShortcutManager::GetInstance();
///
/// // Listen for shortcut unregistrations
/// manager.AddListener<ShortcutUnregisteredEvent>([](const ShortcutUnregisteredEvent& event) {
///     std::cout << "Shortcut unregistered: " << event.GetAccelerator() << std::endl;
///     // Update UI to remove shortcut from list
/// });
/// ```
final class ShortcutUnregisteredEvent extends ShortcutEvent {
  /// Creates a [ShortcutUnregisteredEvent].
  const ShortcutUnregisteredEvent({
    required this.shortcutId,
    required this.accelerator,
  });

  @override
  final ShortcutId shortcutId;
  @override
  final String? accelerator;
}

/// Event emitted when a shortcut registration fails.
///
/// This event is emitted when the system fails to register a keyboard shortcut, typically due to conflicts with existing shortcuts or system restrictions. The event includes an error message describing the failure reason.
///
/// **Example**
///
/// ```cpp
/// auto& manager = ShortcutManager::GetInstance();
///
/// // Listen for registration failures
/// manager.AddListener<ShortcutRegistrationFailedEvent>([](const ShortcutRegistrationFailedEvent&
/// event) { std::cerr << "Failed to register shortcut: " << event.GetAccelerator() << std::endl;
///     std::cerr << "Reason: " << event.GetErrorMessage() << std::endl;
/// });
/// ```
final class ShortcutRegistrationFailedEvent extends ShortcutEvent {
  /// Creates a [ShortcutRegistrationFailedEvent].
  const ShortcutRegistrationFailedEvent({
    required this.shortcutId,
    required this.accelerator,
    required this.errorMessage,
  });

  @override
  final ShortcutId shortcutId;
  @override
  final String? accelerator;

  /// Get the error message describing why registration failed.
  ///
  /// Returns: The error message
  final String? errorMessage;
}

/// Emitted when the main key of an activated shortcut is released.
///
/// Releasing modifiers before the main key does not prevent delivery. This event does not invoke the shortcut's activation callback.
///
/// **Note:** Platform availability:
/// - macOS: ✅ Delivered by Carbon without keyboard-monitoring permissions.
/// - Windows: ❌ Not emitted; global hotkeys report activation only.
/// - Linux: ❌ Not emitted; global hotkeys report activation only.
/// - Android: ❌ Global shortcuts are unsupported.
/// - iOS: ❌ Global shortcuts are unsupported.
/// - OHOS: ❌ Public global hotkeys report activation only.
final class ShortcutReleasedEvent extends ShortcutEvent {
  /// Creates a [ShortcutReleasedEvent].
  const ShortcutReleasedEvent({
    required this.shortcutId,
    required this.accelerator,
  });

  @override
  final ShortcutId shortcutId;
  @override
  final String? accelerator;
}

/// Shortcut represents a registered keyboard shortcut.
///
/// This class encapsulates a keyboard shortcut registration, including its key combination, callback function, and metadata. Shortcut instances are created and managed by the ShortcutManager.
///
/// Key features:
/// - Unique identifier for each shortcut
/// - Enable/disable functionality without unregistering
/// - Access to shortcut metadata (accelerator, description, scope)
/// - Callback function management
///
/// **Example**
///
/// ```cpp
/// auto& manager = ShortcutManager::GetInstance();
/// auto shortcut = manager.Register("Ctrl+Shift+Q", []() {
///     std::cout << "Quick action triggered!" << std::endl;
/// });
///
/// // Temporarily disable
/// shortcut->SetEnabled(false);
///
/// // Check properties
/// std::cout << "Accelerator: " << shortcut->GetAccelerator() << std::endl;
/// std::cout << "Scope: " << (shortcut->GetScope() == ShortcutScope::Global ? "Global" :
/// "Application") << std::endl;
///
/// // Re-enable
/// shortcut->SetEnabled(true);
/// ```
///
/// **Note:** Shortcut instances should be created through ShortcutManager::Register() rather than directly constructed.
///
/// **Note:** This class is not thread-safe. All operations should be performed on the main thread or properly synchronized.
class Shortcut implements ffi.Finalizable {
  /// Adopts a handle returned by the C API and releases it when this
  /// object becomes unreachable.
  Shortcut.fromHandle(this.nativeHandle) : _owned = true {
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
  Shortcut.borrowed(this.nativeHandle) : _owned = false;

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

  /// Releases the handle now instead of at collection.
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
    c.native_shortcut_free(nativeHandle);
  }

  /// Constructor for creating a shortcut with detailed options.
  ///
  /// Creates a new shortcut instance with the specified configuration. This constructor is typically called by ShortcutManager::Register().
  ///
  /// - `id`: Unique identifier for this shortcut
  /// - `options`: Configuration options for the shortcut
  ///
  /// Returns `null` if the native side failed.
  static Shortcut? createWithIdAndOptions(
    ShortcutId id,
    ShortcutOptions options,
  ) {
    final optionsPointer = options.allocNative();
    final handle = c.native_shortcut_create_with_id_and_options(
      id,
      optionsPointer.ref,
    );
    ShortcutOptions.freeNative(optionsPointer);
    if (handle == 0) return null;
    return Shortcut.fromHandle(handle);
  }

  /// Constructor for creating a shortcut with basic parameters.
  ///
  /// Creates a new global shortcut with the specified accelerator and callback. This is a convenience constructor for simple use cases.
  ///
  /// - `id`: Unique identifier for this shortcut
  /// - `accelerator`: The keyboard shortcut string
  /// - `callback`: Function to call when activated
  ///
  /// Returns `null` if the native side failed.
  static Shortcut? createWithIdAndAcceleratorAndCallback(
    ShortcutId id,
    String accelerator,
    void Function() callback,
  ) {
    final acceleratorNative = accelerator.toNativeUtf8().cast<ffi.Char>();
    final callbackCallable =
        ffi.NativeCallable<ffi.Void Function(ffi.Pointer<ffi.Void>)>.listener((
          ffi.Pointer<ffi.Void> _,
        ) {
          callback();
        });
    final handle = c
        .native_shortcut_create_with_id_and_accelerator_and_callback(
          id,
          acceleratorNative,
          callbackCallable.nativeFunction.cast(),
          NativeCallbacks.userData(callbackCallable),
          NativeCallbacks.release,
        );
    pkg_ffi.calloc.free(acceleratorNative);
    if (handle == 0) return null;
    return Shortcut.fromHandle(handle);
  }

  /// Get the unique identifier of this shortcut.
  ///
  /// Returns: The shortcut's unique ID
  ShortcutId get id {
    return c.native_shortcut_get_id(nativeHandle);
  }

  /// Get the keyboard accelerator string.
  ///
  /// Returns the key combination string used to trigger this shortcut, such as "Ctrl+Shift+A" or "Cmd+Space".
  ///
  /// Returns: The accelerator string
  String? get accelerator {
    final resultPointer = c.native_shortcut_get_accelerator(nativeHandle);
    if (resultPointer == ffi.nullptr) return null;
    final result = resultPointer.cast<pkg_ffi.Utf8>().toDartString();
    c.free_c_str(resultPointer);
    return result;
  }

  /// Gets the stable application-defined registration key.
  ///
  /// Returns: The key passed to RequestRegistration, or an empty string for a synchronously registered shortcut. This is separate from the runtime ID.
  String? get registrationKey {
    final resultPointer = c.native_shortcut_get_registration_key(nativeHandle);
    if (resultPointer == ffi.nullptr) return null;
    final result = resultPointer.cast<pkg_ffi.Utf8>().toDartString();
    c.free_c_str(resultPointer);
    return result;
  }

  /// Gets the desktop's current human-readable shortcut binding.
  ///
  /// Returns: The desktop-reported trigger description, or the requested accelerator on platforms that bind that exact accelerator, or an empty string when a desktop portal provides no binding label. With a Wayland portal the user may choose a different combination; GetAccelerator remains the original preference. This getter is safe during desktop binding updates.
  String? get triggerDescription {
    final resultPointer = c.native_shortcut_get_trigger_description(
      nativeHandle,
    );
    if (resultPointer == ffi.nullptr) return null;
    final result = resultPointer.cast<pkg_ffi.Utf8>().toDartString();
    c.free_c_str(resultPointer);
    return result;
  }

  /// Get the human-readable description of this shortcut.
  ///
  /// Returns the description provided when the shortcut was created, or an empty string if no description was set.
  ///
  /// Returns: The shortcut description
  String? get description {
    final resultPointer = c.native_shortcut_get_description(nativeHandle);
    if (resultPointer == ffi.nullptr) return null;
    final result = resultPointer.cast<pkg_ffi.Utf8>().toDartString();
    c.free_c_str(resultPointer);
    return result;
  }

  /// Set a new description for this shortcut.
  ///
  /// Updates the human-readable description. This doesn't affect the shortcut's functionality, only its metadata.
  ///
  /// - `value`: The new description text
  set description(String value) {
    final valueNative = value.toNativeUtf8().cast<ffi.Char>();
    c.native_shortcut_set_description(nativeHandle, valueNative);
    pkg_ffi.calloc.free(valueNative);
  }

  /// Get the scope of this shortcut.
  ///
  /// Returns whether this is a global (system-wide) or application-local shortcut.
  ///
  /// Returns: The shortcut scope
  ShortcutScope get scope {
    final raw = c.native_shortcut_get_scope(nativeHandle);
    return ShortcutScope.fromValue(raw.value);
  }

  /// Enable or disable this shortcut.
  ///
  /// When disabled, the shortcut remains registered but won't trigger its callback. This is useful for temporarily disabling shortcuts without unregistering them.
  ///
  /// **Example**
  ///
  /// ```cpp
  /// // Disable during modal dialog
  /// shortcut->SetEnabled(false);
  /// ShowModalDialog();
  /// shortcut->SetEnabled(true);
  /// ```
  ///
  /// - `value`: true to enable, false to disable
  set isEnabled(bool value) {
    c.native_shortcut_set_enabled(nativeHandle, value);
  }

  /// Check if this shortcut is currently enabled.
  ///
  /// Returns: true if enabled, false if disabled
  bool get isEnabled {
    return c.native_shortcut_is_enabled(nativeHandle);
  }

  /// Invoke the shortcut's callback function.
  ///
  /// Manually triggers the shortcut's callback. This is primarily used internally by the ShortcutManager when the key combination is pressed, but can also be called programmatically for testing or automation.
  ///
  /// **Example**
  ///
  /// ```cpp
  /// // Programmatically trigger shortcut
  /// if (shortcut->IsEnabled()) {
  ///     shortcut->Invoke();
  /// }
  /// ```
  ///
  /// **Note:** This method respects the enabled state - it won't invoke the callback if the shortcut is disabled.
  ///
  /// **Note:** Safe to call from any thread, and the callback may replace or clear itself while it runs.
  void invoke() {
    c.native_shortcut_invoke(nativeHandle);
  }

  /// Set a new callback function for this shortcut.
  ///
  /// Replaces the current callback with a new one. This allows changing the shortcut's behavior without unregistering and re-registering it.
  ///
  /// **Example**
  ///
  /// ```cpp
  /// // Change behavior dynamically
  /// shortcut->SetCallback([]() {
  ///     std::cout << "New behavior!" << std::endl;
  /// });
  /// ```
  ///
  /// - `callback`: The new callback function
  void setCallback(void Function() callback) {
    final callbackCallable =
        ffi.NativeCallable<ffi.Void Function(ffi.Pointer<ffi.Void>)>.listener((
          ffi.Pointer<ffi.Void> _,
        ) {
          callback();
        });
    c.native_shortcut_set_callback(
      nativeHandle,
      callbackCallable.nativeFunction.cast(),
      NativeCallbacks.userData(callbackCallable),
      NativeCallbacks.release,
    );
  }
}
