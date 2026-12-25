// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#nullable enable

using System;
using System.Collections.Generic;
using System.Runtime.InteropServices;
using System.Threading;
using CNativeAPI;

namespace NativeAPI;

public enum SensorType
{
    Unknown = 0,
    Accelerometer = 1,
    UserAccelerometer = 2,
    Gyroscope = 3,
    Magnetometer = 4,
    Proximity = 5,
    AmbientLight = 6,
    Barometer = 7,
    StepCounter = 8,
}

public enum SensorSamplingRate
{
    Normal = 0,
    Ui = 1,
    Game = 2,
    Fastest = 3,
}

/// <summary>One SensorEvent, in its concrete form.</summary>
public abstract record SensorEvent
{
    private SensorEvent() { }

    public sealed record Vector(SensorType SensorType, long SensorTimestampNs, double X, double Y, double Z) : SensorEvent;
    public sealed record Proximity(SensorType SensorType, long SensorTimestampNs, bool IsNear, double DistanceCm) : SensorEvent;
    public sealed record Scalar(SensorType SensorType, long SensorTimestampNs, double Value) : SensorEvent;

    internal static SensorEvent? FromRaw(in native_sensor_event_t raw)
    {
        switch (raw.type)
        {
            case 0: return new Vector((SensorType)raw.sensor_type, raw.sensor_timestamp_ns, raw.data.vector.x, raw.data.vector.y, raw.data.vector.z);
            case 1: return new Proximity((SensorType)raw.sensor_type, raw.sensor_timestamp_ns, raw.data.proximity.is_near != 0, raw.data.proximity.distance_cm);
            case 2: return new Scalar((SensorType)raw.sensor_type, raw.sensor_timestamp_ns, raw.data.scalar.value);
            default: return null;
        }
    }
}

public sealed partial class SensorManager
{
    /// <summary>The shared instance backed by the native singleton.</summary>
    public static SensorManager Shared { get; } = new SensorManager();
    private SensorManager() { }

    public bool IsSupported() => Interop.native_sensor_manager_is_supported();

    public bool IsSensorAvailable(SensorType type) => Interop.native_sensor_manager_is_sensor_available((int)type);

    public bool StartSensor(SensorType type, SensorSamplingRate rate) => Interop.native_sensor_manager_start_sensor((int)type, (int)rate);

    public bool StopSensor(SensorType type) => Interop.native_sensor_manager_stop_sensor((int)type);

    public void StopAllSensors() => Interop.native_sensor_manager_stop_all_sensors();

    public bool IsSensorActive(SensorType type) => Interop.native_sensor_manager_is_sensor_active((int)type);

    public bool SetProximityScreenOffEnabled(bool isEnabled) => Interop.native_sensor_manager_set_proximity_screen_off_enabled(isEnabled);

    public bool IsProximityScreenOffEnabled() => Interop.native_sensor_manager_is_proximity_screen_off_enabled();

    /// <summary>Registers <paramref name="callback"/> for every SensorEvent this SensorManager emits.</summary>
    /// <remarks>
    /// The delegate is kept alive until the listener is removed or its emitter
    /// destroyed; the core releases it then.
    /// </remarks>
    public ulong AddListener(Action<SensorEvent> callback)
    {
        SensorEventNativeCallback native = (evt, userData) =>
        {
            try
            {
                if (evt == IntPtr.Zero)
                {
                    return;
                }
                var value = SensorEvent.FromRaw(Marshal.PtrToStructure<native_sensor_event_t>(evt));
                if (value is not null)
                {
                    callback(value);
                }
            }
            catch (Exception)
            {
            }
        };
        return Interop.native_sensor_manager_add_listener(native, CallbackKeeper.Hold(native), CallbackKeeper.Release);
    }

    /// <summary>Unregisters a listener. Returns false if unknown.</summary>
    public bool RemoveListener(ulong listenerId)
    {
        return Interop.native_sensor_manager_remove_listener(listenerId);
    }

}

