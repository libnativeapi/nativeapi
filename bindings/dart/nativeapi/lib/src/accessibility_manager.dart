// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

// ignore_for_file: unused_import, unnecessary_import

import 'dart:async';
import 'dart:ffi' as ffi;

import 'package:cnativeapi/cnativeapi.dart' as c;
import 'package:ffi/ffi.dart' as pkg_ffi;

import 'support.dart';

import 'callbacks.dart';

/// Availability and enabled state of a boolean accessibility preference.
///
/// Distinguishes a preference that is explicitly disabled from one that cannot be queried on the current platform or environment.
enum AccessibilityPreferenceState {
  /// The preference cannot be queried on this platform or environment.
  unavailable(0),

  /// The preference was queried and is currently disabled.
  disabled(1),

  /// The preference was queried and is currently enabled.
  enabled(2);

  /// Creates a [AccessibilityPreferenceState] with its native integer [value].
  const AccessibilityPreferenceState(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [AccessibilityPreferenceState] matching [value], falling back to [AccessibilityPreferenceState.unavailable].
  static AccessibilityPreferenceState fromValue(int value) => switch (value) {
    0 => AccessibilityPreferenceState.unavailable,
    1 => AccessibilityPreferenceState.disabled,
    2 => AccessibilityPreferenceState.enabled,
    _ => AccessibilityPreferenceState.unavailable,
  };

  /// The corresponding raw C enum value.
  c.native_accessibility_preference_state_t get raw =>
      c.native_accessibility_preference_state_t.fromValue(value);
}

/// Priority level for an accessibility announcement.
///
/// Controls how assistive technologies schedule spoken or braille output relative to ongoing speech.
enum AccessibilityAnnouncementPriority {
  /// Normal (polite) priority; queued after current speech where supported.
  /// - macOS: NSAccessibilityPriorityMedium
  /// - Windows: NotificationProcessing_All
  /// - Linux: GTK_ACCESSIBLE_ANNOUNCEMENT_PRIORITY_MEDIUM (GTK 4.14+)
  normal(0),

  /// High (assertive) priority; interrupts current speech where supported.
  /// - macOS: NSAccessibilityPriorityHigh
  /// - Windows: NotificationProcessing_ImportantMostRecent
  /// - Linux: GTK_ACCESSIBLE_ANNOUNCEMENT_PRIORITY_HIGH (GTK 4.14+)
  high(1);

  /// Creates a [AccessibilityAnnouncementPriority] with its native integer [value].
  const AccessibilityAnnouncementPriority(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [AccessibilityAnnouncementPriority] matching [value], falling back to [AccessibilityAnnouncementPriority.normal].
  static AccessibilityAnnouncementPriority fromValue(int value) =>
      switch (value) {
        0 => AccessibilityAnnouncementPriority.normal,
        1 => AccessibilityAnnouncementPriority.high,
        _ => AccessibilityAnnouncementPriority.normal,
      };

  /// The corresponding raw C enum value.
  c.native_accessibility_announcement_priority_t get raw =>
      c.native_accessibility_announcement_priority_t.fromValue(value);
}

/// Snapshot of system display accessibility preferences.
///
/// Boolean preferences use AccessibilityPreferenceState so callers can distinguish Disabled from Unavailable. Text scale is reported via has_text_scale together with text_scale (1.0 = 100% baseline scale).
class AccessibilityDisplayPreferences {
  /// Creates a [AccessibilityDisplayPreferences] value.
  const AccessibilityDisplayPreferences({
    required this.increaseContrast,
    required this.reduceTransparency,
    required this.reduceMotion,
    required this.hasTextScale,
    required this.textScale,
  });

  /// Whether increased contrast / high contrast is enabled.
  final AccessibilityPreferenceState increaseContrast;

  /// Whether reduced transparency is enabled.
  final AccessibilityPreferenceState reduceTransparency;

  /// Whether reduced motion / disabled animations is enabled.
  final AccessibilityPreferenceState reduceMotion;

  /// Whether text_scale was successfully queried from the system.
  final bool hasTextScale;

  /// System text scale multiplier (1.0 = 100%), or 0.0 when has_text_scale is false.
  final double textScale;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AccessibilityDisplayPreferences &&
          other.increaseContrast == increaseContrast &&
          other.reduceTransparency == reduceTransparency &&
          other.reduceMotion == reduceMotion &&
          other.hasTextScale == hasTextScale &&
          other.textScale == textScale);

  @override
  int get hashCode => Object.hash(
    increaseContrast,
    reduceTransparency,
    reduceMotion,
    hasTextScale,
    textScale,
  );

  @override
  String toString() =>
      'AccessibilityDisplayPreferences(increaseContrast: $increaseContrast, reduceTransparency: $reduceTransparency, reduceMotion: $reduceMotion, hasTextScale: $hasTextScale, textScale: $textScale)';

  /// Reads a [AccessibilityDisplayPreferences] from its native C form.
  factory AccessibilityDisplayPreferences.fromNative(
    c.native_accessibility_display_preferences_t raw,
  ) => AccessibilityDisplayPreferences(
    increaseContrast: AccessibilityPreferenceState.fromValue(
      raw.increase_contrastAsInt,
    ),
    reduceTransparency: AccessibilityPreferenceState.fromValue(
      raw.reduce_transparencyAsInt,
    ),
    reduceMotion: AccessibilityPreferenceState.fromValue(
      raw.reduce_motionAsInt,
    ),
    hasTextScale: raw.has_text_scale,
    textScale: raw.text_scale,
  );

  /// Allocates the C form; free it with [freeNative].
  ffi.Pointer<c.native_accessibility_display_preferences_t> allocNative() {
    final pointer = pkg_ffi
        .calloc<c.native_accessibility_display_preferences_t>();
    pointer.ref.increase_contrastAsInt = increaseContrast.value;
    pointer.ref.reduce_transparencyAsInt = reduceTransparency.value;
    pointer.ref.reduce_motionAsInt = reduceMotion.value;
    pointer.ref.has_text_scale = hasTextScale;
    pointer.ref.text_scale = textScale;
    return pointer;
  }

  /// Frees a native C struct previously allocated by [allocNative].
  static void freeNative(
    ffi.Pointer<c.native_accessibility_display_preferences_t> pointer,
  ) {
    pkg_ffi.calloc.free(pointer);
  }
}

/// Base class for accessibility manager events.
sealed class AccessibilityEvent {
  /// Creates a [AccessibilityEvent].
  const AccessibilityEvent();

  /// Reads the event out of its C form. Returns null for a variant this
  /// binding does not know about.
  static AccessibilityEvent? fromNative(c.native_accessibility_event_t raw) {
    if (raw.typeAsInt ==
        c
            .native_accessibility_event_type_t
            .NATIVE_ACCESSIBILITY_EVENT_TYPE_DISPLAY_PREFERENCES_CHANGED
            .value) {
      return AccessibilityDisplayPreferencesChangedEvent(
        preferences: AccessibilityDisplayPreferences.fromNative(
          raw.data.display_preferences_changed.preferences,
        ),
      );
    }
    return null;
  }
}

/// Event emitted when system display accessibility preferences change.
///
/// Delivered on the main/UI thread in listener registration order. Multiple observers can subscribe and independently unsubscribe through AccessibilityManager::AddListener() and AccessibilityManager::RemoveListener().
final class AccessibilityDisplayPreferencesChangedEvent
    extends AccessibilityEvent {
  /// Creates a [AccessibilityDisplayPreferencesChangedEvent].
  const AccessibilityDisplayPreferencesChangedEvent({
    required this.preferences,
  });

  /// Gets the updated snapshot of display accessibility preferences.
  ///
  /// Returns: Current AccessibilityDisplayPreferences snapshot.
  final AccessibilityDisplayPreferences preferences;
}

/// A singleton class that manages system accessibility features
///
/// The AccessibilityManager provides a centralized interface for managing accessibility functionality across the system. It follows the singleton pattern to ensure only one instance exists throughout the application lifecycle, providing consistent state management for accessibility features.
///
/// Key responsibilities:
/// - Enable/disable system accessibility features
/// - Query accessibility state
/// - Provide thread-safe access to accessibility functionality
///
/// Usage example:
///
/// ```cpp
/// AccessibilityManager& manager = AccessibilityManager::GetInstance();
/// manager.Enable();
/// bool enabled = manager.IsEnabled();
/// ```
///
/// **Note:** Platform availability:
/// - macOS: ✅ Requests and queries this process's Accessibility trust.
/// - Windows: ⚠️ Enable is a no-op; IsEnabled currently reports true.
/// - Linux: ⚠️ Initializes GTK; queries AT-SPI/environment/Orca heuristics.
/// - Android: ❌ Legacy local flag only; does not enable a system service.
/// - iOS: ❌ Legacy local flag only; does not enable a system service.
/// - OpenHarmony: ⚠️ Queries enabled system accessibility extensions; Enable is unavailable to normal applications and is a no-op.
class AccessibilityManager {
  const AccessibilityManager._();

  /// The shared instance backed by the native singleton.
  static const AccessibilityManager instance = AccessibilityManager._();

  /// Enables system accessibility features
  ///
  /// Activates accessibility functionality across the system. This method should be called to make accessibility features available to users. The operation is idempotent - calling it multiple times has the same effect as calling it once.
  ///
  /// **Note:** This operation may require system permissions depending on the platform implementation.
  ///
  /// **Note:** On OpenHarmony this is a no-op: enabling an accessibility extension requires a system-only API and WRITE_ACCESSIBILITY_CONFIG. Calling this method does not change the state reported by IsEnabled().
  void enable() {
    c.native_accessibility_manager_enable();
  }

  /// Checks if accessibility features are currently enabled
  ///
  /// This method provides a quick way to query the current state of accessibility features without modifying the system state.
  ///
  /// Returns: true if accessibility is enabled, false otherwise
  ///
  /// **Note:** On OpenHarmony this queries whether any accessibility extension is enabled in the system, through isOpenAccessibilitySync. It requires the initialized ArkTS UI environment; worker calls marshal to that environment. Before initialization or if the SDK query fails, it returns false. This is distinct from screen-reader, touch-guide or application trust status.
  bool isEnabled() {
    return c.native_accessibility_manager_is_enabled();
  }

  /// Checks whether reading system display accessibility preferences is supported on this platform and environment.
  ///
  /// Returns: true if at least one display accessibility preference can be queried on the current platform; false otherwise.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported - Reads NSWorkspace accessibility display properties and observes NSWorkspaceAccessibilityDisplayOptionsDidChangeNotification
  /// - Windows: ✅ Fully supported - Reads SystemParametersInfo (High Contrast, Client Area Animation) and registry settings (EnableTransparency, TextScaleFactor) with registry change notifications
  /// - Linux: ⚠️ Conditional - Reads and observes GNOME GSettings (high-contrast, enable-animations, text-scaling-factor) with GtkSettings fallback
  /// - Android: ❌ Not applicable - Always returns false
  /// - iOS: ❌ Not applicable - Always returns false
  /// - OpenHarmony: ❌ Not applicable - Always returns false
  bool isDisplayPreferencesSupported() {
    return c.native_accessibility_manager_is_display_preferences_supported();
  }

  /// Reads the current system display accessibility preferences.
  ///
  /// Subscribe to AccessibilityDisplayPreferencesChangedEvent via AddListener() to observe live changes. Notifications are delivered on the main/UI thread in listener registration order and can be independently unsubscribed via RemoveListener().
  ///
  /// Returns: Snapshot of increase_contrast, reduce_transparency, reduce_motion, and text_scale. Fields that cannot be queried on the current platform report AccessibilityPreferenceState::Unavailable (or has_text_scale = false with text_scale = 0.0).
  ///
  /// **See also:** IsDisplayPreferencesSupported() for platform availability.
  AccessibilityDisplayPreferences getDisplayPreferences() {
    final raw = c.native_accessibility_manager_get_display_preferences();
    return AccessibilityDisplayPreferences.fromNative(raw);
  }

  /// Checks whether accessibility announcements are supported on this platform and backend.
  ///
  /// Returns: true if Announce() can dispatch announcements on the current platform/backend; false otherwise.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported - Uses AppKit NSAccessibilityAnnouncementRequestedNotification
  /// - Windows: ✅ Fully supported - Uses UI Automation UiaRaiseNotificationEvent (Windows 10 1709+)
  /// - Linux: ⚠️ Conditional - Uses gtk_accessible_announce on GTK 4.14+ (or ATK notification signal on GTK 3)
  /// - Android: ❌ Not applicable - Always returns false
  /// - iOS: ❌ Not applicable - Always returns false
  /// - OpenHarmony: ❌ Not applicable - Always returns false
  bool isAnnouncementSupported() {
    return c.native_accessibility_manager_is_announcement_supported();
  }

  /// Posts a text announcement to active assistive technologies without moving input focus.
  ///
  /// Use this method for transient status updates such as save confirmation, copy feedback, or urgent validation errors.
  ///
  /// When no assistive technology (such as VoiceOver, Narrator, or Orca) is currently active, supported backends silently ignore the dispatched announcement without moving focus or blocking, and Announce() still returns true. Callers that want to degrade when no assistive technology is active can combine this with IsEnabled() and IsAnnouncementSupported().
  ///
  /// - `message`: Non-empty UTF-8 text to announce. Empty strings are rejected and return false.
  /// - `priority`: Scheduling priority relative to ongoing speech. Defaults to AccessibilityAnnouncementPriority::Normal.
  ///
  /// Returns: true if the announcement was accepted and dispatched to the platform accessibility subsystem; false if `message` is empty, announcements are unsupported on the current platform/backend, or no accessible host window is available to dispatch from.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported - Posts NSAccessibilityAnnouncementRequestedNotification on the main thread (Normal -&gt; Medium, High -&gt; High) without moving focus
  /// - Windows: ✅ Fully supported - Raises a UI Automation notification event on an existing process window (Normal -&gt; All, High -&gt; ImportantMostRecent); returns false if no process window exists or UIA notifications are unavailable
  /// - Linux: ⚠️ Conditional - Calls gtk_accessible_announce on GTK 4.14+ (Normal -&gt; Medium, High -&gt; High) or emits ATK notification on GTK 3 for an existing top-level window; returns false if unavailable or no window exists
  /// - Android: ❌ Not applicable - Always returns false
  /// - iOS: ❌ Not applicable - Always returns false
  /// - OpenHarmony: ❌ Not applicable - Always returns false
  bool announce(String message, AccessibilityAnnouncementPriority priority) {
    final messageNative = message.toNativeUtf8().cast<ffi.Char>();
    final result = c.native_accessibility_manager_announce(
      messageNative,
      priority.raw,
    );
    pkg_ffi.calloc.free(messageNative);
    return result;
  }

  /// Registers [callback] for every `AccessibilityEvent` this `AccessibilityManager` emits.
  ///
  /// Delivered on the registering isolate, including events from native UI threads.
  /// The callback may return a Future; borrowed handles stay valid until it completes.
  /// Events queued before removal are skipped if their callback has not started.
  ListenerId addListener(FutureOr<void> Function(AccessibilityEvent) callback) {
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
                  : AccessibilityEvent.fromNative(
                      event.cast<c.native_accessibility_event_t>().ref,
                    ),
              callback,
            ),
          );
        });
    return c.native_accessibility_manager_add_listener_async(
      callable.nativeFunction.cast(),
      NativeCallbacks.userData(callable),
      NativeCallbacks.release,
    );
  }

  /// Unregisters a listener. Returns false if unknown.
  bool removeListener(ListenerId listenerId) =>
      c.native_accessibility_manager_remove_listener(listenerId);
}
