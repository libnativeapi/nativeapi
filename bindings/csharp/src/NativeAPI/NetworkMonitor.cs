// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#nullable enable

using System;
using System.Collections.Generic;
using System.Runtime.InteropServices;
using System.Threading;
using CNativeAPI;

namespace NativeAPI;

public enum NetworkConnectivity
{
    Unknown = 0,
    None = 1,
    Local = 2,
    Validated = 3,
}

public enum NetworkTransport
{
    None = 0,
    Wifi = 1,
    Cellular = 2,
    Ethernet = 3,
    Vpn = 4,
    Bluetooth = 5,
    Loopback = 6,
    Other = 7,
}

public enum CellularGeneration
{
    Unknown = 0,
    Gen2G = 1,
    Gen3G = 2,
    Gen4G = 3,
    Gen5G = 4,
}

public struct NetworkState
{
    public NetworkConnectivity Connectivity;
    public NetworkTransport PrimaryTransport;
    public CellularGeneration CellularGeneration;
    public bool IsOnline;
    public bool IsMetered;
    public bool IsConstrained;
    public bool IsVpnActive;

    public NetworkState(NetworkConnectivity connectivity, NetworkTransport primaryTransport, CellularGeneration cellularGeneration, bool isOnline, bool isMetered, bool isConstrained, bool isVpnActive)
    {
        Connectivity = connectivity;
        PrimaryTransport = primaryTransport;
        CellularGeneration = cellularGeneration;
        IsOnline = isOnline;
        IsMetered = isMetered;
        IsConstrained = isConstrained;
        IsVpnActive = isVpnActive;
    }

    internal static NetworkState FromRaw(in native_network_state_t raw)
    {
        return new NetworkState((NetworkConnectivity)raw.connectivity, (NetworkTransport)raw.primary_transport, (CellularGeneration)raw.cellular_generation, raw.is_online != 0, raw.is_metered != 0, raw.is_constrained != 0, raw.is_vpn_active != 0);
    }

    internal native_network_state_t ToRaw()
    {
        var raw = new native_network_state_t();
        raw.connectivity = (int)Connectivity;
        raw.primary_transport = (int)PrimaryTransport;
        raw.cellular_generation = (int)CellularGeneration;
        raw.is_online = (byte)(IsOnline ? 1 : 0);
        raw.is_metered = (byte)(IsMetered ? 1 : 0);
        raw.is_constrained = (byte)(IsConstrained ? 1 : 0);
        raw.is_vpn_active = (byte)(IsVpnActive ? 1 : 0);
        return raw;
    }
}

/// <summary>One NetworkEvent, in its concrete form.</summary>
public abstract record NetworkEvent
{
    private NetworkEvent() { }

    public sealed record Changed(NetworkState State) : NetworkEvent;

    internal static NetworkEvent? FromRaw(in native_network_event_t raw)
    {
        switch (raw.type)
        {
            case 0: return new Changed(NetworkState.FromRaw(in raw.data.changed.state));
            default: return null;
        }
    }
}

public sealed partial class NetworkMonitor
{
    /// <summary>The shared instance backed by the native singleton.</summary>
    public static NetworkMonitor Shared { get; } = new NetworkMonitor();
    private NetworkMonitor() { }

    public bool IsSupported() => Interop.native_network_monitor_is_supported();

    public NetworkState GetState() => NetworkState.FromRaw(Interop.native_network_monitor_get_state());

    public NetworkTransport[] GetActiveTransports()
    {
        var rawResult = Interop.native_network_monitor_get_active_transports();
        var count = rawResult.values == IntPtr.Zero ? 0 : checked((int)rawResult.count.Value);
        var items = new NetworkTransport[count];
        for (var i = 0; i < count; i++)
        {
            items[i] = (NetworkTransport)Marshal.ReadInt32(rawResult.values, i * sizeof(int));
        }
        Interop.native_network_transport_list_free(ref rawResult);
        return items;
    }

    public bool IsOnline() => Interop.native_network_monitor_is_online();

    public bool IsMetered() => Interop.native_network_monitor_is_metered();

    public bool IsConstrained() => Interop.native_network_monitor_is_constrained();

    /// <summary>Registers <paramref name="callback"/> for every NetworkEvent this NetworkMonitor emits.</summary>
    /// <remarks>
    /// The delegate is kept alive until the listener is removed or its emitter
    /// destroyed; the core releases it then.
    /// </remarks>
    public ulong AddListener(Action<NetworkEvent> callback)
    {
        NetworkEventNativeCallback native = (evt, userData) =>
        {
            try
            {
                if (evt == IntPtr.Zero)
                {
                    return;
                }
                var value = NetworkEvent.FromRaw(Marshal.PtrToStructure<native_network_event_t>(evt));
                if (value is not null)
                {
                    callback(value);
                }
            }
            catch (Exception)
            {
            }
        };
        return Interop.native_network_monitor_add_listener(native, CallbackKeeper.Hold(native), CallbackKeeper.Release);
    }

    /// <summary>Unregisters a listener. Returns false if unknown.</summary>
    public bool RemoveListener(ulong listenerId)
    {
        return Interop.native_network_monitor_remove_listener(listenerId);
    }

}

