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
public struct native_font_match_options_t
{
    public IntPtr font_family;
    public double font_size;
    public int font_weight;
    public byte italic;
    public IntPtr sample_text;
}

[StructLayout(LayoutKind.Sequential)]
public struct native_font_match_result_t
{
    public int status;
    public byte is_available;
    public IntPtr backend;
    public IntPtr requested_family;
    public IntPtr resolved_family;
    public IntPtr resolved_face;
    public IntPtr postscript_name;
    public double font_size;
    public int requested_weight;
    public int resolved_weight;
    public byte requested_italic;
    public byte resolved_italic;
    public byte is_variable_font;
    public byte is_synthetic_bold;
    public byte is_synthetic_italic;
    public byte is_family_fallback;
    public byte is_weight_approximated;
    public byte is_glyph_fallback;
    public byte is_fallback;
    public int fallback_granularity;
    public native_string_list_t glyph_fallback_families;
}

[StructLayout(LayoutKind.Sequential)]
public struct native_font_face_info_t
{
    public byte is_available;
    public IntPtr family_name;
    public IntPtr face_name;
    public IntPtr postscript_name;
    public int weight;
    public byte italic;
    public byte is_variable;
    public int min_weight;
    public int max_weight;
}

[StructLayout(LayoutKind.Sequential)]
public struct native_font_family_capabilities_t
{
    public byte is_available;
    public IntPtr backend;
    public IntPtr requested_family;
    public IntPtr resolved_family;
    public int weight_matching_mode;
    public byte is_variable_weight;
    public int min_weight;
    public int max_weight;
    public byte supports_italic;
    public int fallback_granularity;
    public CULong face_count;
    public native_string_list_t face_names;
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
    public static extern bool native_font_manager_is_font_matching_supported();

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
    public static extern native_font_face_info_t native_font_manager_get_family_face_at([MarshalAs(UnmanagedType.LPUTF8Str)] string? familyName, CULong index);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern native_font_family_capabilities_t native_font_manager_get_family_capabilities([MarshalAs(UnmanagedType.LPUTF8Str)] string? familyName);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern native_font_family_info_t native_font_manager_get_family_info([MarshalAs(UnmanagedType.LPUTF8Str)] string? familyName);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern native_font_match_result_t native_font_manager_resolve_font(native_font_match_options_t options);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern native_string_list_t native_font_manager_get_families();

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern native_string_map_t native_font_manager_get_family_display_names();

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern ulong native_font_manager_add_listener(FontManagerEventNativeCallback callback, IntPtr userData, ReleaseUserDataNativeCallback releaseUserData);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_font_face_info_free(ref native_font_face_info_t value);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_font_family_capabilities_free(ref native_font_family_capabilities_t value);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_font_family_info_free(ref native_font_family_info_t value);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_font_match_options_free(ref native_font_match_options_t value);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_font_match_result_free(ref native_font_match_result_t value);
}

