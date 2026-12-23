// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#nullable enable

using System;
using System.Collections.Generic;
using System.Runtime.InteropServices;
using System.Threading;

namespace CNativeAPI;

[StructLayout(LayoutKind.Sequential)]
public struct native_control_size_list_t
{
    public IntPtr values;
    public CLong count;
}

[StructLayout(LayoutKind.Sequential)]
public struct native_system_font_info_t
{
    public IntPtr family_name;
    public double size;
    public int weight;
    public byte italic;
}

[StructLayout(LayoutKind.Sequential)]
public struct native_control_sizing_metrics_t
{
    public int control_size;
    public byte is_native_tier;
    public double font_size;
    public double standard_height;
    public double min_height;
}

[StructLayout(LayoutKind.Sequential)]
public struct native_system_typography_snapshot_t
{
    public byte valid;
    public native_system_font_info_t body_font;
    public native_system_font_info_t label_font;
    public native_system_font_info_t monospace_font;
    public double text_scale_factor;
    public double display_scale_factor;
}

[StructLayout(LayoutKind.Sequential)]
public struct native_system_typography_event_t
{
    public int type;
    public DataUnion data;

    [StructLayout(LayoutKind.Explicit)]
    public struct DataUnion
    {
        [FieldOffset(0)] public ChangedData changed;
    }

    [StructLayout(LayoutKind.Sequential)]
    public struct ChangedData
    {
        public native_system_typography_snapshot_t snapshot;
    }
}

[UnmanagedFunctionPointer(CallingConvention.Cdecl)]
public delegate void SystemTypographyEventNativeCallback(IntPtr evt, IntPtr userData);

public static partial class Interop
{
    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_system_typography_is_supported();

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_system_typography_refresh();

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_system_typography_remove_listener(ulong listenerId);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern native_control_size_list_t native_system_typography_get_supported_control_sizes();

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern native_control_sizing_metrics_t native_system_typography_get_control_sizing(int size);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern native_system_font_info_t native_system_typography_get_body_font();

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern native_system_typography_snapshot_t native_system_typography_get_snapshot();

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern ulong native_system_typography_add_listener(SystemTypographyEventNativeCallback callback, IntPtr userData, ReleaseUserDataNativeCallback releaseUserData);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_control_size_list_free(ref native_control_size_list_t list);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_system_font_info_free(ref native_system_font_info_t value);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_system_typography_snapshot_free(ref native_system_typography_snapshot_t value);
}

