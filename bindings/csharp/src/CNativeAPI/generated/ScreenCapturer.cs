// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#nullable enable

using System;
using System.Collections.Generic;
using System.Runtime.InteropServices;
using System.Threading;

namespace CNativeAPI;

[StructLayout(LayoutKind.Sequential)]
public struct native_view_capture_options_t
{
    public int method;
    public ulong window_source;
    public byte clip_to_ancestors;
    public byte preserve_transparency;
    public byte include_cursor;
    public byte region_enabled;
    public native_rectangle_t region;
}

[StructLayout(LayoutKind.Sequential)]
public struct native_view_capture_result_t
{
    public int status;
    public int method;
    public int view_backend;
    public ulong image;
    public native_size_t pixel_size;
    public double scale_factor;
    public int pixel_format;
    public int color_space;
    public int occlusion_behavior;
    public native_rectangle_t logical_bounds;
    public native_rectangle_t pixel_bounds;
    public byte preserves_transparency;
    public IntPtr error_message;
}

[StructLayout(LayoutKind.Sequential)]
public struct native_capture_source_selection_options_t
{
    public byte allow_displays;
    public byte allow_windows;
    public ulong parent_window;
}

[StructLayout(LayoutKind.Sequential)]
public struct native_screen_capture_options_t
{
    public byte include_cursor;
    public byte exclude_own_windows;
    public byte crop_enabled;
    public native_rectangle_t crop;
}

[UnmanagedFunctionPointer(CallingConvention.Cdecl)]
public delegate void ScreenCapturerCaptureCallbackNativeCallback([MarshalAs(UnmanagedType.I1)] bool arg0, ulong arg1, ulong delivery, IntPtr userData);

[UnmanagedFunctionPointer(CallingConvention.Cdecl)]
public delegate void ScreenCapturerCaptureViewCallbackNativeCallback(IntPtr arg0, ulong delivery, IntPtr userData);

[UnmanagedFunctionPointer(CallingConvention.Cdecl)]
public delegate void ScreenCapturerSelectSourceCallbackNativeCallback([MarshalAs(UnmanagedType.I1)] bool arg0, ulong arg1, ulong delivery, IntPtr userData);

public static partial class Interop
{
    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_screen_capturer_cancel_view_capture(ulong requestId);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_screen_capturer_has_permission();

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_screen_capturer_is_direct_capture_supported(int type);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_screen_capturer_is_source_selection_supported();

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_screen_capturer_is_supported();

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_screen_capturer_is_view_capture_pending(ulong requestId);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_screen_capturer_is_view_capture_supported(int method);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_screen_capturer_is_view_capture_supported_for_backend(int backend, int method);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_screen_capturer_open_permission_settings();

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_screen_capturer_request_permission();

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern ulong native_screen_capturer_capture_view(ulong view, native_view_capture_options_t options, ScreenCapturerCaptureViewCallbackNativeCallback callback, IntPtr callback_user_data, ReleaseUserDataNativeCallback callback_release_user_data);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_capture_source_selection_options_free(ref native_capture_source_selection_options_t value);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_screen_capture_options_free(ref native_screen_capture_options_t value);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_screen_capturer_capture(ulong source, native_screen_capture_options_t options, ScreenCapturerCaptureCallbackNativeCallback callback, IntPtr callback_user_data, ReleaseUserDataNativeCallback callback_release_user_data);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_screen_capturer_select_source(native_capture_source_selection_options_t options, ScreenCapturerSelectSourceCallbackNativeCallback callback, IntPtr callback_user_data, ReleaseUserDataNativeCallback callback_release_user_data);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_view_capture_options_free(ref native_view_capture_options_t value);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_view_capture_result_free(ref native_view_capture_result_t value);
}

