// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#nullable enable

using System;
using System.Collections.Generic;
using System.Runtime.InteropServices;
using System.Threading;

namespace CNativeAPI;

[StructLayout(LayoutKind.Sequential)]
public struct native_web_auth_result_t
{
    public int status;
    public IntPtr callback_url;
    public IntPtr error_message;
}

[UnmanagedFunctionPointer(CallingConvention.Cdecl)]
public delegate void WebAuthSessionStartCallbackNativeCallback(IntPtr arg0, ulong delivery, IntPtr userData);

public static partial class Interop
{
    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_web_auth_session_is_active(ulong self);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_web_auth_session_is_ephemeral_supported();

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_web_auth_session_is_prefers_ephemeral(ulong self);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_web_auth_session_is_supported();

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_web_auth_session_start(ulong self, WebAuthSessionStartCallbackNativeCallback callback, IntPtr callback_user_data, ReleaseUserDataNativeCallback callback_release_user_data);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern IntPtr native_web_auth_session_get_auth_url(ulong self);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern IntPtr native_web_auth_session_get_callback_https_host(ulong self);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern IntPtr native_web_auth_session_get_callback_https_path(ulong self);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern IntPtr native_web_auth_session_get_callback_scheme(ulong self);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern ulong native_web_auth_session_create([MarshalAs(UnmanagedType.LPUTF8Str)] string? authUrl, [MarshalAs(UnmanagedType.LPUTF8Str)] string? callbackScheme);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern ulong native_web_auth_session_get_parent_window(ulong self);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_web_auth_result_free(ref native_web_auth_result_t value);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_web_auth_session_cancel(ulong self);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_web_auth_session_free(ulong handle);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_web_auth_session_set_callback_https_target(ulong self, [MarshalAs(UnmanagedType.LPUTF8Str)] string? host, [MarshalAs(UnmanagedType.LPUTF8Str)] string? path);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_web_auth_session_set_parent_window(ulong self, ulong window);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_web_auth_session_set_prefers_ephemeral(ulong self, [MarshalAs(UnmanagedType.I1)] bool isEphemeral);
}

