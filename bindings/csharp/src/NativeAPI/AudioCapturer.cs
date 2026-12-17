// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#nullable enable

using System;
using System.Collections.Generic;
using System.Runtime.InteropServices;
using CNativeAPI;

namespace NativeAPI;

/// <summary>One AudioCaptureEvent, in its concrete form.</summary>
public abstract record AudioCaptureEvent
{
    private AudioCaptureEvent() { }

    public sealed record Samples(string? PcmBase64) : AudioCaptureEvent;
    public sealed record Stopped(string? Message) : AudioCaptureEvent;

    internal static AudioCaptureEvent? FromRaw(in native_audio_capture_event_t raw)
    {
        switch (raw.type)
        {
            case 0: return new Samples(Marshal.PtrToStringUTF8(raw.data.samples.pcm_base64));
            case 1: return new Stopped(Marshal.PtrToStringUTF8(raw.data.stopped.message));
            default: return null;
        }
    }
}

/// <summary>Owned handle to a native RunningApplication.</summary>
public sealed partial class RunningApplication : IDisposable
{
    public ulong NativeHandle { get; private set; }
    private readonly bool _ownsHandle;

    public RunningApplication(ulong nativeHandle, bool ownsHandle = true)
    {
        NativeHandle = nativeHandle;
        _ownsHandle = ownsHandle;
    }

    ~RunningApplication() => ReleaseHandle();

    public void Dispose()
    {
        ReleaseHandle();
        GC.SuppressFinalize(this);
    }

    private void ReleaseHandle()
    {
        if (_ownsHandle && NativeHandle != 0)
        {
            Interop.native_running_application_free(NativeHandle);
            NativeHandle = 0;
        }
    }

    public ulong ProcessId
    {
        get
        {
            var rawResult = Interop.native_running_application_get_process_id(NativeHandle);
            return (ulong)rawResult.Value;
        }
    }

    public string? Identifier
    {
        get
        {
            var rawResult = Interop.native_running_application_get_identifier(NativeHandle);
            return Interop.ConsumeString(rawResult);
        }
    }

    public string? Name
    {
        get
        {
            var rawResult = Interop.native_running_application_get_name(NativeHandle);
            return Interop.ConsumeString(rawResult);
        }
    }

    public Image? Icon
    {
        get
        {
            var rawResult = Interop.native_running_application_get_icon(NativeHandle);
            return rawResult == 0 ? null : new Image(rawResult);
        }
    }

    public bool IsFrontmost
    {
        get
        {
            var rawResult = Interop.native_running_application_is_frontmost(NativeHandle);
            return rawResult;
        }
    }

}

/// <summary>Owned handle to a native AudioCapturer.</summary>
public sealed partial class AudioCapturer : IDisposable
{
    public ulong NativeHandle { get; private set; }
    private readonly bool _ownsHandle;

    public AudioCapturer(ulong nativeHandle, bool ownsHandle = true)
    {
        NativeHandle = nativeHandle;
        _ownsHandle = ownsHandle;
    }

    ~AudioCapturer() => ReleaseHandle();

    public void Dispose()
    {
        ReleaseHandle();
        GC.SuppressFinalize(this);
    }

    private void ReleaseHandle()
    {
        if (_ownsHandle && NativeHandle != 0)
        {
            Interop.native_audio_capturer_free(NativeHandle);
            NativeHandle = 0;
        }
    }

    /// <summary>Creates a new AudioCapturer; returns null if the native side failed.</summary>
    public static AudioCapturer? Create()
    {
        var handle = Interop.native_audio_capturer_create();
        return handle == 0 ? null : new AudioCapturer(handle);
    }

    public static bool IsSupported()
    {
        var rawResult = Interop.native_audio_capturer_is_supported();
        return rawResult;
    }

    public static bool IsApplicationCaptureSupported()
    {
        var rawResult = Interop.native_audio_capturer_is_application_capture_supported();
        return rawResult;
    }

    public static bool IsOwnAudioExclusionSupported()
    {
        var rawResult = Interop.native_audio_capturer_is_own_audio_exclusion_supported();
        return rawResult;
    }

    public static RunningApplication[] GetRunningApplications()
    {
        var rawResult = Interop.native_audio_capturer_get_running_applications();
        var count = rawResult.running_applications == IntPtr.Zero ? 0 : checked((int)rawResult.count.Value);
        var items = new RunningApplication[count];
        for (var i = 0; i < count; i++)
        {
            items[i] = new RunningApplication((ulong)Marshal.ReadInt64(rawResult.running_applications, i * 8));
        }
        // The handles now belong to `items`; free just the array.
        Interop.native_running_application_list_release(ref rawResult);
        return items;
    }

    public bool Start(ulong processId, bool excludeOwnAudio)
    {
        var rawResult = Interop.native_audio_capturer_start(NativeHandle, new CULong(checked((nuint)processId)), excludeOwnAudio);
        return rawResult;
    }

    public bool Pause()
    {
        var rawResult = Interop.native_audio_capturer_pause(NativeHandle);
        return rawResult;
    }

    public bool Resume()
    {
        var rawResult = Interop.native_audio_capturer_resume(NativeHandle);
        return rawResult;
    }

    public bool Stop()
    {
        var rawResult = Interop.native_audio_capturer_stop(NativeHandle);
        return rawResult;
    }

    public bool IsActive
    {
        get
        {
            var rawResult = Interop.native_audio_capturer_is_active(NativeHandle);
            return rawResult;
        }
    }

    public bool IsPaused
    {
        get
        {
            var rawResult = Interop.native_audio_capturer_is_paused(NativeHandle);
            return rawResult;
        }
    }

    /// <summary>Registers <paramref name="callback"/> for every AudioCaptureEvent this AudioCapturer emits.</summary>
    /// <remarks>
    /// The delegate is kept alive until the listener is removed or its emitter
    /// destroyed; the core releases it then.
    /// </remarks>
    public ulong AddListener(Action<AudioCaptureEvent> callback)
    {
        AudioCaptureEventNativeCallback native = (evt, userData) =>
        {
            if (evt == IntPtr.Zero)
            {
                return;
            }
            var value = AudioCaptureEvent.FromRaw(Marshal.PtrToStructure<native_audio_capture_event_t>(evt));
            if (value is not null)
            {
                callback(value);
            }
        };
        return Interop.native_audio_capturer_add_listener(NativeHandle, native, CallbackKeeper.Hold(native), CallbackKeeper.Release);
    }

    /// <summary>Unregisters a listener. Returns false if unknown.</summary>
    public bool RemoveListener(ulong listenerId)
    {
        return Interop.native_audio_capturer_remove_listener(NativeHandle, listenerId);
    }

}

