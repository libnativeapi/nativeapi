// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#nullable enable

using System;
using System.Collections.Generic;
using System.Runtime.InteropServices;
using System.Threading;

namespace CNativeAPI;

[StructLayout(LayoutKind.Sequential)]
public struct native_network_transport_list_t
{
    public IntPtr values;
    public CLong count;
}

[StructLayout(LayoutKind.Sequential)]
public struct native_network_state_t
{
    public int connectivity;
    public int primary_transport;
    public int cellular_generation;
    public byte is_online;
    public byte is_metered;
    public byte is_constrained;
    public byte is_vpn_active;
}

[StructLayout(LayoutKind.Sequential)]
public struct native_network_event_t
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
        public native_network_state_t state;
    }
}

[UnmanagedFunctionPointer(CallingConvention.Cdecl)]
public delegate void NetworkEventNativeCallback(IntPtr evt, IntPtr userData);

public static partial class Interop
{
    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_network_monitor_is_constrained();

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_network_monitor_is_metered();

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_network_monitor_is_online();

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_network_monitor_is_supported();

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_network_monitor_remove_listener(ulong listenerId);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern native_network_state_t native_network_monitor_get_state();

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern native_network_transport_list_t native_network_monitor_get_active_transports();

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern ulong native_network_monitor_add_listener(NetworkEventNativeCallback callback, IntPtr userData, ReleaseUserDataNativeCallback releaseUserData);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_network_transport_list_free(ref native_network_transport_list_t list);
}

