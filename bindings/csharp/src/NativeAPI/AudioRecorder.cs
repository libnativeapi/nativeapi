// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#nullable enable

using System;
using System.Collections.Generic;
using System.Runtime.InteropServices;
using System.Threading;
using CNativeAPI;

namespace NativeAPI;

public enum AudioRecordFormat
{
    AacM4a = 0,
    WavPcm16 = 1,
    OpusOgg = 2,
}

public enum AudioRecorderState
{
    Idle = 0,
    Recording = 1,
    Paused = 2,
    Stopping = 3,
    Error = 4,
}

public struct AudioFileRecordOptions
{
    public string? OutputPath;
    public AudioRecordFormat Format;
    public int SampleRate;
    public int Channels;
    public int BitRate;
    public int MeterIntervalMs;

    public AudioFileRecordOptions(string? outputPath, AudioRecordFormat format, int sampleRate, int channels, int bitRate, int meterIntervalMs)
    {
        OutputPath = outputPath;
        Format = format;
        SampleRate = sampleRate;
        Channels = channels;
        BitRate = bitRate;
        MeterIntervalMs = meterIntervalMs;
    }

    internal static AudioFileRecordOptions FromRaw(in native_audio_file_record_options_t raw)
    {
        return new AudioFileRecordOptions(Marshal.PtrToStringUTF8(raw.output_path), (AudioRecordFormat)raw.format, raw.sample_rate, raw.channels, raw.bit_rate, raw.meter_interval_ms);
    }

    internal native_audio_file_record_options_t ToRaw()
    {
        var raw = new native_audio_file_record_options_t();
        raw.output_path = Marshal.StringToCoTaskMemUTF8(OutputPath);
        raw.format = (int)Format;
        raw.sample_rate = SampleRate;
        raw.channels = Channels;
        raw.bit_rate = BitRate;
        raw.meter_interval_ms = MeterIntervalMs;
        return raw;
    }

    internal static void ReleaseRaw(ref native_audio_file_record_options_t raw)
    {
        Marshal.FreeCoTaskMem(raw.output_path);
        raw.output_path = IntPtr.Zero;
    }
}

public struct AudioStreamRecordOptions
{
    public int SampleRate;
    public int Channels;
    public int FrameDurationMs;
    public int MeterIntervalMs;

    public AudioStreamRecordOptions(int sampleRate, int channels, int frameDurationMs, int meterIntervalMs)
    {
        SampleRate = sampleRate;
        Channels = channels;
        FrameDurationMs = frameDurationMs;
        MeterIntervalMs = meterIntervalMs;
    }

    internal static AudioStreamRecordOptions FromRaw(in native_audio_stream_record_options_t raw)
    {
        return new AudioStreamRecordOptions(raw.sample_rate, raw.channels, raw.frame_duration_ms, raw.meter_interval_ms);
    }

    internal native_audio_stream_record_options_t ToRaw()
    {
        var raw = new native_audio_stream_record_options_t();
        raw.sample_rate = SampleRate;
        raw.channels = Channels;
        raw.frame_duration_ms = FrameDurationMs;
        raw.meter_interval_ms = MeterIntervalMs;
        return raw;
    }
}

/// <summary>One AudioRecorderEvent, in its concrete form.</summary>
public abstract record AudioRecorderEvent
{
    private AudioRecorderEvent() { }

    public sealed record Started : AudioRecorderEvent;
    public sealed record Samples(string? PcmBase64, int SampleRate, int Channels, int FrameCount) : AudioRecorderEvent;
    public sealed record Meter(double PeakDecibels, double RmsDecibels) : AudioRecorderEvent;
    public sealed record Completed(string? FilePath, double Duration) : AudioRecorderEvent;
    public sealed record Cancelled : AudioRecorderEvent;
    public sealed record Failed(string? Message) : AudioRecorderEvent;

    internal static AudioRecorderEvent? FromRaw(in native_audio_recorder_event_t raw)
    {
        switch (raw.type)
        {
            case 0: return new Started();
            case 1: return new Samples(Marshal.PtrToStringUTF8(raw.data.samples.pcm_base64), raw.data.samples.sample_rate, raw.data.samples.channels, raw.data.samples.frame_count);
            case 2: return new Meter(raw.data.meter.peak_decibels, raw.data.meter.rms_decibels);
            case 3: return new Completed(Marshal.PtrToStringUTF8(raw.data.completed.file_path), raw.data.completed.duration);
            case 4: return new Cancelled();
            case 5: return new Failed(Marshal.PtrToStringUTF8(raw.data.failed.message));
            default: return null;
        }
    }
}

/// <summary>Owned handle to a native AudioRecorder.</summary>
public sealed partial class AudioRecorder : IDisposable
{
    private ulong _nativeHandle;
    public ulong NativeHandle => Volatile.Read(ref _nativeHandle);
    private readonly bool _ownsHandle;
    public AudioRecorder(ulong nativeHandle, bool ownsHandle = true) { _nativeHandle = nativeHandle; _ownsHandle = ownsHandle; if (!ownsHandle) GC.SuppressFinalize(this); }
    ~AudioRecorder() => Interop.ReleaseHandle(ref _nativeHandle, _ownsHandle, true, Interop.native_audio_recorder_free);
    public void Dispose() { Interop.ReleaseHandle(ref _nativeHandle, _ownsHandle, false, Interop.native_audio_recorder_free); GC.SuppressFinalize(this); }

    /// <summary>Creates a new AudioRecorder; returns null if the native side failed.</summary>
    public static AudioRecorder? Create() => Interop.WrapOwned(Interop.native_audio_recorder_create(), static __h => new AudioRecorder(__h));

    public static bool IsSupported() => Interop.native_audio_recorder_is_supported();

    public static bool IsFormatSupported(AudioRecordFormat format) => Interop.native_audio_recorder_is_format_supported((int)format);

    public bool StartToFile(AudioFileRecordOptions options)
    {
        native_audio_file_record_options_t rawOptions = default;
        var hasRawOptions = false;
        try
        {
            rawOptions = options.ToRaw();
            hasRawOptions = true;
            var rawResult = Interop.native_audio_recorder_start_to_file(NativeHandle, rawOptions);
            return rawResult;
        }
        finally
        {
            if (hasRawOptions) AudioFileRecordOptions.ReleaseRaw(ref rawOptions);
            GC.KeepAlive(this);
        }
    }

    public bool StartStream(AudioStreamRecordOptions options)
    {
        try
        {
            var rawOptions = options.ToRaw();
            var rawResult = Interop.native_audio_recorder_start_stream(NativeHandle, rawOptions);
            return rawResult;
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public bool Pause() => Interop.WithHandle(this, NativeHandle, __h => Interop.native_audio_recorder_pause(__h));

    public bool Resume() => Interop.WithHandle(this, NativeHandle, __h => Interop.native_audio_recorder_resume(__h));

    public bool Stop() => Interop.WithHandle(this, NativeHandle, __h => Interop.native_audio_recorder_stop(__h));

    public bool Cancel() => Interop.WithHandle(this, NativeHandle, __h => Interop.native_audio_recorder_cancel(__h));

    public AudioRecorderState State => Interop.WithHandle(this, NativeHandle, __h => (AudioRecorderState)Interop.native_audio_recorder_get_state(__h));

    public bool IsActive => Interop.WithHandle(this, NativeHandle, __h => Interop.native_audio_recorder_is_active(__h));

    public double Duration => Interop.WithHandle(this, NativeHandle, __h => Interop.native_audio_recorder_get_duration(__h));

    /// <summary>Registers <paramref name="callback"/> for every AudioRecorderEvent this AudioRecorder emits.</summary>
    /// <remarks>
    /// The delegate is kept alive until the listener is removed or its emitter
    /// destroyed; the core releases it then.
    /// </remarks>
    public ulong AddListener(Action<AudioRecorderEvent> callback)
    {
        AudioRecorderEventNativeCallback native = (evt, userData) =>
        {
            try
            {
                if (evt == IntPtr.Zero)
                {
                    return;
                }
                var value = AudioRecorderEvent.FromRaw(Marshal.PtrToStructure<native_audio_recorder_event_t>(evt));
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
            return Interop.native_audio_recorder_add_listener(NativeHandle, native, CallbackKeeper.Hold(native), CallbackKeeper.Release);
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
            return Interop.native_audio_recorder_remove_listener(NativeHandle, listenerId);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

}

