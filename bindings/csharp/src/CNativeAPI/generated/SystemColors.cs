// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#nullable enable

using System;
using System.Collections.Generic;
using System.Runtime.InteropServices;
using System.Threading;

namespace CNativeAPI;

[StructLayout(LayoutKind.Sequential)]
public struct native_system_color_entry_t
{
    public byte available;
    public native_color_t color;
    public int source;
}

[StructLayout(LayoutKind.Sequential)]
public struct native_system_colors_snapshot_t
{
    public byte valid;
    public uint window_id;
    public int backend;
    public int color_space;
    public int effective_brightness;
    public byte high_contrast;
    public byte window_active;
    public byte per_window_appearance_supported;
    public native_system_color_entry_t primary_text;
    public native_system_color_entry_t secondary_text;
    public native_system_color_entry_t disabled_text;
    public native_system_color_entry_t window_background;
    public native_system_color_entry_t control_background;
    public native_system_color_entry_t separator;
    public native_system_color_entry_t accent;
    public native_system_color_entry_t selected_background;
    public native_system_color_entry_t selected_text;
    public native_system_color_entry_t unfocused_selected_background;
    public native_system_color_entry_t unfocused_selected_text;
    public native_system_color_entry_t focus_ring;
}

[StructLayout(LayoutKind.Sequential)]
public struct native_system_colors_event_t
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
        public uint window_id;
        public int change_reason;
        public native_system_colors_snapshot_t snapshot;
    }
}

[UnmanagedFunctionPointer(CallingConvention.Cdecl)]
public delegate void SystemColorsEventNativeCallback(IntPtr evt, IntPtr userData);

public static partial class Interop
{
    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_system_colors_is_backend_supported(int backend);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_system_colors_is_observing_window(uint windowId);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_system_colors_is_per_window_appearance_supported(int backend);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_system_colors_is_supported();

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_system_colors_observe_window(ulong window, int backend);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_system_colors_refresh();

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_system_colors_refresh_window(ulong window, int backend);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_system_colors_remove_listener(ulong listenerId);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_system_colors_unobserve_window(uint windowId);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern native_system_color_entry_t native_system_colors_get_system_color(int role, int backend);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern native_system_color_entry_t native_system_colors_get_window_color(ulong window, int role, int backend);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern native_system_colors_snapshot_t native_system_colors_get_system_snapshot(int backend);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern native_system_colors_snapshot_t native_system_colors_get_window_snapshot(ulong window, int backend);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern ulong native_system_colors_add_listener(SystemColorsEventNativeCallback callback, IntPtr userData, ReleaseUserDataNativeCallback releaseUserData);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_system_color_entry_free(ref native_system_color_entry_t value);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_system_colors_snapshot_free(ref native_system_colors_snapshot_t value);
}

