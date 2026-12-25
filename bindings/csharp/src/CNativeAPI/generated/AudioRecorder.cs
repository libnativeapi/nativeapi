// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#nullable enable

using System;
using System.Collections.Generic;
using System.Runtime.InteropServices;
using System.Threading;

namespace CNativeAPI;

[StructLayout(LayoutKind.Sequential)]
public struct native_audio_file_record_options_t
{
    public IntPtr output_path;
    public int format;
    public int sample_rate;
    public int channels;
    public int bit_rate;
    public int meter_interval_ms;
}

[StructLayout(LayoutKind.Sequential)]
public struct native_audio_stream_record_options_t
{
    public int sample_rate;
    public int channels;
    public int frame_duration_ms;
    public int meter_interval_ms;
}

[StructLayout(LayoutKind.Sequential)]
public struct native_audio_recorder_event_t
{
    public int type;
    public DataUnion data;

    [StructLayout(LayoutKind.Explicit)]
    public struct DataUnion
    {
        [FieldOffset(0)] public SamplesData samples;
        [FieldOffset(0)] public MeterData meter;
        [FieldOffset(0)] public CompletedData completed;
        [FieldOffset(0)] public FailedData failed;
    }

    [StructLayout(LayoutKind.Sequential)]
    public struct SamplesData
    {
        public IntPtr pcm_base64;
        public int sample_rate;
        public int channels;
        public int frame_count;
    }

    [StructLayout(LayoutKind.Sequential)]
    public struct MeterData
    {
        public double peak_decibels;
        public double rms_decibels;
    }

    [StructLayout(LayoutKind.Sequential)]
    public struct CompletedData
    {
        public IntPtr file_path;
        public double duration;
    }

    [StructLayout(LayoutKind.Sequential)]
    public struct FailedData
    {
        public IntPtr message;
    }
}

[UnmanagedFunctionPointer(CallingConvention.Cdecl)]
public delegate void AudioRecorderEventNativeCallback(IntPtr evt, IntPtr userData);

public static partial class Interop
{
    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_audio_recorder_cancel(ulong self);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_audio_recorder_is_active(ulong self);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_audio_recorder_is_format_supported(int format);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_audio_recorder_is_supported();

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_audio_recorder_pause(ulong self);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_audio_recorder_remove_listener(ulong self, ulong listenerId);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_audio_recorder_resume(ulong self);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_audio_recorder_start_stream(ulong self, native_audio_stream_record_options_t options);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_audio_recorder_start_to_file(ulong self, native_audio_file_record_options_t options);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_audio_recorder_stop(ulong self);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern double native_audio_recorder_get_duration(ulong self);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern int native_audio_recorder_get_state(ulong self);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern ulong native_audio_recorder_add_listener(ulong self, AudioRecorderEventNativeCallback callback, IntPtr userData, ReleaseUserDataNativeCallback releaseUserData);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern ulong native_audio_recorder_create();

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_audio_file_record_options_free(ref native_audio_file_record_options_t value);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_audio_recorder_free(ulong handle);
}

