// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#nullable enable

using System;
using System.Collections.Generic;
using System.Runtime.InteropServices;
using System.Threading;

namespace CNativeAPI;

[StructLayout(LayoutKind.Sequential)]
public struct native_notification_event_t
{
    public int type;
    public DataUnion data;

    [StructLayout(LayoutKind.Explicit)]
    public struct DataUnion
    {
        [FieldOffset(0)] public ActivatedData activated;
        [FieldOffset(0)] public ShownData shown;
        [FieldOffset(0)] public ClosedData closed;
        [FieldOffset(0)] public FailedData failed;
    }

    [StructLayout(LayoutKind.Sequential)]
    public struct ActivatedData
    {
        public IntPtr argument;
    }

    [StructLayout(LayoutKind.Sequential)]
    public struct ShownData
    {
        public IntPtr tag;
    }

    [StructLayout(LayoutKind.Sequential)]
    public struct ClosedData
    {
        public IntPtr tag;
        public int reason;
    }

    [StructLayout(LayoutKind.Sequential)]
    public struct FailedData
    {
        public IntPtr tag;
        public IntPtr message;
    }
}

[UnmanagedFunctionPointer(CallingConvention.Cdecl)]
public delegate void NotificationEventNativeCallback(IntPtr evt, IntPtr userData);

public static partial class Interop
{
    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_notification_manager_initialize();

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_notification_manager_initialize_for_app([MarshalAs(UnmanagedType.LPUTF8Str)] string? appName, int shortcutPolicy);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_notification_manager_is_supported();

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_notification_manager_remove([MarshalAs(UnmanagedType.LPUTF8Str)] string? tag);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_notification_manager_remove_listener(ulong listenerId);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_notification_manager_show([MarshalAs(UnmanagedType.LPUTF8Str)] string? title, [MarshalAs(UnmanagedType.LPUTF8Str)] string? message, [MarshalAs(UnmanagedType.LPUTF8Str)] string? tag, [MarshalAs(UnmanagedType.LPUTF8Str)] string? buttonLabel);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_notification_manager_show_local([MarshalAs(UnmanagedType.LPUTF8Str)] string? tag, [MarshalAs(UnmanagedType.LPUTF8Str)] string? title, [MarshalAs(UnmanagedType.LPUTF8Str)] string? subtitle, [MarshalAs(UnmanagedType.LPUTF8Str)] string? message, [MarshalAs(UnmanagedType.I1)] bool isSilent, native_string_list_t actions);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern IntPtr native_notification_manager_get_last_error();

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern ulong native_notification_manager_add_listener(NotificationEventNativeCallback callback, IntPtr userData, ReleaseUserDataNativeCallback releaseUserData);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_notification_manager_shutdown();
}

