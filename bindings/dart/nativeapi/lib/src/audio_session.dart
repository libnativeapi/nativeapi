// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

// ignore_for_file: unused_import, unnecessary_import

import 'dart:async' hide Timer;
import 'dart:ffi' as ffi;

import 'package:cnativeapi/cnativeapi.dart' as c;
import 'package:ffi/ffi.dart' as pkg_ffi;

import 'shared_types.dart';
import 'callbacks.dart';
import 'support.dart';

/// Raw C enum conversion for [AudioSessionCategory].
extension AudioSessionCategoryNativeRaw on AudioSessionCategory {
  /// The corresponding raw C enum value.
  c.native_audio_session_category_t get raw =>
      c.native_audio_session_category_t.fromValue(value);
}

/// Raw C enum conversion for [AudioRoute].
extension AudioRouteNativeRaw on AudioRoute {
  /// The corresponding raw C enum value.
  c.native_audio_route_t get raw => c.native_audio_route_t.fromValue(value);
}

/// Raw C enum conversion for [AudioInterruptionType].
extension AudioInterruptionTypeNativeRaw on AudioInterruptionType {
  /// The corresponding raw C enum value.
  c.native_audio_interruption_type_t get raw =>
      c.native_audio_interruption_type_t.fromValue(value);
}

/// Raw C enum conversion for [AudioRouteChangeReason].
extension AudioRouteChangeReasonNativeRaw on AudioRouteChangeReason {
  /// The corresponding raw C enum value.
  c.native_audio_route_change_reason_t get raw =>
      c.native_audio_route_change_reason_t.fromValue(value);
}

/// Base class for all audio session events.
sealed class AudioSessionEvent {
  /// Creates a [AudioSessionEvent].
  const AudioSessionEvent();

  /// Reads the event out of its C form. Returns null for a variant this
  /// binding does not know about.
  static AudioSessionEvent? fromNative(c.native_audio_session_event_t raw) {
    if (raw.typeAsInt ==
        c
            .native_audio_session_event_type_t
            .NATIVE_AUDIO_SESSION_EVENT_TYPE_INTERRUPTED
            .value) {
      return AudioSessionInterruptedEvent(
        interruptionType: AudioInterruptionType.fromValue(
          raw.data.interrupted.interruption_typeAsInt,
        ),
        shouldResume: raw.data.interrupted.should_resume,
      );
    }
    if (raw.typeAsInt ==
        c
            .native_audio_session_event_type_t
            .NATIVE_AUDIO_SESSION_EVENT_TYPE_ROUTE_CHANGED
            .value) {
      return AudioSessionRouteChangedEvent(
        reason: AudioRouteChangeReason.fromValue(
          raw.data.route_changed.reasonAsInt,
        ),
        currentRoute: AudioRoute.fromValue(
          raw.data.route_changed.current_routeAsInt,
        ),
      );
    }
    return null;
  }
}

/// Emitted when the system interrupts or restores the application's audio session.
final class AudioSessionInterruptedEvent extends AudioSessionEvent {
  /// Creates a [AudioSessionInterruptedEvent].
  const AudioSessionInterruptedEvent({
    required this.interruptionType,
    required this.shouldResume,
  });

  /// Gets whether the interruption began or ended.
  final AudioInterruptionType interruptionType;

  /// Gets whether the platform recommends automatically resuming playback.
  final bool shouldResume;
}

/// Emitted when the active audio output route changes (for example, headset unplugged).
final class AudioSessionRouteChangedEvent extends AudioSessionEvent {
  /// Creates a [AudioSessionRouteChangedEvent].
  const AudioSessionRouteChangedEvent({
    required this.reason,
    required this.currentRoute,
  });

  /// Gets the reason why the audio route changed.
  final AudioRouteChangeReason reason;

  /// Gets the active audio output route after the change.
  final AudioRoute currentRoute;
}

/// Coordinates process-wide audio session focus, interruption recovery, and output routing.
///
/// AudioSession wraps platform audio focus and route management APIs:
/// - iOS: `AVAudioSession` categories, options, speaker override, interruption and route change notifications.
/// - Android: `AudioManager` audio focus (`AudioFocusRequest` on API 26+), `ACTION_AUDIO_BECOMING_NOISY`, `AudioDeviceCallback`, and communication device routing (`setCommunicationDevice` on API 31+, `setSpeakerphoneOn` fallback).
/// - OpenHarmony: `@ohos.multimedia.audio` (`AudioSessionManager` and `AudioRoutingManager`).
/// - Desktop (macOS / Windows / Linux): default output route detection and device change monitoring (`CoreAudio` / `IMMDeviceEnumerator` / PipeWire-PulseAudio).
///
/// Events are emitted asynchronously on the host UI thread.
///
/// ```cpp
/// auto& session = AudioSession::GetInstance();
/// session.AddListener<AudioSessionInterruptedEvent>(
///     [](const AudioSessionInterruptedEvent& event) {
///       if (event.GetInterruptionType() == AudioInterruptionType::Began) {
///         // Pause playback while interrupted.
///       } else if (event.GetShouldResume()) {
///         // Resume playback.
///       }
///     });
/// session.AddListener<AudioSessionRouteChangedEvent>(
///     [](const AudioSessionRouteChangedEvent& event) {
///       if (event.GetReason() == AudioRouteChangeReason::OldDeviceUnavailable) {
///         // Pause playback when headphones or Bluetooth disconnect.
///       }
///     });
/// session.Configure(AudioSessionCategory::Playback, false);
/// session.SetActive(true);
/// ```
///
/// **Note:** Platform availability:
/// - macOS: ⚠️ Route detection & change events - CoreAudio HAL default output detection and device/jack change notifications; Configure()/SetActive() record state; SetSpeakerphoneOn() returns false
/// - Windows: ⚠️ Route detection & change events - IMMDeviceEnumerator / IMMNotificationClient default render endpoint detection and change notifications; Configure()/SetActive() record state; SetSpeakerphoneOn() returns false
/// - Linux: ⚠️ Route detection & change events - PipeWire/PulseAudio (`pactl`) default sink detection and change monitoring when available; Configure()/SetActive() record state; SetSpeakerphoneOn() returns false
/// - Android: ✅ Fully supported - Requires android_runtime initialization; AudioManager focus, becoming-noisy & device callbacks, speaker/communication device routing
/// - iOS: ✅ Fully supported - AVAudioSession categories, options, activation, speaker override, interruption & route change notifications
/// - OpenHarmony: ✅ Fully supported - Requires N-API UI host initialization; AudioSessionManager (API 12+) and AudioRoutingManager without runtime permissions
class AudioSession {
  const AudioSession._();

  /// The shared instance backed by the native singleton.
  static const AudioSession instance = AudioSession._();

  /// Checks if audio session management is supported on the current platform/runtime.
  bool isSupported() {
    return c.native_audio_session_is_supported();
  }

  /// Configures the audio session category and background-ducking policy.
  ///
  /// - `category`: Desired audio usage category.
  /// - `duckOthers`: If true, requests lowering the volume of other apps' audio instead of fully interrupting them where the platform supports ducking.
  ///
  /// Returns: true if the configuration succeeded; false on unsupported platforms or when the platform audio service rejects the configuration.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ⚠️ Recorded only - Stores category and ducking preference and returns true
  /// - Windows: ⚠️ Recorded only - Stores category and ducking preference and returns true
  /// - Linux: ⚠️ Recorded only - Stores category and ducking preference and returns true
  /// - Android: ✅ Fully supported - Maps to AudioAttributes and AudioFocusRequest gain type
  /// - iOS: ✅ Fully supported - Maps to AVAudioSessionCategory, mode, and options
  /// - OpenHarmony: ✅ Fully supported - Maps to AudioConcurrencyMode on AudioSessionManager
  bool configure(AudioSessionCategory category, bool duckOthers) {
    return c.native_audio_session_configure(category.raw, duckOthers);
  }

  /// Gets the currently configured audio session category.
  ///
  /// **See also:** Configure() for platform availability.
  AudioSessionCategory getCategory() {
    final raw = c.native_audio_session_get_category();
    return AudioSessionCategory.fromValue(raw.value);
  }

  /// Activates or deactivates the audio session and acquires or releases system audio focus.
  ///
  /// Deactivating notifies other apps that paused or ducked audio may resume.
  ///
  /// - `isActive`: true to activate the session and request focus; false to deactivate and release focus.
  ///
  /// Returns: true if the activation state change succeeded; false on unsupported platforms or when the platform denies audio focus or fails to change session state.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ⚠️ Recorded only - Updates active state and returns true
  /// - Windows: ⚠️ Recorded only - Updates active state and returns true
  /// - Linux: ⚠️ Recorded only - Updates active state and returns true
  /// - Android: ✅ Fully supported - Calls AudioManager.requestAudioFocus / abandonAudioFocus
  /// - iOS: ✅ Fully supported - Calls AVAudioSession setActive:withOptions:error:
  /// - OpenHarmony: ✅ Fully supported - Calls AudioSessionManager activate/deactivateAudioSession
  bool setActive(bool isActive) {
    return c.native_audio_session_set_active(isActive);
  }

  /// Checks if the audio session is currently active.
  ///
  /// **See also:** SetActive() for platform availability.
  bool isActive() {
    return c.native_audio_session_is_active();
  }

  /// Routes audio output to the built-in loudspeaker or restores the default output route.
  ///
  /// Primarily used during voice calls or voice message playback to toggle between the earpiece and loudspeaker.
  ///
  /// - `isSpeakerphoneOn`: true to force output to the built-in speaker; false to clear the speaker override and restore system default routing.
  ///
  /// Returns: true if the speakerphone state was applied; false on desktop/unsupported platforms or if the platform rejected the route override.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ❌ Not applicable - Desktop has no earpiece/speakerphone switch; always returns false
  /// - Windows: ❌ Not applicable - Desktop has no earpiece/speakerphone switch; always returns false
  /// - Linux: ❌ Not applicable - Desktop has no earpiece/speakerphone switch; always returns false
  /// - Android: ✅ Fully supported - Uses setCommunicationDevice (API 31+) or setSpeakerphoneOn
  /// - iOS: ✅ Fully supported - Uses AVAudioSession overrideOutputAudioPort:
  /// - OpenHarmony: ✅ Fully supported - Uses AudioRoutingManager setCommunicationDevice(SPEAKER)
  bool setSpeakerphoneOn(bool isSpeakerphoneOn) {
    return c.native_audio_session_set_speakerphone_on(isSpeakerphoneOn);
  }

  /// Checks if output is currently forced to the built-in speakerphone.
  ///
  /// **See also:** SetSpeakerphoneOn() for platform availability.
  bool isSpeakerphoneOn() {
    return c.native_audio_session_is_speakerphone_on();
  }

  /// Gets the currently active audio output route.
  ///
  /// Returns: The detected output route, or AudioRoute::Unknown if unavailable.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported - CoreAudio default output device transport and data source
  /// - Windows: ✅ Fully supported - IMMDeviceEnumerator default render endpoint inspection
  /// - Linux: ⚠️ Best effort - Queries PipeWire/PulseAudio default sink via `pactl` when available
  /// - Android: ✅ Fully supported - AudioManager active communication / output devices
  /// - iOS: ✅ Fully supported - AVAudioSession currentRoute outputs
  /// - OpenHarmony: ✅ Fully supported - AudioRoutingManager output device descriptors
  AudioRoute getCurrentRoute() {
    final raw = c.native_audio_session_get_current_route();
    return AudioRoute.fromValue(raw.value);
  }

  /// Registers [callback] for every `AudioSessionEvent` this `AudioSession` emits.
  ///
  /// Delivered on the registering isolate, including events from native UI threads.
  /// The callback may return a Future; borrowed handles stay valid until it completes.
  /// Events queued before removal are skipped if their callback has not started.
  ListenerId addListener(FutureOr<void> Function(AudioSessionEvent) callback) {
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
                  : AudioSessionEvent.fromNative(
                      event.cast<c.native_audio_session_event_t>().ref,
                    ),
              callback,
            ),
          );
        });
    return c.native_audio_session_add_listener_async(
      callable.nativeFunction.cast(),
      NativeCallbacks.userData(callable),
      NativeCallbacks.release,
    );
  }

  /// Unregisters a listener. Returns false if unknown.
  bool removeListener(ListenerId listenerId) =>
      c.native_audio_session_remove_listener(listenerId);
}
