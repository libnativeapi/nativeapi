// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#nullable enable

using System;
using System.Collections.Generic;
using System.Runtime.InteropServices;
using System.Threading;

namespace CNativeAPI;

[StructLayout(LayoutKind.Sequential)]
public struct native_http_request_options_t
{
    public int method;
    public native_string_map_t headers;
    public long range_start;
    public long range_end;
    public long timeout_ms;
    public long max_response_bytes;
}

[StructLayout(LayoutKind.Sequential)]
public struct native_http_response_t
{
    public long status_code;
    public native_string_map_t headers;
    public native_bytes_t body;
    public long content_length;
    public long bytes_received;
    public int error;
    public IntPtr error_message;
}

[StructLayout(LayoutKind.Sequential)]
public struct native_http_client_event_t
{
    public int type;
    public uint client_id;
    public DataUnion data;

    [StructLayout(LayoutKind.Explicit)]
    public struct DataUnion
    {
        [FieldOffset(0)] public ProgressData progress;
        [FieldOffset(0)] public ResponseData response;
    }

    [StructLayout(LayoutKind.Sequential)]
    public struct ProgressData
    {
        public long bytes_received;
        public long content_length;
    }

    [StructLayout(LayoutKind.Sequential)]
    public struct ResponseData
    {
        public long status_code;
        public native_string_map_t headers;
        public native_bytes_t body;
        public long content_length;
        public long bytes_received;
        public int error;
        public IntPtr error_message;
        public native_http_response_t response;
    }
}

[UnmanagedFunctionPointer(CallingConvention.Cdecl)]
public delegate void HttpClientEventNativeCallback(IntPtr evt, IntPtr userData);

public static partial class Interop
{
    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_http_client_is_active(ulong self);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_http_client_is_supported();

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_http_client_remove_listener(ulong self, ulong listenerId);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_http_client_start(ulong self, [MarshalAs(UnmanagedType.LPUTF8Str)] string? url, native_http_request_options_t options);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern IntPtr native_http_client_get_url(ulong self);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern uint native_http_client_get_id(ulong self);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern ulong native_http_client_add_listener(ulong self, HttpClientEventNativeCallback callback, IntPtr userData, ReleaseUserDataNativeCallback releaseUserData);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern ulong native_http_client_create();

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_http_client_cancel(ulong self);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_http_client_free(ulong handle);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_http_request_options_free(ref native_http_request_options_t value);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_http_response_free(ref native_http_response_t value);
}

