// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#nullable enable

using System;
using System.Collections.Generic;
using System.Runtime.InteropServices;
using System.Threading;

namespace CNativeAPI;

[StructLayout(LayoutKind.Sequential)]
public struct native_power_event_t
{
    public int type;
    public DataUnion data;

    [StructLayout(LayoutKind.Explicit)]
    public struct DataUnion
    {
        [FieldOffset(0)] public BatteryChangedData battery_changed;
        [FieldOffset(0)] public SaveModeChangedData save_mode_changed;
        [FieldOffset(0)] public ThermalStateChangedData thermal_state_changed;
    }

    [StructLayout(LayoutKind.Sequential)]
    public struct BatteryChangedData
    {
        public int battery_level;
        public int battery_state;
    }

    [StructLayout(LayoutKind.Sequential)]
    public struct SaveModeChangedData
    {
        public byte is_power_save_mode;
    }

    [StructLayout(LayoutKind.Sequential)]
    public struct ThermalStateChangedData
    {
        public int thermal_state;
    }
}

[UnmanagedFunctionPointer(CallingConvention.Cdecl)]
public delegate void PowerEventNativeCallback(IntPtr evt, IntPtr userData);

public static partial class Interop
{
    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_power_monitor_is_power_save_mode();

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_power_monitor_is_supported();

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_power_monitor_remove_listener(ulong listenerId);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern int native_power_monitor_get_battery_level();

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern int native_power_monitor_get_battery_state();

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern int native_power_monitor_get_thermal_state();

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern ulong native_power_monitor_add_listener(PowerEventNativeCallback callback, IntPtr userData, ReleaseUserDataNativeCallback releaseUserData);
}

