// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#nullable enable

using System;
using System.Collections.Generic;
using System.Runtime.InteropServices;
using System.Threading;

namespace CNativeAPI;

[StructLayout(LayoutKind.Sequential)]
public struct native_share_content_t
{
    public IntPtr text;
    public IntPtr url;
    public IntPtr title;
    public ulong image;
    public native_string_list_t file_paths;
    public IntPtr mime_type;
    public ulong parent_window;
}

[StructLayout(LayoutKind.Sequential)]
public struct native_share_result_t
{
    public int status;
    public IntPtr chosen_target;
    public IntPtr error_message;
}

[UnmanagedFunctionPointer(CallingConvention.Cdecl)]
public delegate void ShareManagerShareAnchoredCallbackNativeCallback(IntPtr arg0, ulong delivery, IntPtr userData);

[UnmanagedFunctionPointer(CallingConvention.Cdecl)]
public delegate void ShareManagerShareCallbackNativeCallback(IntPtr arg0, ulong delivery, IntPtr userData);

public static partial class Interop
{
    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_share_manager_is_supported();

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_share_content_free(ref native_share_content_t value);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_share_manager_share(native_share_content_t content, ShareManagerShareCallbackNativeCallback callback, IntPtr callback_user_data, ReleaseUserDataNativeCallback callback_release_user_data);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_share_manager_share_anchored(native_share_content_t content, native_rectangle_t anchorRect, ShareManagerShareAnchoredCallbackNativeCallback callback, IntPtr callback_user_data, ReleaseUserDataNativeCallback callback_release_user_data);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_share_result_free(ref native_share_result_t value);
}

