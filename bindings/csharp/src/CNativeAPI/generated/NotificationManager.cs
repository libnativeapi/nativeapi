// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#nullable enable

using System;
using System.Collections.Generic;
using System.Runtime.InteropServices;
using System.Threading;

namespace CNativeAPI;

[StructLayout(LayoutKind.Sequential)]
public struct native_notification_permission_options_t
{
    public byte allow_alert;
    public byte allow_sound;
    public byte allow_badge;
    public byte allow_provisional;
}

[StructLayout(LayoutKind.Sequential)]
public struct native_notification_permission_result_t
{
    public int status;
}

[StructLayout(LayoutKind.Sequential)]
public struct native_notification_channel_t
{
    public IntPtr id;
    public IntPtr name;
    public IntPtr description;
    public int importance;
    public byte enable_sound;
    public byte enable_vibration;
    public byte show_badge;
}

[StructLayout(LayoutKind.Sequential)]
public struct native_notification_request_t
{
    public IntPtr tag;
    public IntPtr title;
    public IntPtr subtitle;
    public IntPtr body;
    public IntPtr channel_id;
    public IntPtr payload;
    public native_string_list_t actions;
    public byte is_silent;
    public int badge_number;
    public long delay_ms;
}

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
        public IntPtr tag;
        public int action_index;
        public IntPtr payload;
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

[UnmanagedFunctionPointer(CallingConvention.Cdecl)]
public delegate void NotificationManagerGetPermissionStatusAsyncCallbackNativeCallback(IntPtr arg0, ulong delivery, IntPtr userData);

[UnmanagedFunctionPointer(CallingConvention.Cdecl)]
public delegate void NotificationManagerPostAsyncCallbackNativeCallback([MarshalAs(UnmanagedType.I1)] bool arg0, IntPtr userData);

[UnmanagedFunctionPointer(CallingConvention.Cdecl)]
public delegate void NotificationManagerRequestPermissionAsyncCallbackNativeCallback(IntPtr arg0, ulong delivery, IntPtr userData);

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
    public static extern bool native_notification_manager_register_channel(native_notification_channel_t channel);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_notification_manager_remove([MarshalAs(UnmanagedType.LPUTF8Str)] string? tag);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_notification_manager_remove_all();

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
    public static extern void native_notification_channel_free(ref native_notification_channel_t value);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_notification_manager_get_permission_status_async(NotificationManagerGetPermissionStatusAsyncCallbackNativeCallback callback, IntPtr callback_user_data, ReleaseUserDataNativeCallback callback_release_user_data);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_notification_manager_post_async(native_notification_request_t request, NotificationManagerPostAsyncCallbackNativeCallback callback, IntPtr callback_user_data, ReleaseUserDataNativeCallback callback_release_user_data);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_notification_manager_request_permission_async(native_notification_permission_options_t options, NotificationManagerRequestPermissionAsyncCallbackNativeCallback callback, IntPtr callback_user_data, ReleaseUserDataNativeCallback callback_release_user_data);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_notification_manager_shutdown();

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_notification_request_free(ref native_notification_request_t value);
}

