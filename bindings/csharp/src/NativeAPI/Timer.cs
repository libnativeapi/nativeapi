// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#nullable enable

using System;
using System.Collections.Generic;
using System.Runtime.InteropServices;
using System.Threading;
using CNativeAPI;

namespace NativeAPI;

/// <summary>One TimerEvent, in its concrete form.</summary>
public abstract record TimerEvent
{
    private TimerEvent() { }

    public sealed record Tick(uint TimerId) : TimerEvent;

    internal static TimerEvent? FromRaw(in native_timer_event_t raw)
    {
        switch (raw.type)
        {
            case 0: return new Tick(raw.timer_id);
            default: return null;
        }
    }
}

/// <summary>One FrameClockEvent, in its concrete form.</summary>
public abstract record FrameClockEvent
{
    private FrameClockEvent() { }

    public sealed record Tick(uint FrameClockId, ulong FrameCount, double DeltaSeconds) : FrameClockEvent;

    internal static FrameClockEvent? FromRaw(in native_frame_clock_event_t raw)
    {
        switch (raw.type)
        {
            case 0: return new Tick(raw.frame_clock_id, raw.frame_count, raw.delta_seconds);
            default: return null;
        }
    }
}

/// <summary>Owned handle to a native Timer.</summary>
public sealed partial class Timer : IDisposable
{
    private ulong _nativeHandle;
    public ulong NativeHandle => Volatile.Read(ref _nativeHandle);
    private readonly bool _ownsHandle;
    public Timer(ulong nativeHandle, bool ownsHandle = true) { _nativeHandle = nativeHandle; _ownsHandle = ownsHandle; if (!ownsHandle) GC.SuppressFinalize(this); }
    ~Timer() => Interop.ReleaseHandle(ref _nativeHandle, _ownsHandle, true, Interop.native_timer_free);
    public void Dispose() { Interop.ReleaseHandle(ref _nativeHandle, _ownsHandle, false, Interop.native_timer_free); GC.SuppressFinalize(this); }

    /// <summary>Creates a new Timer; returns null if the native side failed.</summary>
    public static Timer? Create() => Interop.WrapOwned(Interop.native_timer_create(), static __h => new Timer(__h));

    public static bool IsSupported() => Interop.native_timer_is_supported();

    public uint Id => Interop.WithHandle(this, NativeHandle, __h => Interop.native_timer_get_id(__h));

    public void SetInterval(double intervalMs) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_timer_set_interval(__h, intervalMs));

    public double Interval => Interop.WithHandle(this, NativeHandle, __h => Interop.native_timer_get_interval(__h));

    public bool SetRepeating(bool isRepeating) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_timer_set_repeating(__h, isRepeating));

    public bool IsRepeating => Interop.WithHandle(this, NativeHandle, __h => Interop.native_timer_is_repeating(__h));

    public bool Start() => Interop.WithHandle(this, NativeHandle, __h => Interop.native_timer_start(__h));

    public bool Stop() => Interop.WithHandle(this, NativeHandle, __h => Interop.native_timer_stop(__h));

    public bool IsActive => Interop.WithHandle(this, NativeHandle, __h => Interop.native_timer_is_active(__h));

    /// <summary>Registers <paramref name="callback"/> for every TimerEvent this Timer emits.</summary>
    /// <remarks>
    /// The delegate is kept alive until the listener is removed or its emitter
    /// destroyed; the core releases it then.
    /// </remarks>
    public ulong AddListener(Action<TimerEvent> callback)
    {
        TimerEventNativeCallback native = (evt, userData) =>
        {
            try
            {
                if (evt == IntPtr.Zero)
                {
                    return;
                }
                var value = TimerEvent.FromRaw(Marshal.PtrToStructure<native_timer_event_t>(evt));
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
            return Interop.native_timer_add_listener(NativeHandle, native, CallbackKeeper.Hold(native), CallbackKeeper.Release);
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
            return Interop.native_timer_remove_listener(NativeHandle, listenerId);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

}

/// <summary>Owned handle to a native FrameClock.</summary>
public sealed partial class FrameClock : IDisposable
{
    private ulong _nativeHandle;
    public ulong NativeHandle => Volatile.Read(ref _nativeHandle);
    private readonly bool _ownsHandle;
    public FrameClock(ulong nativeHandle, bool ownsHandle = true) { _nativeHandle = nativeHandle; _ownsHandle = ownsHandle; if (!ownsHandle) GC.SuppressFinalize(this); }
    ~FrameClock() => Interop.ReleaseHandle(ref _nativeHandle, _ownsHandle, true, Interop.native_frame_clock_free);
    public void Dispose() { Interop.ReleaseHandle(ref _nativeHandle, _ownsHandle, false, Interop.native_frame_clock_free); GC.SuppressFinalize(this); }

    /// <summary>Creates a new FrameClock; returns null if the native side failed.</summary>
    public static FrameClock? Create() => Interop.WrapOwned(Interop.native_frame_clock_create(), static __h => new FrameClock(__h));

    public static bool IsSupported() => Interop.native_frame_clock_is_supported();

    public uint Id => Interop.WithHandle(this, NativeHandle, __h => Interop.native_frame_clock_get_id(__h));

    public bool SetFrameRate(double frameRate) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_frame_clock_set_frame_rate(__h, frameRate));

    public double FrameRate => Interop.WithHandle(this, NativeHandle, __h => Interop.native_frame_clock_get_frame_rate(__h));

    public double Interval => Interop.WithHandle(this, NativeHandle, __h => Interop.native_frame_clock_get_interval(__h));

    public bool Start() => Interop.WithHandle(this, NativeHandle, __h => Interop.native_frame_clock_start(__h));

    public bool Stop() => Interop.WithHandle(this, NativeHandle, __h => Interop.native_frame_clock_stop(__h));

    public bool IsActive => Interop.WithHandle(this, NativeHandle, __h => Interop.native_frame_clock_is_active(__h));

    /// <summary>Registers <paramref name="callback"/> for every FrameClockEvent this FrameClock emits.</summary>
    /// <remarks>
    /// The delegate is kept alive until the listener is removed or its emitter
    /// destroyed; the core releases it then.
    /// </remarks>
    public ulong AddListener(Action<FrameClockEvent> callback)
    {
        FrameClockEventNativeCallback native = (evt, userData) =>
        {
            try
            {
                if (evt == IntPtr.Zero)
                {
                    return;
                }
                var value = FrameClockEvent.FromRaw(Marshal.PtrToStructure<native_frame_clock_event_t>(evt));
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
            return Interop.native_frame_clock_add_listener(NativeHandle, native, CallbackKeeper.Hold(native), CallbackKeeper.Release);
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
            return Interop.native_frame_clock_remove_listener(NativeHandle, listenerId);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

}

