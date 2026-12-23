// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#nullable enable

using System;
using System.Collections.Generic;
using System.Runtime.InteropServices;
using System.Threading;

namespace CNativeAPI;

[StructLayout(LayoutKind.Sequential)]
public struct native_font_family_info_t
{
    public IntPtr name;
    public IntPtr display_name;
    public byte is_monospace;
    public byte is_available;
}

[StructLayout(LayoutKind.Sequential)]
public struct native_font_manager_event_t
{
    public int type;
    public DataUnion data;

    [StructLayout(LayoutKind.Explicit)]
    public struct DataUnion
    {
        [FieldOffset(0)] public FontListChangedData font_list_changed;
    }

    [StructLayout(LayoutKind.Sequential)]
    public struct FontListChangedData
    {
        public native_string_list_t added_families;
        public native_string_list_t removed_families;
    }
}

[UnmanagedFunctionPointer(CallingConvention.Cdecl)]
public delegate void FontManagerEventNativeCallback(IntPtr evt, IntPtr userData);

public static partial class Interop
{
    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_font_manager_has_family([MarshalAs(UnmanagedType.LPUTF8Str)] string? familyName);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_font_manager_is_supported();

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_font_manager_refresh();

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_font_manager_remove_listener(ulong listenerId);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern native_font_family_info_t native_font_manager_get_family_info([MarshalAs(UnmanagedType.LPUTF8Str)] string? familyName);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern native_string_list_t native_font_manager_get_families();

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern native_string_map_t native_font_manager_get_family_display_names();

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern ulong native_font_manager_add_listener(FontManagerEventNativeCallback callback, IntPtr userData, ReleaseUserDataNativeCallback releaseUserData);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_font_family_info_free(ref native_font_family_info_t value);
}

