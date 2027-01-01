// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#nullable enable

using System;
using System.Collections.Generic;
using System.Runtime.InteropServices;
using System.Threading;
using CNativeAPI;

namespace NativeAPI;

public struct AudioCaptureOptions
{
    public ulong ProcessId;
    public string? ApplicationIdentifier;
    public bool ExcludeOwnAudio;
    public int SampleRate;
    public int ChannelCount;
    public bool DeliverOnAudioThread;

    public AudioCaptureOptions(ulong processId, string? applicationIdentifier, bool excludeOwnAudio, int sampleRate, int channelCount, bool deliverOnAudioThread)
    {
        ProcessId = processId;
        ApplicationIdentifier = applicationIdentifier;
        ExcludeOwnAudio = excludeOwnAudio;
        SampleRate = sampleRate;
        ChannelCount = channelCount;
        DeliverOnAudioThread = deliverOnAudioThread;
    }

    internal static AudioCaptureOptions FromRaw(in native_audio_capture_options_t raw)
    {
        return new AudioCaptureOptions((ulong)raw.process_id.Value, Marshal.PtrToStringUTF8(raw.application_identifier), raw.exclude_own_audio != 0, raw.sample_rate, raw.channel_count, raw.deliver_on_audio_thread != 0);
    }

    internal native_audio_capture_options_t ToRaw()
    {
        var raw = new native_audio_capture_options_t();
        raw.process_id = new CULong(checked((nuint)ProcessId));
        raw.application_identifier = Marshal.StringToCoTaskMemUTF8(ApplicationIdentifier);
        raw.exclude_own_audio = (byte)(ExcludeOwnAudio ? 1 : 0);
        raw.sample_rate = SampleRate;
        raw.channel_count = ChannelCount;
        raw.deliver_on_audio_thread = (byte)(DeliverOnAudioThread ? 1 : 0);
        return raw;
    }

    internal static void ReleaseRaw(ref native_audio_capture_options_t raw)
    {
        Marshal.FreeCoTaskMem(raw.application_identifier);
        raw.application_identifier = IntPtr.Zero;
    }
}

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

    public bool SetPcmCallback(Action<byte[]> callback)
    {
        try
        {
            AudioCapturerSetPcmCallbackCallbackNativeCallback nativeCallback = (arg0, delivery, userData) => { var accept = false; try { if (!Interop.native_event_delivery_is_active(delivery)) return; callback(Interop.ReadBytesView(in arg0)); accept = true; } catch (Exception) { } finally { Interop.native_event_delivery_complete(delivery, accept); } };
            var rawResult = Interop.native_audio_capturer_set_pcm_callback(NativeHandle, nativeCallback, CallbackKeeper.Hold(nativeCallback), CallbackKeeper.Release);
            return rawResult;
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public bool ClearPcmCallback() => Interop.WithHandle(this, NativeHandle, __h => Interop.native_audio_capturer_clear_pcm_callback(__h));

    public bool Start(ulong processId, bool excludeOwnAudio) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_audio_capturer_start(__h, new CULong(checked((nuint)processId)), excludeOwnAudio));

    public bool StartWithOptions(AudioCaptureOptions options)
    {
        native_audio_capture_options_t rawOptions = default;
        var hasRawOptions = false;
        try
        {
            rawOptions = options.ToRaw();
            hasRawOptions = true;
            var rawResult = Interop.native_audio_capturer_start_with_options(NativeHandle, rawOptions);
            return rawResult;
        }
        finally
        {
            if (hasRawOptions) AudioCaptureOptions.ReleaseRaw(ref rawOptions);
            GC.KeepAlive(this);
        }
    }

    public bool Pause() => Interop.WithHandle(this, NativeHandle, __h => Interop.native_audio_capturer_pause(__h));

    public bool Resume() => Interop.WithHandle(this, NativeHandle, __h => Interop.native_audio_capturer_resume(__h));

    public bool Stop() => Interop.WithHandle(this, NativeHandle, __h => Interop.native_audio_capturer_stop(__h));

    public bool IsActive => Interop.WithHandle(this, NativeHandle, __h => Interop.native_audio_capturer_is_active(__h));

    public bool IsPaused => Interop.WithHandle(this, NativeHandle, __h => Interop.native_audio_capturer_is_paused(__h));

    public int SampleRate => Interop.WithHandle(this, NativeHandle, __h => Interop.native_audio_capturer_get_sample_rate(__h));

    public int ChannelCount => Interop.WithHandle(this, NativeHandle, __h => Interop.native_audio_capturer_get_channel_count(__h));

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

