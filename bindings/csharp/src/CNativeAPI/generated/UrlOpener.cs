// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#nullable enable

using System;
using System.Collections.Generic;
using System.Runtime.InteropServices;
using System.Threading;

namespace CNativeAPI;

[StructLayout(LayoutKind.Sequential)]
public struct native_url_open_result_t
{
    public byte success;
    public int error_code;
    public IntPtr error_message;
}

[UnmanagedFunctionPointer(CallingConvention.Cdecl)]
public delegate void UrlOpenerOpenAsyncCallbackNativeCallback(IntPtr arg0, ulong delivery, IntPtr userData);

public static partial class Interop
{
    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_url_opener_can_open([MarshalAs(UnmanagedType.LPUTF8Str)] string? url);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_url_opener_is_supported();

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern native_url_open_result_t native_url_opener_open([MarshalAs(UnmanagedType.LPUTF8Str)] string? url);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_url_open_result_free(ref native_url_open_result_t value);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_url_opener_open_async([MarshalAs(UnmanagedType.LPUTF8Str)] string? url, UrlOpenerOpenAsyncCallbackNativeCallback callback, IntPtr callback_user_data, ReleaseUserDataNativeCallback callback_release_user_data);
}

