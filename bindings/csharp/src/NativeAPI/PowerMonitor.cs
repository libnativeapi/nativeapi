// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#nullable enable

using System;
using System.Collections.Generic;
using System.Runtime.InteropServices;
using System.Threading;
using CNativeAPI;

namespace NativeAPI;

public enum BatteryState
{
    Unknown = 0,
    Unplugged = 1,
    Charging = 2,
    Full = 3,
    NoBattery = 4,
}

public enum ThermalState
{
    Unknown = 0,
    Nominal = 1,
    Fair = 2,
    Serious = 3,
    Critical = 4,
}

/// <summary>One PowerEvent, in its concrete form.</summary>
public abstract record PowerEvent
{
    private PowerEvent() { }

    public sealed record BatteryChanged(int BatteryLevel, BatteryState BatteryState) : PowerEvent;
    public sealed record SaveModeChanged(bool IsPowerSaveMode) : PowerEvent;
    public sealed record ThermalStateChanged(ThermalState ThermalState) : PowerEvent;
    public sealed record SystemSuspended : PowerEvent;
    public sealed record SystemResumed : PowerEvent;

    internal static PowerEvent? FromRaw(in native_power_event_t raw)
    {
        switch (raw.type)
        {
            case 0: return new BatteryChanged(raw.data.battery_changed.battery_level, (BatteryState)raw.data.battery_changed.battery_state);
            case 1: return new SaveModeChanged(raw.data.save_mode_changed.is_power_save_mode != 0);
            case 2: return new ThermalStateChanged((ThermalState)raw.data.thermal_state_changed.thermal_state);
            case 3: return new SystemSuspended();
            case 4: return new SystemResumed();
            default: return null;
        }
    }
}

public sealed partial class PowerMonitor
{
    /// <summary>The shared instance backed by the native singleton.</summary>
    public static PowerMonitor Shared { get; } = new PowerMonitor();
    private PowerMonitor() { }

    public bool IsSupported() => Interop.native_power_monitor_is_supported();

    public int GetBatteryLevel() => Interop.native_power_monitor_get_battery_level();

    public BatteryState GetBatteryState() => (BatteryState)Interop.native_power_monitor_get_battery_state();

    public bool IsPowerSaveMode() => Interop.native_power_monitor_is_power_save_mode();

    public ThermalState GetThermalState() => (ThermalState)Interop.native_power_monitor_get_thermal_state();

    /// <summary>Registers <paramref name="callback"/> for every PowerEvent this PowerMonitor emits.</summary>
    /// <remarks>
    /// The delegate is kept alive until the listener is removed or its emitter
    /// destroyed; the core releases it then.
    /// </remarks>
    public ulong AddListener(Action<PowerEvent> callback)
    {
        PowerEventNativeCallback native = (evt, userData) =>
        {
            try
            {
                if (evt == IntPtr.Zero)
                {
                    return;
                }
                var value = PowerEvent.FromRaw(Marshal.PtrToStructure<native_power_event_t>(evt));
                if (value is not null)
                {
                    callback(value);
                }
            }
            catch (Exception)
            {
            }
        };
        return Interop.native_power_monitor_add_listener(native, CallbackKeeper.Hold(native), CallbackKeeper.Release);
    }

    /// <summary>Unregisters a listener. Returns false if unknown.</summary>
    public bool RemoveListener(ulong listenerId)
    {
        return Interop.native_power_monitor_remove_listener(listenerId);
    }

}

