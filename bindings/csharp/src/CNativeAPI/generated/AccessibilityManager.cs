// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#nullable enable

using System;
using System.Collections.Generic;
using System.Runtime.InteropServices;
using System.Threading;

namespace CNativeAPI;

[StructLayout(LayoutKind.Sequential)]
public struct native_accessibility_display_preferences_t
{
    public int increase_contrast;
    public int reduce_transparency;
    public int reduce_motion;
    public byte has_text_scale;
    public double text_scale;
}

[StructLayout(LayoutKind.Sequential)]
public struct native_accessibility_event_t
{
    public int type;
    public DataUnion data;

    [StructLayout(LayoutKind.Explicit)]
    public struct DataUnion
    {
        [FieldOffset(0)] public DisplayPreferencesChangedData display_preferences_changed;
    }

    [StructLayout(LayoutKind.Sequential)]
    public struct DisplayPreferencesChangedData
    {
        public native_accessibility_display_preferences_t preferences;
    }
}

[UnmanagedFunctionPointer(CallingConvention.Cdecl)]
public delegate void AccessibilityEventNativeCallback(IntPtr evt, IntPtr userData);

public static partial class Interop
{
    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_accessibility_manager_announce([MarshalAs(UnmanagedType.LPUTF8Str)] string? message, int priority);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_accessibility_manager_is_announcement_supported();

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_accessibility_manager_is_display_preferences_supported();

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_accessibility_manager_is_enabled();

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_accessibility_manager_open_permission_settings();

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_accessibility_manager_remove_listener(ulong listenerId);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern native_accessibility_display_preferences_t native_accessibility_manager_get_display_preferences();

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern ulong native_accessibility_manager_add_listener(AccessibilityEventNativeCallback callback, IntPtr userData, ReleaseUserDataNativeCallback releaseUserData);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_accessibility_manager_enable();
}

