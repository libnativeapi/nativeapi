// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#nullable enable

using System;
using System.Collections.Generic;
using System.Runtime.InteropServices;
using System.Threading;
using CNativeAPI;

namespace NativeAPI;

public enum AudioSessionCategory
{
    Ambient = 0,
    Playback = 1,
    Record = 2,
    PlayAndRecord = 3,
    VoicePrompt = 4,
}

public enum AudioRoute
{
    Unknown = 0,
    BuiltInEarpiece = 1,
    BuiltInSpeaker = 2,
    WiredHeadset = 3,
    Bluetooth = 4,
    Usb = 5,
    External = 6,
}

public enum AudioInterruptionType
{
    Ended = 0,
    Began = 1,
}

public enum AudioRouteChangeReason
{
    Unknown = 0,
    NewDeviceAvailable = 1,
    OldDeviceUnavailable = 2,
    CategoryChange = 3,
    Override = 4,
}

/// <summary>One AudioSessionEvent, in its concrete form.</summary>
public abstract record AudioSessionEvent
{
    private AudioSessionEvent() { }

    public sealed record Interrupted(AudioInterruptionType InterruptionType, bool ShouldResume) : AudioSessionEvent;
    public sealed record RouteChanged(AudioRouteChangeReason Reason, AudioRoute CurrentRoute) : AudioSessionEvent;

    internal static AudioSessionEvent? FromRaw(in native_audio_session_event_t raw)
    {
        switch (raw.type)
        {
            case 0: return new Interrupted((AudioInterruptionType)raw.data.interrupted.interruption_type, raw.data.interrupted.should_resume != 0);
            case 1: return new RouteChanged((AudioRouteChangeReason)raw.data.route_changed.reason, (AudioRoute)raw.data.route_changed.current_route);
            default: return null;
        }
    }
}

public sealed partial class AudioSession
{
    /// <summary>The shared instance backed by the native singleton.</summary>
    public static AudioSession Shared { get; } = new AudioSession();
    private AudioSession() { }

    public bool IsSupported() => Interop.native_audio_session_is_supported();

    public bool Configure(AudioSessionCategory category, bool duckOthers) => Interop.native_audio_session_configure((int)category, duckOthers);

    public AudioSessionCategory GetCategory() => (AudioSessionCategory)Interop.native_audio_session_get_category();

    public bool SetActive(bool isActive) => Interop.native_audio_session_set_active(isActive);

    public bool IsActive() => Interop.native_audio_session_is_active();

    public bool SetSpeakerphoneOn(bool isSpeakerphoneOn) => Interop.native_audio_session_set_speakerphone_on(isSpeakerphoneOn);

    public bool IsSpeakerphoneOn() => Interop.native_audio_session_is_speakerphone_on();

    public AudioRoute GetCurrentRoute() => (AudioRoute)Interop.native_audio_session_get_current_route();

    /// <summary>Registers <paramref name="callback"/> for every AudioSessionEvent this AudioSession emits.</summary>
    /// <remarks>
    /// The delegate is kept alive until the listener is removed or its emitter
    /// destroyed; the core releases it then.
    /// </remarks>
    public ulong AddListener(Action<AudioSessionEvent> callback)
    {
        AudioSessionEventNativeCallback native = (evt, userData) =>
        {
            try
            {
                if (evt == IntPtr.Zero)
                {
                    return;
                }
                var value = AudioSessionEvent.FromRaw(Marshal.PtrToStructure<native_audio_session_event_t>(evt));
                if (value is not null)
                {
                    callback(value);
                }
            }
            catch (Exception)
            {
            }
        };
        return Interop.native_audio_session_add_listener(native, CallbackKeeper.Hold(native), CallbackKeeper.Release);
    }

    /// <summary>Unregisters a listener. Returns false if unknown.</summary>
    public bool RemoveListener(ulong listenerId)
    {
        return Interop.native_audio_session_remove_listener(listenerId);
    }

}

