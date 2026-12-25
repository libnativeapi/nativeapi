// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#nullable enable

using System;
using System.Collections.Generic;
using System.Runtime.InteropServices;
using System.Threading;
using CNativeAPI;

namespace NativeAPI;

public enum AudioPlayerState
{
    Idle = 0,
    Loading = 1,
    Ready = 2,
    Playing = 3,
    Paused = 4,
    Completed = 5,
    Error = 6,
}

/// <summary>One AudioPlayerEvent, in its concrete form.</summary>
public abstract record AudioPlayerEvent
{
    private AudioPlayerEvent() { }

    public sealed record StateChanged(AudioPlayerState State) : AudioPlayerEvent;
    public sealed record Completed : AudioPlayerEvent;
    public sealed record Failed(string? Message) : AudioPlayerEvent;

    internal static AudioPlayerEvent? FromRaw(in native_audio_player_event_t raw)
    {
        switch (raw.type)
        {
            case 0: return new StateChanged((AudioPlayerState)raw.data.state_changed.state);
            case 1: return new Completed();
            case 2: return new Failed(Marshal.PtrToStringUTF8(raw.data.failed.message));
            default: return null;
        }
    }
}

/// <summary>Owned handle to a native AudioPlayer.</summary>
public sealed partial class AudioPlayer : IDisposable
{
    private ulong _nativeHandle;
    public ulong NativeHandle => Volatile.Read(ref _nativeHandle);
    private readonly bool _ownsHandle;
    public AudioPlayer(ulong nativeHandle, bool ownsHandle = true) { _nativeHandle = nativeHandle; _ownsHandle = ownsHandle; if (!ownsHandle) GC.SuppressFinalize(this); }
    ~AudioPlayer() => Interop.ReleaseHandle(ref _nativeHandle, _ownsHandle, true, Interop.native_audio_player_free);
    public void Dispose() { Interop.ReleaseHandle(ref _nativeHandle, _ownsHandle, false, Interop.native_audio_player_free); GC.SuppressFinalize(this); }

    /// <summary>Creates a new AudioPlayer; returns null if the native side failed.</summary>
    public static AudioPlayer? Create() => Interop.WrapOwned(Interop.native_audio_player_create(), static __h => new AudioPlayer(__h));

    public static bool IsSupported() => Interop.native_audio_player_is_supported();

    public bool SetSourceFile(string filePath) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_audio_player_set_source_file(__h, filePath));

    public bool SetSourceUrl(string url) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_audio_player_set_source_url(__h, url));

    public bool Play() => Interop.WithHandle(this, NativeHandle, __h => Interop.native_audio_player_play(__h));

    public bool Pause() => Interop.WithHandle(this, NativeHandle, __h => Interop.native_audio_player_pause(__h));

    public bool Stop() => Interop.WithHandle(this, NativeHandle, __h => Interop.native_audio_player_stop(__h));

    public bool Seek(double positionSeconds) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_audio_player_seek(__h, positionSeconds));

    public void SetVolume(double volume) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_audio_player_set_volume(__h, volume));

    public double Volume => Interop.WithHandle(this, NativeHandle, __h => Interop.native_audio_player_get_volume(__h));

    public bool SetPlaybackRate(double rate) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_audio_player_set_playback_rate(__h, rate));

    public double PlaybackRate => Interop.WithHandle(this, NativeHandle, __h => Interop.native_audio_player_get_playback_rate(__h));

    public void SetLooping(bool isLooping) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_audio_player_set_looping(__h, isLooping));

    public bool IsLooping => Interop.WithHandle(this, NativeHandle, __h => Interop.native_audio_player_is_looping(__h));

    public double Duration => Interop.WithHandle(this, NativeHandle, __h => Interop.native_audio_player_get_duration(__h));

    public double Position => Interop.WithHandle(this, NativeHandle, __h => Interop.native_audio_player_get_position(__h));

    public AudioPlayerState State => Interop.WithHandle(this, NativeHandle, __h => (AudioPlayerState)Interop.native_audio_player_get_state(__h));

    public bool IsPlaying => Interop.WithHandle(this, NativeHandle, __h => Interop.native_audio_player_is_playing(__h));

    /// <summary>Registers <paramref name="callback"/> for every AudioPlayerEvent this AudioPlayer emits.</summary>
    /// <remarks>
    /// The delegate is kept alive until the listener is removed or its emitter
    /// destroyed; the core releases it then.
    /// </remarks>
    public ulong AddListener(Action<AudioPlayerEvent> callback)
    {
        AudioPlayerEventNativeCallback native = (evt, userData) =>
        {
            try
            {
                if (evt == IntPtr.Zero)
                {
                    return;
                }
                var value = AudioPlayerEvent.FromRaw(Marshal.PtrToStructure<native_audio_player_event_t>(evt));
                if (value is not null)
                {
                    callback(value);
                }
            }
            catch (Exception)
            {
            }
        };
        try
        {
            return Interop.native_audio_player_add_listener(NativeHandle, native, CallbackKeeper.Hold(native), CallbackKeeper.Release);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    /// <summary>Unregisters a listener. Returns false if unknown.</summary>
    public bool RemoveListener(ulong listenerId)
    {
        try
        {
            return Interop.native_audio_player_remove_listener(NativeHandle, listenerId);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

}

