// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#nullable enable

using System;
using System.Collections.Generic;
using System.Runtime.InteropServices;
using System.Threading;
using CNativeAPI;

namespace NativeAPI;

public enum MediaPlaybackState
{
    None = 0,
    Stopped = 1,
    Paused = 2,
    Playing = 3,
    Buffering = 4,
}

public enum MediaRemoteCommand
{
    None = 0,
    Play = 1,
    Pause = 2,
    TogglePlayPause = 3,
    Stop = 4,
    NextTrack = 5,
    PreviousTrack = 6,
    SeekForward = 7,
    SeekBackward = 8,
    SeekTo = 9,
}

public struct NowPlayingMetadata
{
    public string? Title;
    public string? Artist;
    public string? Album;
    public double DurationSeconds;
    public double ElapsedSeconds;
    public double PlaybackRate;
    public Image? Artwork;

    public NowPlayingMetadata(string? title, string? artist, string? album, double durationSeconds, double elapsedSeconds, double playbackRate, Image? artwork)
    {
        Title = title;
        Artist = artist;
        Album = album;
        DurationSeconds = durationSeconds;
        ElapsedSeconds = elapsedSeconds;
        PlaybackRate = playbackRate;
        Artwork = artwork;
    }

    internal static NowPlayingMetadata FromRaw(in native_now_playing_metadata_t raw)
    {
        return new NowPlayingMetadata(Marshal.PtrToStringUTF8(raw.title), Marshal.PtrToStringUTF8(raw.artist), Marshal.PtrToStringUTF8(raw.album), raw.duration_seconds, raw.elapsed_seconds, raw.playback_rate, Interop.RetainOwned(raw.artwork, static h => new Image(h)));
    }

    internal native_now_playing_metadata_t ToRaw()
    {
        var raw = new native_now_playing_metadata_t();
        raw.title = Marshal.StringToCoTaskMemUTF8(Title);
        raw.artist = Marshal.StringToCoTaskMemUTF8(Artist);
        raw.album = Marshal.StringToCoTaskMemUTF8(Album);
        raw.duration_seconds = DurationSeconds;
        raw.elapsed_seconds = ElapsedSeconds;
        raw.playback_rate = PlaybackRate;
        raw.artwork = Artwork?.NativeHandle ?? 0;
        return raw;
    }

    internal static void ReleaseRaw(ref native_now_playing_metadata_t raw)
    {
        Marshal.FreeCoTaskMem(raw.title);
        raw.title = IntPtr.Zero;
        Marshal.FreeCoTaskMem(raw.artist);
        raw.artist = IntPtr.Zero;
        Marshal.FreeCoTaskMem(raw.album);
        raw.album = IntPtr.Zero;
    }
}

/// <summary>One MediaSessionEvent, in its concrete form.</summary>
public abstract record MediaSessionEvent
{
    private MediaSessionEvent() { }

    public sealed record MediaRemoteCommand(NativeAPI.MediaRemoteCommand Command, double SeekPositionSeconds) : MediaSessionEvent;

    internal static MediaSessionEvent? FromRaw(in native_media_session_event_t raw)
    {
        switch (raw.type)
        {
            case 0: return new MediaRemoteCommand((NativeAPI.MediaRemoteCommand)raw.data.media_remote_command.command, raw.data.media_remote_command.seek_position_seconds);
            default: return null;
        }
    }
}

public sealed partial class MediaSession
{
    /// <summary>The shared instance backed by the native singleton.</summary>
    public static MediaSession Shared { get; } = new MediaSession();
    private MediaSession() { }

    public bool IsSupported() => Interop.native_media_session_is_supported();

    public void SetMetadata(NowPlayingMetadata metadata)
    {
        native_now_playing_metadata_t rawMetadata = default;
        var hasRawMetadata = false;
        try
        {
            rawMetadata = metadata.ToRaw();
            hasRawMetadata = true;
            Interop.native_media_session_set_metadata(rawMetadata);
        }
        finally
        {
            if (hasRawMetadata) NowPlayingMetadata.ReleaseRaw(ref rawMetadata);
        }
    }

    public void SetPlaybackState(MediaPlaybackState state) => Interop.native_media_session_set_playback_state((int)state);

    public MediaPlaybackState GetPlaybackState() => (MediaPlaybackState)Interop.native_media_session_get_playback_state();

    public void SetCommandEnabled(MediaRemoteCommand command, bool isEnabled) => Interop.native_media_session_set_command_enabled((int)command, isEnabled);

    public bool IsCommandEnabled(MediaRemoteCommand command) => Interop.native_media_session_is_command_enabled((int)command);

    public bool SetActive(bool isActive) => Interop.native_media_session_set_active(isActive);

    public bool IsActive() => Interop.native_media_session_is_active();

    public void Clear() => Interop.native_media_session_clear();

    /// <summary>Registers <paramref name="callback"/> for every MediaSessionEvent this MediaSession emits.</summary>
    /// <remarks>
    /// The delegate is kept alive until the listener is removed or its emitter
    /// destroyed; the core releases it then.
    /// </remarks>
    public ulong AddListener(Action<MediaSessionEvent> callback)
    {
        MediaSessionEventNativeCallback native = (evt, userData) =>
        {
            try
            {
                if (evt == IntPtr.Zero)
                {
                    return;
                }
                var value = MediaSessionEvent.FromRaw(Marshal.PtrToStructure<native_media_session_event_t>(evt));
                if (value is not null)
                {
                    callback(value);
                }
            }
            catch (Exception)
            {
            }
        };
        return Interop.native_media_session_add_listener(native, CallbackKeeper.Hold(native), CallbackKeeper.Release);
    }

    /// <summary>Unregisters a listener. Returns false if unknown.</summary>
    public bool RemoveListener(ulong listenerId)
    {
        return Interop.native_media_session_remove_listener(listenerId);
    }

}

