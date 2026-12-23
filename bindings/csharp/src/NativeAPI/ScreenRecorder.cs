// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#nullable enable

using System;
using System.Collections.Generic;
using System.Runtime.InteropServices;
using System.Threading;
using CNativeAPI;

namespace NativeAPI;

public enum ScreenRecordingState
{
    Idle = 0,
    Starting = 1,
    Recording = 2,
    Stopping = 3,
    Completed = 4,
    Cancelled = 5,
    Failed = 6,
}

public struct ScreenRecordingOptions
{
    public ScreenCaptureOptions Capture;
    public double FrameRate;
    public ulong VideoBitrate;

    public ScreenRecordingOptions(ScreenCaptureOptions capture, double frameRate, ulong videoBitrate)
    {
        Capture = capture;
        FrameRate = frameRate;
        VideoBitrate = videoBitrate;
    }

    internal static ScreenRecordingOptions FromRaw(in native_screen_recording_options_t raw)
    {
        return new ScreenRecordingOptions(ScreenCaptureOptions.FromRaw(in raw.capture), raw.frame_rate, (ulong)raw.video_bitrate.Value);
    }

    internal native_screen_recording_options_t ToRaw()
    {
        var raw = new native_screen_recording_options_t();
        raw.capture = Capture.ToRaw();
        raw.frame_rate = FrameRate;
        raw.video_bitrate = new CULong(checked((nuint)VideoBitrate));
        return raw;
    }

    internal static void ReleaseRaw(ref native_screen_recording_options_t raw)
    {
    }
}

/// <summary>One ScreenRecordingEvent, in its concrete form.</summary>
public abstract record ScreenRecordingEvent
{
    private ScreenRecordingEvent() { }

    public sealed record Started : ScreenRecordingEvent;
    public sealed record Completed(string? FilePath, double Duration) : ScreenRecordingEvent;
    public sealed record Cancelled : ScreenRecordingEvent;
    public sealed record Failed(string? Message) : ScreenRecordingEvent;

    internal static ScreenRecordingEvent? FromRaw(in native_screen_recording_event_t raw)
    {
        switch (raw.type)
        {
            case 0: return new Started();
            case 1: return new Completed(Marshal.PtrToStringUTF8(raw.data.completed.file_path), raw.data.completed.duration);
            case 2: return new Cancelled();
            case 3: return new Failed(Marshal.PtrToStringUTF8(raw.data.failed.message));
            default: return null;
        }
    }
}

/// <summary>Owned handle to a native ScreenRecorder.</summary>
public sealed partial class ScreenRecorder : IDisposable
{
    private ulong _nativeHandle;
    public ulong NativeHandle => Volatile.Read(ref _nativeHandle);
    private readonly bool _ownsHandle;

    public ScreenRecorder(ulong nativeHandle, bool ownsHandle = true)
    {
        _nativeHandle = nativeHandle;
        _ownsHandle = ownsHandle;
        if (!ownsHandle)
        {
            GC.SuppressFinalize(this);
        }
    }

    ~ScreenRecorder() => ReleaseHandle(finalizing: true);

    public void Dispose()
    {
        ReleaseHandle(finalizing: false);
        GC.SuppressFinalize(this);
    }

    private void ReleaseHandle(bool finalizing)
    {
        if (!_ownsHandle)
        {
            return;
        }
        var handle = Interlocked.Exchange(ref _nativeHandle, 0);
        if (handle != 0)
        {
            if (finalizing)
            {
                Interop.native_handle_finalize_u64(handle);
            }
            else
            {
                Interop.native_screen_recorder_free(handle);
            }
        }
    }

    /// <summary>Creates a new ScreenRecorder; returns null if the native side failed.</summary>
    public static ScreenRecorder? Create()
    {
        var handle = Interop.native_screen_recorder_create();
        return handle == 0 ? null : new ScreenRecorder(handle);
    }

    public static bool IsSupported()
    {
        var rawResult = Interop.native_screen_recorder_is_supported();
        return rawResult;
    }

    public bool Start(CaptureSource? source, string filePath, ScreenRecordingOptions options)
    {
        native_screen_recording_options_t rawOptions = default;
        var hasRawOptions = false;
        try
        {
            rawOptions = options.ToRaw();
            hasRawOptions = true;
            var rawResult = Interop.native_screen_recorder_start(NativeHandle, source?.NativeHandle ?? 0, filePath, rawOptions);
            return rawResult;
        }
        finally
        {
            if (hasRawOptions) ScreenRecordingOptions.ReleaseRaw(ref rawOptions);
            GC.KeepAlive(this);
        }
    }

    public bool Stop()
    {
        try
        {
            var rawResult = Interop.native_screen_recorder_stop(NativeHandle);
            return rawResult;
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public bool Cancel()
    {
        try
        {
            var rawResult = Interop.native_screen_recorder_cancel(NativeHandle);
            return rawResult;
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public ScreenRecordingState State
    {
        get
        {
            try
            {
                var rawResult = Interop.native_screen_recorder_get_state(NativeHandle);
                return (ScreenRecordingState)rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public bool IsActive
    {
        get
        {
            try
            {
                var rawResult = Interop.native_screen_recorder_is_active(NativeHandle);
                return rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public double Duration
    {
        get
        {
            try
            {
                var rawResult = Interop.native_screen_recorder_get_duration(NativeHandle);
                return rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public string? FilePath
    {
        get
        {
            try
            {
                var rawResult = Interop.native_screen_recorder_get_file_path(NativeHandle);
                return Interop.ConsumeString(rawResult);
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    /// <summary>Registers <paramref name="callback"/> for every ScreenRecordingEvent this ScreenRecorder emits.</summary>
    /// <remarks>
    /// The delegate is kept alive until the listener is removed or its emitter
    /// destroyed; the core releases it then.
    /// </remarks>
    public ulong AddListener(Action<ScreenRecordingEvent> callback)
    {
        ScreenRecordingEventNativeCallback native = (evt, userData) =>
        {
            try
            {
                if (evt == IntPtr.Zero)
                {
                    return;
                }
                var value = ScreenRecordingEvent.FromRaw(Marshal.PtrToStructure<native_screen_recording_event_t>(evt));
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
            return Interop.native_screen_recorder_add_listener(NativeHandle, native, CallbackKeeper.Hold(native), CallbackKeeper.Release);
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
            return Interop.native_screen_recorder_remove_listener(NativeHandle, listenerId);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

}

