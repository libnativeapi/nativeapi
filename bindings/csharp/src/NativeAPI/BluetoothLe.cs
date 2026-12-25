// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#nullable enable

using System;
using System.Collections.Generic;
using System.Runtime.InteropServices;
using System.Threading;
using CNativeAPI;

namespace NativeAPI;

public enum BleAdapterState
{
    Unknown = 0,
    Unsupported = 1,
    Unauthorized = 2,
    PoweredOff = 3,
    PoweredOn = 4,
}

public enum BleConnectionState
{
    Disconnected = 0,
    Connecting = 1,
    Connected = 2,
    Disconnecting = 3,
}

/// <summary>One BlePeripheralEvent, in its concrete form.</summary>
public abstract record BlePeripheralEvent
{
    private BlePeripheralEvent() { }

    public sealed record BleConnectionStateChanged(BleConnectionState State) : BlePeripheralEvent;
    public sealed record BleCharacteristicChanged(string? ServiceUuid, string? CharacteristicUuid, string? ValueBase64) : BlePeripheralEvent;

    internal static BlePeripheralEvent? FromRaw(in native_ble_peripheral_event_t raw)
    {
        switch (raw.type)
        {
            case 0: return new BleConnectionStateChanged((BleConnectionState)raw.data.ble_connection_state_changed.state);
            case 1: return new BleCharacteristicChanged(Marshal.PtrToStringUTF8(raw.data.ble_characteristic_changed.service_uuid), Marshal.PtrToStringUTF8(raw.data.ble_characteristic_changed.characteristic_uuid), Marshal.PtrToStringUTF8(raw.data.ble_characteristic_changed.value_base64));
            default: return null;
        }
    }
}

/// <summary>One BleEvent, in its concrete form.</summary>
public abstract record BleEvent
{
    private BleEvent() { }

    public sealed record StateChanged(BleAdapterState State) : BleEvent;
    public sealed record PeripheralDiscovered(BlePeripheral Peripheral, int Rssi, string?[] ServiceUuids) : BleEvent;

    internal static BleEvent? FromRaw(in native_ble_event_t raw)
    {
        switch (raw.type)
        {
            case 0: return new StateChanged((BleAdapterState)raw.data.state_changed.state);
            case 1: return new PeripheralDiscovered(new BlePeripheral(raw.data.peripheral_discovered.peripheral, ownsHandle: false), raw.data.peripheral_discovered.rssi, Interop.ReadStringList(in raw.data.peripheral_discovered.service_uuids));
            default: return null;
        }
    }
}

/// <summary>Owned handle to a native BlePeripheral.</summary>
public sealed partial class BlePeripheral : IDisposable
{
    private ulong _nativeHandle;
    public ulong NativeHandle => Volatile.Read(ref _nativeHandle);
    private readonly bool _ownsHandle;
    public BlePeripheral(ulong nativeHandle, bool ownsHandle = true) { _nativeHandle = nativeHandle; _ownsHandle = ownsHandle; if (!ownsHandle) GC.SuppressFinalize(this); }
    ~BlePeripheral() => Interop.ReleaseHandle(ref _nativeHandle, _ownsHandle, true, Interop.native_ble_peripheral_free);
    public void Dispose() { Interop.ReleaseHandle(ref _nativeHandle, _ownsHandle, false, Interop.native_ble_peripheral_free); GC.SuppressFinalize(this); }

    public string? Identifier => Interop.WithHandle(this, NativeHandle, __h => Interop.ConsumeString(Interop.native_ble_peripheral_get_identifier(__h)));

    public string? Name => Interop.WithHandle(this, NativeHandle, __h => Interop.ConsumeString(Interop.native_ble_peripheral_get_name(__h)));

    public int Rssi => Interop.WithHandle(this, NativeHandle, __h => Interop.native_ble_peripheral_get_rssi(__h));

    public BleConnectionState ConnectionState => Interop.WithHandle(this, NativeHandle, __h => (BleConnectionState)Interop.native_ble_peripheral_get_connection_state(__h));

    public int Mtu => Interop.WithHandle(this, NativeHandle, __h => Interop.native_ble_peripheral_get_mtu(__h));

    public void Connect(Action<bool> callback)
    {
        try
        {
            BlePeripheralConnectCallbackNativeCallback nativeCallback = (arg0, userData) => { try { callback(arg0); } catch (Exception) { } };
            Interop.native_ble_peripheral_connect(NativeHandle, nativeCallback, CallbackKeeper.Hold(nativeCallback), CallbackKeeper.Release);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public void Disconnect() => Interop.WithHandle(this, NativeHandle, __h => Interop.native_ble_peripheral_disconnect(__h));

    public void DiscoverServices(Action<bool, string[]> callback)
    {
        try
        {
            BlePeripheralDiscoverServicesCallbackNativeCallback nativeCallback = (arg0, arg1, delivery, userData) => { var accept = false; try { if (!Interop.native_event_delivery_is_active(delivery)) return; if (arg1 == IntPtr.Zero) return; var raw1 = Marshal.PtrToStructure<native_string_list_t>(arg1); callback(arg0, Interop.ReadStringList(in raw1)); accept = true; } catch (Exception) { } finally { Interop.native_event_delivery_complete(delivery, accept); } };
            Interop.native_ble_peripheral_discover_services(NativeHandle, nativeCallback, CallbackKeeper.Hold(nativeCallback), CallbackKeeper.Release);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public void DiscoverCharacteristics(string serviceUuid, Action<bool, string[]> callback)
    {
        try
        {
            BlePeripheralDiscoverCharacteristicsCallbackNativeCallback nativeCallback = (arg0, arg1, delivery, userData) => { var accept = false; try { if (!Interop.native_event_delivery_is_active(delivery)) return; if (arg1 == IntPtr.Zero) return; var raw1 = Marshal.PtrToStructure<native_string_list_t>(arg1); callback(arg0, Interop.ReadStringList(in raw1)); accept = true; } catch (Exception) { } finally { Interop.native_event_delivery_complete(delivery, accept); } };
            Interop.native_ble_peripheral_discover_characteristics(NativeHandle, serviceUuid, nativeCallback, CallbackKeeper.Hold(nativeCallback), CallbackKeeper.Release);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public void ReadCharacteristicBase64(string serviceUuid, string characteristicUuid, Action<bool, string?> callback)
    {
        try
        {
            BlePeripheralReadCharacteristicBase64CallbackNativeCallback nativeCallback = (arg0, arg1, delivery, userData) => { var accept = false; try { if (!Interop.native_event_delivery_is_active(delivery)) return; callback(arg0, Marshal.PtrToStringUTF8(arg1)); accept = true; } catch (Exception) { } finally { Interop.native_event_delivery_complete(delivery, accept); } };
            Interop.native_ble_peripheral_read_characteristic_base64(NativeHandle, serviceUuid, characteristicUuid, nativeCallback, CallbackKeeper.Hold(nativeCallback), CallbackKeeper.Release);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public void WriteCharacteristicBase64(string serviceUuid, string characteristicUuid, string valueBase64, bool withResponse, Action<bool> callback)
    {
        try
        {
            BlePeripheralWriteCharacteristicBase64CallbackNativeCallback nativeCallback = (arg0, userData) => { try { callback(arg0); } catch (Exception) { } };
            Interop.native_ble_peripheral_write_characteristic_base64(NativeHandle, serviceUuid, characteristicUuid, valueBase64, withResponse, nativeCallback, CallbackKeeper.Hold(nativeCallback), CallbackKeeper.Release);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public void SetCharacteristicNotification(string serviceUuid, string characteristicUuid, bool enabled, Action<bool> callback)
    {
        try
        {
            BlePeripheralSetCharacteristicNotificationCallbackNativeCallback nativeCallback = (arg0, userData) => { try { callback(arg0); } catch (Exception) { } };
            Interop.native_ble_peripheral_set_characteristic_notification(NativeHandle, serviceUuid, characteristicUuid, enabled, nativeCallback, CallbackKeeper.Hold(nativeCallback), CallbackKeeper.Release);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public System.Threading.Tasks.Task<string[]> DiscoverServicesAsync()
    {
        var completion = new System.Threading.Tasks.TaskCompletionSource<string[]>(System.Threading.Tasks.TaskCreationOptions.RunContinuationsAsynchronously);
        DiscoverServices((success, value) => { if (success) completion.TrySetResult(value); else completion.TrySetException(new InvalidOperationException("Clipboard operation failed")); });
        return completion.Task;
    }
    /// <summary>Registers <paramref name="callback"/> for every BlePeripheralEvent this BlePeripheral emits.</summary>
    /// <remarks>
    /// The delegate is kept alive until the listener is removed or its emitter
    /// destroyed; the core releases it then.
    /// </remarks>
    public ulong AddListener(Action<BlePeripheralEvent> callback)
    {
        BlePeripheralEventNativeCallback native = (evt, userData) =>
        {
            try
            {
                if (evt == IntPtr.Zero)
                {
                    return;
                }
                var value = BlePeripheralEvent.FromRaw(Marshal.PtrToStructure<native_ble_peripheral_event_t>(evt));
                if (value is not null)
                {
                    callback(value);
                }
            }
            catch (Exception)
            {
            }
        };
        try
        {
            return Interop.native_ble_peripheral_add_listener(NativeHandle, native, CallbackKeeper.Hold(native), CallbackKeeper.Release);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    /// <summary>Unregisters a listener. Returns false if unknown.</summary>
    public bool RemoveListener(ulong listenerId)
    {
        try
        {
            return Interop.native_ble_peripheral_remove_listener(NativeHandle, listenerId);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

}

public sealed partial class BleCentralManager
{
    /// <summary>The shared instance backed by the native singleton.</summary>
    public static BleCentralManager Shared { get; } = new BleCentralManager();
    private BleCentralManager() { }

    public bool IsSupported() => Interop.native_ble_central_manager_is_supported();

    public BleAdapterState GetState() => (BleAdapterState)Interop.native_ble_central_manager_get_state();

    public bool StartScan(IReadOnlyList<string> serviceUuids)
    {
        IntPtr[]? itemsServiceUuids = null;
        var blockServiceUuids = IntPtr.Zero;
        try
        {
            itemsServiceUuids = Interop.AllocUtf8Array(serviceUuids);
            blockServiceUuids = Interop.AllocPointerArray(itemsServiceUuids);
            var listServiceUuids = new native_string_list_t { items = blockServiceUuids, count = new CLong(itemsServiceUuids.Length) };
            var rawResult = Interop.native_ble_central_manager_start_scan(listServiceUuids);
            return rawResult;
        }
        finally
        {
            if (itemsServiceUuids is not null) Interop.FreeUtf8Array(itemsServiceUuids);
            if (blockServiceUuids != IntPtr.Zero) Marshal.FreeHGlobal(blockServiceUuids);
        }
    }

    public void StopScan() => Interop.native_ble_central_manager_stop_scan();

    public bool IsScanning() => Interop.native_ble_central_manager_is_scanning();

    public BlePeripheral? GetPeripheral(string identifier) => Interop.WrapOwned(Interop.native_ble_central_manager_get_peripheral(identifier), static __h => new BlePeripheral(__h));

    public BlePeripheral[] GetConnectedPeripherals()
    {
        var rawResult = Interop.native_ble_central_manager_get_connected_peripherals();
        var count = rawResult.ble_peripherals == IntPtr.Zero ? 0 : checked((int)rawResult.count.Value);
        var items = new BlePeripheral[count];
        for (var i = 0; i < count; i++)
        {
            items[i] = new BlePeripheral((ulong)Marshal.ReadInt64(rawResult.ble_peripherals, i * 8));
        }
        // The handles now belong to `items`; free just the array.
        Interop.native_ble_peripheral_list_release(ref rawResult);
        return items;
    }

    /// <summary>Registers <paramref name="callback"/> for every BleEvent this BleCentralManager emits.</summary>
    /// <remarks>
    /// The delegate is kept alive until the listener is removed or its emitter
    /// destroyed; the core releases it then.
    /// </remarks>
    public ulong AddListener(Action<BleEvent> callback)
    {
        BleEventNativeCallback native = (evt, userData) =>
        {
            try
            {
                if (evt == IntPtr.Zero)
                {
                    return;
                }
                var value = BleEvent.FromRaw(Marshal.PtrToStructure<native_ble_event_t>(evt));
                if (value is not null)
                {
                    callback(value);
                }
            }
            catch (Exception)
            {
            }
        };
        return Interop.native_ble_central_manager_add_listener(native, CallbackKeeper.Hold(native), CallbackKeeper.Release);
    }

    /// <summary>Unregisters a listener. Returns false if unknown.</summary>
    public bool RemoveListener(ulong listenerId)
    {
        return Interop.native_ble_central_manager_remove_listener(listenerId);
    }

}

