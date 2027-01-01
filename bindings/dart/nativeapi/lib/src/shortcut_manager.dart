// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

// ignore_for_file: unused_import, unnecessary_import

import 'dart:async' hide Timer;
import 'dart:ffi' as ffi;

import 'package:cnativeapi/cnativeapi.dart' as c;
import 'package:ffi/ffi.dart' as pkg_ffi;

import 'shortcut.dart';

import 'shared_types.dart';
import 'callbacks.dart';
import 'support.dart';

/// ShortcutManager is a singleton class that manages global keyboard shortcuts.
///
/// The ShortcutManager provides centralized access to system-wide keyboard shortcut registration and handling. It follows the singleton pattern to ensure there's only one instance managing all shortcuts throughout the application lifetime.
///
/// Key features:
/// - Singleton pattern ensures centralized shortcut management
/// - Event-driven architecture for shortcut activation notifications
/// - Cross-platform shortcut registration and monitoring
/// - Thread-safe access to the singleton instance
/// - Automatic cleanup of resources on destruction
/// - Support for both global and application-local shortcuts
///
/// **Note:** Platform availability:
/// - macOS: ✅ Carbon ordinary global hotkeys, with activation/release events. Media keys use a Quartz event tap for global scope and AppKit monitoring for application scope. Global taps require OS authorization and may be restricted by sandbox policy; permission loss unregisters affected global shortcuts. Application media monitoring requires AppKit dispatch but no global tap; app deactivation releases held application media keys.
/// - Windows: ✅ Win32 global hotkeys; activation events only.
/// - Linux: ⚠️ X11 registration, or asynchronous Wayland GlobalShortcuts Portal registration through RequestRegistration. Portal support requires a desktop provider and valid application identity; the user controls the final binding.
/// - Android: ❌ Native shortcut registration is not implemented.
/// - iOS: ❌ Native shortcut registration is not implemented.
/// - OpenHarmony: ⚠️ API 14+ public NDK global hotkeys, with Ctrl/Alt/Shift modifiers and an active main dispatcher. Meta/Fn/lock modifiers, release events are not implemented. Application scope uses a mounted companion NativeShortcutHost forwarding normal component key events, without reserving global hotkeys. It requires an initialized UI host and at least one attached key host; only the focused host receives unconsumed input. Global SDK conflicts fail registration. IsAvailable checks global availability by briefly probing native reservations; a competing application may still race a later Register call.
///
/// **Note:** This class is thread-safe for singleton access and shortcut operations.
///
/// **Note:** Shortcut instances should be created and managed through this manager.
class ShortcutManager {
  const ShortcutManager._();

  /// The shared instance backed by the native singleton.
  static const ShortcutManager instance = ShortcutManager._();

  /// Check if global shortcuts are supported on the current platform.
  ///
  /// Some platforms or configurations may not support global keyboard shortcuts due to security restrictions or desktop environment limitations. This method allows checking for availability before attempting to register shortcuts.
  ///
  /// Returns: true if global shortcuts are supported, false otherwise
  bool isSupported() {
    return c.native_shortcut_manager_is_supported();
  }

  /// Register a new global keyboard shortcut.
  ///
  /// Creates and registers a new keyboard shortcut that can be triggered system-wide, regardless of which application has focus. The shortcut will trigger the provided callback when activated.
  ///
  /// **Example**
  ///
  /// ```cpp
  /// auto shortcut = manager.Register("Ctrl+Shift+Q", []() {
  ///     std::cout << "Quick action triggered!" << std::endl;
  /// });
  ///
  /// if (!shortcut) {
  ///     std::cerr << "Failed to register shortcut" << std::endl;
  /// }
  /// ```
  ///
  /// - `accelerator`: The keyboard shortcut string (e.g., "Ctrl+Shift+A", "Cmd+Space")
  /// - `callback`: Function to call when the shortcut is activated
  ///
  /// Returns: Shared pointer to the created Shortcut instance, nullptr if registration failed
  ///
  /// **Thread safety:** This method is thread-safe
  ///
  /// **Note:** Accelerator format follows Electron-style conventions:
  /// - Modifiers: Ctrl, Alt, Shift, Cmd (macOS), Super (Linux), Meta
  /// - Keys: A-Z, 0-9, F1-F12, Space, Tab, Enter, Escape, etc.
  /// - macOS media: MediaPlayPause, MediaNextTrack, MediaPreviousTrack, MediaFastForward, MediaRewind, VolumeUp, VolumeDown, VolumeMute, BrightnessUp, BrightnessDown, Eject. NativeMediaKey&lt;N&gt; denotes an explicit macOS NX auxiliary-control code, distinct from Carbon NativeKey&lt;N&gt;. Apple FAST/REWIND and NEXT/PREVIOUS are canonical aliases. One accelerator string identifies one registration; distinct named and numeric aliases can be used to register global and app scopes.
  /// - Examples: "Ctrl+C", "Cmd+Shift+4", "Alt+F4", "Ctrl+Alt+Delete"
  Shortcut? registerWithAcceleratorAndCallback(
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
        .native_shortcut_manager_register_with_accelerator_and_callback(
          acceleratorNative,
          callbackCallable.nativeFunction.cast(),
          NativeCallbacks.userData(callbackCallable),
          NativeCallbacks.release,
        );
    pkg_ffi.calloc.free(acceleratorNative);
    if (handle == 0) return null;
    return Shortcut.fromHandle(handle);
  }

  /// Register a new keyboard shortcut with detailed options.
  ///
  /// Creates and registers a keyboard shortcut with additional configuration options such as scope (global vs application-local) and description.
  ///
  /// **Example**
  ///
  /// ```cpp
  /// ShortcutOptions options;
  /// options.accelerator = "Ctrl+Alt+T";
  /// options.callback = []() { OpenTerminal(); };
  /// options.description = "Open terminal";
  /// options.scope = ShortcutScope::Global;
  ///
  /// auto shortcut = manager.Register(options);
  /// ```
  ///
  /// - `options`: ShortcutOptions struct containing shortcut configuration
  ///
  /// Returns: Shared pointer to the created Shortcut instance, nullptr if registration failed
  ///
  /// **Thread safety:** This method is thread-safe
  Shortcut? registerWithOptions(ShortcutOptions options) {
    final optionsPointer = options.allocNative();
    final handle = c.native_shortcut_manager_register_with_options(
      optionsPointer.ref,
    );
    ShortcutOptions.freeNative(optionsPointer);
    if (handle == 0) return null;
    return Shortcut.fromHandle(handle);
  }

  /// Requests registration without waiting for interactive approval.
  ///
  /// Subscribe before requesting. A nonzero return value identifies this request and its eventual ShortcutRegisteredEvent or ShortcutRegistrationFailedEvent. The shortcut is available through Get only after successful registration. Completion may occur before this method returns; listeners must retain the event's ID rather than assume the caller has already stored the return value.
  ///
  /// - `options`: The requested shortcut configuration.
  /// - `registrationKey`: Stable, nonempty application-defined action key. Reuse it across launches; description remains human-readable display text.
  ///
  /// Returns: A nonzero request/shortcut ID if accepted, or 0 for invalid options, an unsupported immediate global backend, or an accelerator/key already pending or active. Deferred providers report unavailable services through the failure event, without synchronously contacting the desktop in this call. Rejected requests emit no completion event. Accepted requests complete once, including cancellation, and failure events always carry this request's ID.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Immediate Carbon/media registration; same permission and scope requirements as Register. Completion uses shortcut events.
  /// - Windows: ✅ Win32 registration; completion uses shortcut events.
  /// - Linux: ⚠️ X11 registration or asynchronous Wayland Portal approval. Requires a GlobalShortcuts desktop provider. A portal accelerator is a preference; GetTriggerDescription reports the desktop's binding label. Unregister stops the session but does not erase the desktop's saved binding configuration.
  /// - Android: ❌ Global requests return 0; application registration is unsupported.
  /// - iOS: ❌ Global requests return 0; application registration is unsupported.
  /// - OpenHarmony: ⚠️ Same host and scope requirements as Register.
  ShortcutId requestRegistration(
    ShortcutOptions options,
    String registrationKey,
  ) {
    final optionsPointer = options.allocNative();
    final registrationKeyNative = registrationKey
        .toNativeUtf8()
        .cast<ffi.Char>();
    final result = c.native_shortcut_manager_request_registration(
      optionsPointer.ref,
      registrationKeyNative,
    );
    ShortcutOptions.freeNative(optionsPointer);
    pkg_ffi.calloc.free(registrationKeyNative);
    return result;
  }

  /// Cancels a pending registration request.
  ///
  /// - `requestId`: The nonzero ID returned by RequestRegistration.
  ///
  /// Returns: true if the request was pending and is now cancelled, false if it already completed or does not exist. Use Unregister for active shortcuts. Cancellation produces one ShortcutRegistrationFailedEvent with this ID.
  bool cancelRegistration(ShortcutId requestId) {
    return c.native_shortcut_manager_cancel_registration(requestId);
  }

  /// Cancels pending requests belonging to an application-defined key namespace.
  ///
  /// Useful after an interpreter or Flutter isolate restarts while the native manager survives. Active shortcuts present before this call are unaffected. A matching pending request approved during cancellation is unregistered. Completion callbacks and resource cleanup run outside the registry lock.
  ///
  /// - `registrationKeyPrefix`: Nonempty prefix of registration keys to reclaim. An empty prefix does nothing, protecting other modules in the same process.
  ///
  /// Returns: Number of matching pending requests cancelled or concurrently approved shortcuts unregistered. Returns 0 if none match or the prefix is empty.
  ///
  /// **See also:** RequestRegistration for platform availability.
  int cancelPendingRegistrations(String registrationKeyPrefix) {
    final registrationKeyPrefixNative = registrationKeyPrefix
        .toNativeUtf8()
        .cast<ffi.Char>();
    final result = c.native_shortcut_manager_cancel_pending_registrations(
      registrationKeyPrefixNative,
    );
    pkg_ffi.calloc.free(registrationKeyPrefixNative);
    return result;
  }

  /// Checks if a registration request is still pending.
  ///
  /// - `requestId`: The ID returned by RequestRegistration.
  ///
  /// Returns: true until completion or cancellation, false for unknown IDs.
  bool isRegistrationPending(ShortcutId requestId) {
    return c.native_shortcut_manager_is_registration_pending(requestId);
  }

  /// Unregister a keyboard shortcut by its ID.
  ///
  /// Removes a previously registered shortcut from the system and stops monitoring for its activation.
  ///
  /// **Example**
  ///
  /// ```cpp
  /// ShortcutId id = shortcut->GetId();
  /// bool success = manager.Unregister(id);
  /// ```
  ///
  /// - `id`: The unique identifier of the shortcut to unregister
  ///
  /// Returns: true if the shortcut was successfully unregistered, false otherwise
  ///
  /// **Thread safety:** This method is thread-safe
  bool unregisterWithId(ShortcutId id) {
    return c.native_shortcut_manager_unregister_with_id(id);
  }

  /// Unregister a keyboard shortcut by its accelerator string.
  ///
  /// Removes a previously registered shortcut from the system using its accelerator string identifier.
  ///
  /// **Example**
  ///
  /// ```cpp
  /// bool success = manager.Unregister("Ctrl+Shift+Q");
  /// ```
  ///
  /// - `accelerator`: The keyboard shortcut string to unregister
  ///
  /// Returns: true if the shortcut was successfully unregistered, false otherwise
  ///
  /// **Thread safety:** This method is thread-safe
  bool unregisterWithAccelerator(String accelerator) {
    final acceleratorNative = accelerator.toNativeUtf8().cast<ffi.Char>();
    final result = c.native_shortcut_manager_unregister_with_accelerator(
      acceleratorNative,
    );
    pkg_ffi.calloc.free(acceleratorNative);
    return result;
  }

  /// Unregister all keyboard shortcuts.
  ///
  /// Removes all currently registered shortcuts from the system. This is useful for cleanup or when switching shortcut profiles.
  ///
  /// **Example**
  ///
  /// ```cpp
  /// int count = manager.UnregisterAll();
  /// std::cout << "Unregistered " << count << " shortcuts" << std::endl;
  /// ```
  ///
  /// Returns: Number of shortcuts unregistered and pending requests cancelled
  ///
  /// **Thread safety:** This method is thread-safe
  int unregisterAll() {
    return c.native_shortcut_manager_unregister_all();
  }

  /// Get a shortcut by its unique ID.
  ///
  /// Retrieves a previously registered shortcut using its assigned ID.
  ///
  /// **Example**
  ///
  /// ```cpp
  /// auto shortcut = manager.Get(shortcut_id);
  /// if (shortcut) {
  ///     std::cout << "Found shortcut: " << shortcut->GetAccelerator() << std::endl;
  /// }
  /// ```
  ///
  /// - `id`: The unique identifier of the shortcut
  ///
  /// Returns: Shared pointer to the Shortcut if found, nullptr otherwise
  ///
  /// **Thread safety:** This method is thread-safe
  Shortcut? getWithId(ShortcutId id) {
    final handle = c.native_shortcut_manager_get_with_id(id);
    if (handle == 0) return null;
    return Shortcut.fromHandle(handle);
  }

  /// Get a shortcut by its accelerator string.
  ///
  /// Retrieves a previously registered shortcut using its accelerator string.
  ///
  /// **Example**
  ///
  /// ```cpp
  /// auto shortcut = manager.Get("Ctrl+Shift+Q");
  /// if (shortcut) {
  ///     shortcut->SetEnabled(false);
  /// }
  /// ```
  ///
  /// - `accelerator`: The keyboard shortcut string to find
  ///
  /// Returns: Shared pointer to the Shortcut if found, nullptr otherwise
  ///
  /// **Thread safety:** This method is thread-safe
  Shortcut? getWithAccelerator(String accelerator) {
    final acceleratorNative = accelerator.toNativeUtf8().cast<ffi.Char>();
    final handle = c.native_shortcut_manager_get_with_accelerator(
      acceleratorNative,
    );
    pkg_ffi.calloc.free(acceleratorNative);
    if (handle == 0) return null;
    return Shortcut.fromHandle(handle);
  }

  /// Get all managed shortcuts.
  ///
  /// Returns a vector containing all currently registered shortcut instances. The returned vector is a snapshot of the current state and modifications to it won't affect the internal shortcut registry.
  ///
  /// **Example**
  ///
  /// ```cpp
  /// auto all_shortcuts = manager.GetAll();
  /// for (auto& shortcut : all_shortcuts) {
  ///     std::cout << shortcut->GetAccelerator() << std::endl;
  /// }
  /// ```
  ///
  /// Returns: Vector of shared pointers to all Shortcut instances
  ///
  /// **Thread safety:** This method is thread-safe
  List<Shortcut> getAll() {
    final list = c.native_shortcut_manager_get_all();
    final items = <Shortcut>[];
    if (list.shortcuts != ffi.nullptr) {
      for (var i = 0; i < list.count; i++) {
        final handle = list.shortcuts[i];
        if (handle != 0) items.add(Shortcut.fromHandle(handle));
      }
    }
    final listPointer = pkg_ffi.calloc<c.native_shortcut_list_t>();
    listPointer.ref = list;
    // The handles now belong to `items`; free just the array.
    c.native_shortcut_list_release(listPointer);
    pkg_ffi.calloc.free(listPointer);
    return items;
  }

  /// Get shortcuts filtered by scope.
  ///
  /// Returns shortcuts that match the specified scope (global or application-local).
  ///
  /// **Example**
  ///
  /// ```cpp
  /// auto global_shortcuts = manager.GetByScope(ShortcutScope::Global);
  /// auto app_shortcuts = manager.GetByScope(ShortcutScope::Application);
  /// ```
  ///
  /// - `scope`: The shortcut scope to filter by
  ///
  /// Returns: Vector of shared pointers to matching Shortcut instances
  ///
  /// **Thread safety:** This method is thread-safe
  List<Shortcut> getByScope(ShortcutScope scope) {
    final list = c.native_shortcut_manager_get_by_scope(scope.raw);
    final items = <Shortcut>[];
    if (list.shortcuts != ffi.nullptr) {
      for (var i = 0; i < list.count; i++) {
        final handle = list.shortcuts[i];
        if (handle != 0) items.add(Shortcut.fromHandle(handle));
      }
    }
    final listPointer = pkg_ffi.calloc<c.native_shortcut_list_t>();
    listPointer.ref = list;
    // The handles now belong to `items`; free just the array.
    c.native_shortcut_list_release(listPointer);
    pkg_ffi.calloc.free(listPointer);
    return items;
  }

  /// Check if a specific accelerator is available for registration.
  ///
  /// Determines whether a keyboard shortcut string is available for use, i.e., not already registered by this application or conflicting with system shortcuts.
  ///
  /// **Example**
  ///
  /// ```cpp
  /// if (manager.IsAvailable("Ctrl+Shift+N")) {
  ///     auto shortcut = manager.Register("Ctrl+Shift+N", callback);
  /// } else {
  ///     std::cout << "Shortcut already in use" << std::endl;
  /// }
  /// ```
  ///
  /// - `accelerator`: The keyboard shortcut string to check
  ///
  /// Returns: true if the accelerator is available, false if already in use
  ///
  /// **Thread safety:** This method is thread-safe
  bool isAvailable(String accelerator) {
    final acceleratorNative = accelerator.toNativeUtf8().cast<ffi.Char>();
    final result = c.native_shortcut_manager_is_available(acceleratorNative);
    pkg_ffi.calloc.free(acceleratorNative);
    return result;
  }

  /// Validate an accelerator string format.
  ///
  /// Checks if the provided accelerator string follows the `[Modifier+]*Key` format and contains recognized modifier and key names (case-insensitive, with optional ASCII whitespace around `+`). Common aliases are accepted natively, including `Command`, `Option`/`Opt`, `CmdOrCtrl`/`CommandOrControl`, `Win`/`Windows`, `Return`, `Escape`/`Esc`, `DeleteForward`, `UpArrow`/`DownArrow`/`LeftArrow`/`RightArrow`, and `Keypad0`..`Keypad9` / `KeypadDecimal` / `KeypadPlus` / `KeypadMinus` / `KeypadMultiply` / `KeypadDivide` / `KeypadEnter`.
  ///
  /// **Example**
  ///
  /// ```cpp
  /// if (manager.IsValidAccelerator("Command+Option+UpArrow")) {
  ///     // Valid format, safe to register
  /// }
  /// ```
  ///
  /// - `accelerator`: The keyboard shortcut string to validate
  ///
  /// Returns: true if the format is valid, false otherwise
  bool isValidAccelerator(String accelerator) {
    final acceleratorNative = accelerator.toNativeUtf8().cast<ffi.Char>();
    final result = c.native_shortcut_manager_is_valid_accelerator(
      acceleratorNative,
    );
    pkg_ffi.calloc.free(acceleratorNative);
    return result;
  }

  /// Enable or disable shortcut processing.
  ///
  /// Allows temporarily disabling all shortcut processing without unregistering shortcuts. When disabled, shortcuts will remain registered but won't trigger their callbacks. This is useful for modal dialogs or when the application needs to temporarily suppress shortcut handling.
  ///
  /// **Example**
  ///
  /// ```cpp
  /// // Disable shortcuts during modal dialog
  /// manager.SetEnabled(false);
  /// ShowModalDialog();
  /// manager.SetEnabled(true);  // Re-enable after dialog closes
  /// ```
  ///
  /// - `enabled`: true to enable shortcut processing, false to disable
  ///
  /// **Thread safety:** This method is thread-safe
  void setEnabled(bool enabled) {
    c.native_shortcut_manager_set_enabled(enabled);
  }

  /// Check if shortcut processing is enabled.
  ///
  /// Returns: true if shortcut processing is enabled, false otherwise
  ///
  /// **Thread safety:** This method is thread-safe
  bool isEnabled() {
    return c.native_shortcut_manager_is_enabled();
  }

  /// Emit a shortcut activated event (internal use).
  ///
  /// Platform implementations should call this when a registered shortcut fires.
  void emitShortcutActivated(ShortcutId id, String accelerator) {
    final acceleratorNative = accelerator.toNativeUtf8().cast<ffi.Char>();
    c.native_shortcut_manager_emit_shortcut_activated(id, acceleratorNative);
    pkg_ffi.calloc.free(acceleratorNative);
  }

  /// Registers [callback] for every `ShortcutEvent` this `ShortcutManager` emits.
  ///
  /// Delivered on the registering isolate, including events from native UI threads.
  /// The callback may return a Future; borrowed handles stay valid until it completes.
  /// Events queued before removal are skipped if their callback has not started.
  ListenerId addListener(FutureOr<void> Function(ShortcutEvent) callback) {
    final callable =
        ffi.NativeCallable<
          ffi.Void Function(
            ffi.Pointer<ffi.Void>,
            ffi.Uint64,
            ffi.Pointer<ffi.Void>,
          )
        >.listener((
          ffi.Pointer<ffi.Void> event,
          int delivery,
          ffi.Pointer<ffi.Void> _,
        ) {
          unawaited(
            NativeCallbacks.deliverEvent(
              delivery,
              () => event == ffi.nullptr
                  ? null
                  : ShortcutEvent.fromNative(
                      event.cast<c.native_shortcut_event_t>().ref,
                    ),
              callback,
            ),
          );
        });
    return c.native_shortcut_manager_add_listener_async(
      callable.nativeFunction.cast(),
      NativeCallbacks.userData(callable),
      NativeCallbacks.release,
    );
  }

  /// Unregisters a listener. Returns false if unknown.
  bool removeListener(ListenerId listenerId) =>
      c.native_shortcut_manager_remove_listener(listenerId);
}
