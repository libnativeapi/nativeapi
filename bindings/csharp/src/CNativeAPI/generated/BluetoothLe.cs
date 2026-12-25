// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#nullable enable

using System;
using System.Collections.Generic;
using System.Runtime.InteropServices;
using System.Threading;

namespace CNativeAPI;

[StructLayout(LayoutKind.Sequential)]
public struct native_ble_peripheral_event_t
{
    public int type;
    public DataUnion data;

    [StructLayout(LayoutKind.Explicit)]
    public struct DataUnion
    {
        [FieldOffset(0)] public BleConnectionStateChangedData ble_connection_state_changed;
        [FieldOffset(0)] public BleCharacteristicChangedData ble_characteristic_changed;
    }

    [StructLayout(LayoutKind.Sequential)]
    public struct BleConnectionStateChangedData
    {
        public int state;
    }

    [StructLayout(LayoutKind.Sequential)]
    public struct BleCharacteristicChangedData
    {
        public IntPtr service_uuid;
        public IntPtr characteristic_uuid;
        public IntPtr value_base64;
    }
}

[StructLayout(LayoutKind.Sequential)]
public struct native_ble_event_t
{
    public int type;
    public DataUnion data;

    [StructLayout(LayoutKind.Explicit)]
    public struct DataUnion
    {
        [FieldOffset(0)] public StateChangedData state_changed;
        [FieldOffset(0)] public PeripheralDiscoveredData peripheral_discovered;
    }

    [StructLayout(LayoutKind.Sequential)]
    public struct StateChangedData
    {
        public int state;
    }

    [StructLayout(LayoutKind.Sequential)]
    public struct PeripheralDiscoveredData
    {
        public ulong peripheral;
        public int rssi;
        public native_string_list_t service_uuids;
    }
}

[StructLayout(LayoutKind.Sequential)]
public struct native_ble_peripheral_list_t
{
    public IntPtr ble_peripherals;
    public CLong count;
}

[UnmanagedFunctionPointer(CallingConvention.Cdecl)]
public delegate void BleEventNativeCallback(IntPtr evt, IntPtr userData);

[UnmanagedFunctionPointer(CallingConvention.Cdecl)]
public delegate void BlePeripheralConnectCallbackNativeCallback([MarshalAs(UnmanagedType.I1)] bool arg0, IntPtr userData);

[UnmanagedFunctionPointer(CallingConvention.Cdecl)]
public delegate void BlePeripheralDiscoverCharacteristicsCallbackNativeCallback([MarshalAs(UnmanagedType.I1)] bool arg0, IntPtr arg1, ulong delivery, IntPtr userData);

[UnmanagedFunctionPointer(CallingConvention.Cdecl)]
public delegate void BlePeripheralDiscoverServicesCallbackNativeCallback([MarshalAs(UnmanagedType.I1)] bool arg0, IntPtr arg1, ulong delivery, IntPtr userData);

[UnmanagedFunctionPointer(CallingConvention.Cdecl)]
public delegate void BlePeripheralEventNativeCallback(IntPtr evt, IntPtr userData);

[UnmanagedFunctionPointer(CallingConvention.Cdecl)]
public delegate void BlePeripheralReadCharacteristicBase64CallbackNativeCallback([MarshalAs(UnmanagedType.I1)] bool arg0, IntPtr arg1, ulong delivery, IntPtr userData);

[UnmanagedFunctionPointer(CallingConvention.Cdecl)]
public delegate void BlePeripheralSetCharacteristicNotificationCallbackNativeCallback([MarshalAs(UnmanagedType.I1)] bool arg0, IntPtr userData);

[UnmanagedFunctionPointer(CallingConvention.Cdecl)]
public delegate void BlePeripheralWriteCharacteristicBase64CallbackNativeCallback([MarshalAs(UnmanagedType.I1)] bool arg0, IntPtr userData);

public static partial class Interop
{
    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_ble_central_manager_is_scanning();

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_ble_central_manager_is_supported();

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_ble_central_manager_remove_listener(ulong listenerId);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_ble_central_manager_start_scan(native_string_list_t serviceUuids);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_ble_peripheral_remove_listener(ulong self, ulong listenerId);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern IntPtr native_ble_peripheral_get_identifier(ulong self);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern IntPtr native_ble_peripheral_get_name(ulong self);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern int native_ble_central_manager_get_state();

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern int native_ble_peripheral_get_connection_state(ulong self);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern int native_ble_peripheral_get_mtu(ulong self);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern int native_ble_peripheral_get_rssi(ulong self);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern native_ble_peripheral_list_t native_ble_central_manager_get_connected_peripherals();

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern ulong native_ble_central_manager_add_listener(BleEventNativeCallback callback, IntPtr userData, ReleaseUserDataNativeCallback releaseUserData);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern ulong native_ble_central_manager_get_peripheral([MarshalAs(UnmanagedType.LPUTF8Str)] string? identifier);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern ulong native_ble_peripheral_add_listener(ulong self, BlePeripheralEventNativeCallback callback, IntPtr userData, ReleaseUserDataNativeCallback releaseUserData);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_ble_central_manager_stop_scan();

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_ble_peripheral_connect(ulong self, BlePeripheralConnectCallbackNativeCallback callback, IntPtr callback_user_data, ReleaseUserDataNativeCallback callback_release_user_data);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_ble_peripheral_disconnect(ulong self);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_ble_peripheral_discover_characteristics(ulong self, [MarshalAs(UnmanagedType.LPUTF8Str)] string? serviceUuid, BlePeripheralDiscoverCharacteristicsCallbackNativeCallback callback, IntPtr callback_user_data, ReleaseUserDataNativeCallback callback_release_user_data);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_ble_peripheral_discover_services(ulong self, BlePeripheralDiscoverServicesCallbackNativeCallback callback, IntPtr callback_user_data, ReleaseUserDataNativeCallback callback_release_user_data);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_ble_peripheral_free(ulong handle);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_ble_peripheral_list_release(ref native_ble_peripheral_list_t list);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_ble_peripheral_read_characteristic_base64(ulong self, [MarshalAs(UnmanagedType.LPUTF8Str)] string? serviceUuid, [MarshalAs(UnmanagedType.LPUTF8Str)] string? characteristicUuid, BlePeripheralReadCharacteristicBase64CallbackNativeCallback callback, IntPtr callback_user_data, ReleaseUserDataNativeCallback callback_release_user_data);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_ble_peripheral_set_characteristic_notification(ulong self, [MarshalAs(UnmanagedType.LPUTF8Str)] string? serviceUuid, [MarshalAs(UnmanagedType.LPUTF8Str)] string? characteristicUuid, [MarshalAs(UnmanagedType.I1)] bool enabled, BlePeripheralSetCharacteristicNotificationCallbackNativeCallback callback, IntPtr callback_user_data, ReleaseUserDataNativeCallback callback_release_user_data);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_ble_peripheral_write_characteristic_base64(ulong self, [MarshalAs(UnmanagedType.LPUTF8Str)] string? serviceUuid, [MarshalAs(UnmanagedType.LPUTF8Str)] string? characteristicUuid, [MarshalAs(UnmanagedType.LPUTF8Str)] string? valueBase64, [MarshalAs(UnmanagedType.I1)] bool withResponse, BlePeripheralWriteCharacteristicBase64CallbackNativeCallback callback, IntPtr callback_user_data, ReleaseUserDataNativeCallback callback_release_user_data);
}

