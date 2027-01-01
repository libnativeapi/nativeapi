// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#nullable enable

using System;
using System.Collections.Generic;
using System.Runtime.InteropServices;
using System.Threading;

namespace CNativeAPI;

[StructLayout(LayoutKind.Sequential)]
public struct native_now_playing_metadata_t
{
    public IntPtr title;
    public IntPtr artist;
    public IntPtr album;
    public double duration_seconds;
    public double elapsed_seconds;
    public double playback_rate;
    public ulong artwork;
}

[StructLayout(LayoutKind.Sequential)]
public struct native_media_session_event_t
{
    public int type;
    public DataUnion data;

    [StructLayout(LayoutKind.Explicit)]
    public struct DataUnion
    {
        [FieldOffset(0)] public MediaRemoteCommandData media_remote_command;
    }

    [StructLayout(LayoutKind.Sequential)]
    public struct MediaRemoteCommandData
    {
        public int command;
        public double seek_position_seconds;
    }
}

[UnmanagedFunctionPointer(CallingConvention.Cdecl)]
public delegate void MediaSessionEventNativeCallback(IntPtr evt, IntPtr userData);

public static partial class Interop
{
    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_media_session_is_active();

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_media_session_is_command_enabled(int command);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_media_session_is_supported();

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_media_session_remove_listener(ulong listenerId);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_media_session_set_active([MarshalAs(UnmanagedType.I1)] bool isActive);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern int native_media_session_get_playback_state();

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern ulong native_media_session_add_listener(MediaSessionEventNativeCallback callback, IntPtr userData, ReleaseUserDataNativeCallback releaseUserData);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_media_session_clear();

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_media_session_set_command_enabled(int command, [MarshalAs(UnmanagedType.I1)] bool isEnabled);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_media_session_set_metadata(native_now_playing_metadata_t metadata);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_media_session_set_playback_state(int state);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_now_playing_metadata_free(ref native_now_playing_metadata_t value);
}

