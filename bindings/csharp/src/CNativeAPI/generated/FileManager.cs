// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#nullable enable

using System;
using System.Collections.Generic;
using System.Runtime.InteropServices;
using System.Threading;

namespace CNativeAPI;

[StructLayout(LayoutKind.Sequential)]
public struct native_file_read_text_result_t
{
    public int status;
    public IntPtr content;
}

[StructLayout(LayoutKind.Sequential)]
public struct native_disk_space_t
{
    public byte success;
    public ulong total_bytes;
    public ulong used_bytes;
    public ulong available_bytes;
}

[StructLayout(LayoutKind.Sequential)]
public struct native_file_import_result_t
{
    public int status;
    public IntPtr local_path;
    public IntPtr display_name;
    public IntPtr mime_type;
    public long byte_size;
}

[StructLayout(LayoutKind.Sequential)]
public struct native_file_watch_event_t
{
    public int type;
    public uint watch_id;
    public IntPtr path;
}

[UnmanagedFunctionPointer(CallingConvention.Cdecl)]
public delegate void FileManagerExportFileToUriAsyncCallbackNativeCallback([MarshalAs(UnmanagedType.I1)] bool arg0, IntPtr userData);

[UnmanagedFunctionPointer(CallingConvention.Cdecl)]
public delegate void FileManagerImportUriToCacheAsyncCallbackNativeCallback(IntPtr arg0, ulong delivery, IntPtr userData);

[UnmanagedFunctionPointer(CallingConvention.Cdecl)]
public delegate void FileWatchEventNativeCallback(IntPtr evt, IntPtr userData);

public static partial class Interop
{
    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_file_manager_is_directory_watching_supported();

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_file_manager_is_disk_space_supported();

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_file_manager_is_supported();

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_file_manager_is_watching_directory(uint watchId);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_file_manager_move_to_trash([MarshalAs(UnmanagedType.LPUTF8Str)] string? path);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_file_manager_open_path([MarshalAs(UnmanagedType.LPUTF8Str)] string? path);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_file_manager_open_path_with_application([MarshalAs(UnmanagedType.LPUTF8Str)] string? path, [MarshalAs(UnmanagedType.LPUTF8Str)] string? applicationPath);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_file_manager_remove_listener(ulong listenerId);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_file_manager_reveal([MarshalAs(UnmanagedType.LPUTF8Str)] string? path);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_file_manager_unwatch_directory(uint watchId);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_file_manager_write_private_utf8_text_file_atomically([MarshalAs(UnmanagedType.LPUTF8Str)] string? path, [MarshalAs(UnmanagedType.LPUTF8Str)] string? text);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern IntPtr native_file_manager_get_cache_directory();

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern IntPtr native_file_manager_get_documents_directory();

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern IntPtr native_file_manager_get_temp_directory();

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern IntPtr native_file_manager_get_user_config_directory();

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern IntPtr native_file_manager_get_user_state_directory();

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern int native_file_manager_get_path_kind([MarshalAs(UnmanagedType.LPUTF8Str)] string? path);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern native_disk_space_t native_file_manager_get_disk_space_for_path([MarshalAs(UnmanagedType.LPUTF8Str)] string? path);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern native_file_read_text_result_t native_file_manager_read_utf8_text_file([MarshalAs(UnmanagedType.LPUTF8Str)] string? path, CULong maxBytes);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern native_string_list_t native_file_manager_get_disk_mount_points();

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern uint native_file_manager_watch_directory([MarshalAs(UnmanagedType.LPUTF8Str)] string? path);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern ulong native_file_manager_add_listener(FileWatchEventNativeCallback callback, IntPtr userData, ReleaseUserDataNativeCallback releaseUserData);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_file_import_result_free(ref native_file_import_result_t value);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_file_manager_export_file_to_uri_async([MarshalAs(UnmanagedType.LPUTF8Str)] string? sourcePath, [MarshalAs(UnmanagedType.LPUTF8Str)] string? destinationUri, FileManagerExportFileToUriAsyncCallbackNativeCallback callback, IntPtr callback_user_data, ReleaseUserDataNativeCallback callback_release_user_data);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_file_manager_import_uri_to_cache_async([MarshalAs(UnmanagedType.LPUTF8Str)] string? uri, FileManagerImportUriToCacheAsyncCallbackNativeCallback callback, IntPtr callback_user_data, ReleaseUserDataNativeCallback callback_release_user_data);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_file_read_text_result_free(ref native_file_read_text_result_t value);
}

