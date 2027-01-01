// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#nullable enable

using System;
using System.Collections.Generic;
using System.Runtime.InteropServices;
using System.Threading;

namespace CNativeAPI;

[StructLayout(LayoutKind.Sequential)]
public struct native_audio_session_event_t
{
    public int type;
    public DataUnion data;

    [StructLayout(LayoutKind.Explicit)]
    public struct DataUnion
    {
        [FieldOffset(0)] public InterruptedData interrupted;
        [FieldOffset(0)] public RouteChangedData route_changed;
    }

    [StructLayout(LayoutKind.Sequential)]
    public struct InterruptedData
    {
        public int interruption_type;
        public byte should_resume;
    }

    [StructLayout(LayoutKind.Sequential)]
    public struct RouteChangedData
    {
        public int reason;
        public int current_route;
    }
}

[UnmanagedFunctionPointer(CallingConvention.Cdecl)]
public delegate void AudioSessionEventNativeCallback(IntPtr evt, IntPtr userData);

public static partial class Interop
{
    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_audio_session_configure(int category, [MarshalAs(UnmanagedType.I1)] bool duckOthers);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_audio_session_is_active();

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_audio_session_is_speakerphone_on();

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_audio_session_is_supported();

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_audio_session_remove_listener(ulong listenerId);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_audio_session_set_active([MarshalAs(UnmanagedType.I1)] bool isActive);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_audio_session_set_speakerphone_on([MarshalAs(UnmanagedType.I1)] bool isSpeakerphoneOn);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern int native_audio_session_get_category();

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern int native_audio_session_get_current_route();

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern ulong native_audio_session_add_listener(AudioSessionEventNativeCallback callback, IntPtr userData, ReleaseUserDataNativeCallback releaseUserData);
}

