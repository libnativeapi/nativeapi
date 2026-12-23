// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#nullable enable

using System;
using System.Collections.Generic;
using System.Runtime.InteropServices;
using System.Threading;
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
    private ulong _nativeHandle;
    public ulong NativeHandle => Volatile.Read(ref _nativeHandle);
    private readonly bool _ownsHandle;
    public RunningApplication(ulong nativeHandle, bool ownsHandle = true) { _nativeHandle = nativeHandle; _ownsHandle = ownsHandle; if (!ownsHandle) GC.SuppressFinalize(this); }
    ~RunningApplication() => Interop.ReleaseHandle(ref _nativeHandle, _ownsHandle, true, Interop.native_running_application_free);
    public void Dispose() { Interop.ReleaseHandle(ref _nativeHandle, _ownsHandle, false, Interop.native_running_application_free); GC.SuppressFinalize(this); }

    public ulong ProcessId => Interop.WithHandle(this, NativeHandle, __h => (ulong)Interop.native_running_application_get_process_id(__h).Value);

    public string? Identifier => Interop.WithHandle(this, NativeHandle, __h => Interop.ConsumeString(Interop.native_running_application_get_identifier(__h)));

    public string? Name => Interop.WithHandle(this, NativeHandle, __h => Interop.ConsumeString(Interop.native_running_application_get_name(__h)));

    public Image? Icon => Interop.WithHandle(this, NativeHandle, __h => Interop.WrapOwned(Interop.native_running_application_get_icon(__h), static __h => new Image(__h)));

    public bool IsFrontmost => Interop.WithHandle(this, NativeHandle, __h => Interop.native_running_application_is_frontmost(__h));

}

/// <summary>Owned handle to a native AudioCapturer.</summary>
public sealed partial class AudioCapturer : IDisposable
{
    private ulong _nativeHandle;
    public ulong NativeHandle => Volatile.Read(ref _nativeHandle);
    private readonly bool _ownsHandle;
    public AudioCapturer(ulong nativeHandle, bool ownsHandle = true) { _nativeHandle = nativeHandle; _ownsHandle = ownsHandle; if (!ownsHandle) GC.SuppressFinalize(this); }
    ~AudioCapturer() => Interop.ReleaseHandle(ref _nativeHandle, _ownsHandle, true, Interop.native_audio_capturer_free);
    public void Dispose() { Interop.ReleaseHandle(ref _nativeHandle, _ownsHandle, false, Interop.native_audio_capturer_free); GC.SuppressFinalize(this); }

    /// <summary>Creates a new AudioCapturer; returns null if the native side failed.</summary>
    public static AudioCapturer? Create() => Interop.WrapOwned(Interop.native_audio_capturer_create(), static __h => new AudioCapturer(__h));

    public static bool IsSupported() => Interop.native_audio_capturer_is_supported();

    public static bool IsApplicationCaptureSupported() => Interop.native_audio_capturer_is_application_capture_supported();

    public static bool IsOwnAudioExclusionSupported() => Interop.native_audio_capturer_is_own_audio_exclusion_supported();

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

    public bool Start(ulong processId, bool excludeOwnAudio) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_audio_capturer_start(__h, new CULong(checked((nuint)processId)), excludeOwnAudio));

    public bool Pause() => Interop.WithHandle(this, NativeHandle, __h => Interop.native_audio_capturer_pause(__h));

    public bool Resume() => Interop.WithHandle(this, NativeHandle, __h => Interop.native_audio_capturer_resume(__h));

    public bool Stop() => Interop.WithHandle(this, NativeHandle, __h => Interop.native_audio_capturer_stop(__h));

    public bool IsActive => Interop.WithHandle(this, NativeHandle, __h => Interop.native_audio_capturer_is_active(__h));

    public bool IsPaused => Interop.WithHandle(this, NativeHandle, __h => Interop.native_audio_capturer_is_paused(__h));

    /// <summary>Registers <paramref name="callback"/> for every AudioCaptureEvent this AudioCapturer emits.</summary>
    /// <remarks>
    /// The delegate is kept alive until the listener is removed or its emitter
    /// destroyed; the core releases it then.
    /// </remarks>
    public ulong AddListener(Action<AudioCaptureEvent> callback)
    {
        AudioCaptureEventNativeCallback native = (evt, userData) =>
        {
            try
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
            }
            catch (Exception)
            {
            }
        };
        try
        {
            return Interop.native_audio_capturer_add_listener(NativeHandle, native, CallbackKeeper.Hold(native), CallbackKeeper.Release);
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
            return Interop.native_audio_capturer_remove_listener(NativeHandle, listenerId);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

}

