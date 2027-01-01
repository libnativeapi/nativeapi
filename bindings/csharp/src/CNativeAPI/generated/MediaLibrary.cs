// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#nullable enable

using System;
using System.Collections.Generic;
using System.Runtime.InteropServices;
using System.Threading;

namespace CNativeAPI;

[StructLayout(LayoutKind.Sequential)]
public struct native_media_save_result_t
{
    public int status;
    public IntPtr asset_uri;
    public IntPtr error_message;
}

[UnmanagedFunctionPointer(CallingConvention.Cdecl)]
public delegate void MediaLibrarySaveImageCallbackNativeCallback(IntPtr arg0, ulong delivery, IntPtr userData);

[UnmanagedFunctionPointer(CallingConvention.Cdecl)]
public delegate void MediaLibrarySaveImageFileCallbackNativeCallback(IntPtr arg0, ulong delivery, IntPtr userData);

[UnmanagedFunctionPointer(CallingConvention.Cdecl)]
public delegate void MediaLibrarySaveVideoFileCallbackNativeCallback(IntPtr arg0, ulong delivery, IntPtr userData);

public static partial class Interop
{
    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_media_library_is_supported();

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_media_library_save_image(ulong image, [MarshalAs(UnmanagedType.LPUTF8Str)] string? albumName, MediaLibrarySaveImageCallbackNativeCallback callback, IntPtr callback_user_data, ReleaseUserDataNativeCallback callback_release_user_data);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_media_library_save_image_file([MarshalAs(UnmanagedType.LPUTF8Str)] string? filePath, [MarshalAs(UnmanagedType.LPUTF8Str)] string? albumName, MediaLibrarySaveImageFileCallbackNativeCallback callback, IntPtr callback_user_data, ReleaseUserDataNativeCallback callback_release_user_data);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_media_library_save_video_file([MarshalAs(UnmanagedType.LPUTF8Str)] string? filePath, [MarshalAs(UnmanagedType.LPUTF8Str)] string? albumName, MediaLibrarySaveVideoFileCallbackNativeCallback callback, IntPtr callback_user_data, ReleaseUserDataNativeCallback callback_release_user_data);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_media_save_result_free(ref native_media_save_result_t value);
}

