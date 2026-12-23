// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#nullable enable

using System;
using System.Collections.Generic;
using System.Runtime.InteropServices;
using System.Threading;
using CNativeAPI;

namespace NativeAPI;

/// <summary>Owned handle to a native KeyboardMonitor.</summary>
public sealed partial class KeyboardMonitor : IDisposable
{
    private ulong _nativeHandle;
    public ulong NativeHandle => Volatile.Read(ref _nativeHandle);
    private readonly bool _ownsHandle;
    public KeyboardMonitor(ulong nativeHandle, bool ownsHandle = true) { _nativeHandle = nativeHandle; _ownsHandle = ownsHandle; if (!ownsHandle) GC.SuppressFinalize(this); }
    ~KeyboardMonitor() => Interop.ReleaseHandle(ref _nativeHandle, _ownsHandle, true, Interop.native_keyboard_monitor_free);
    public void Dispose() { Interop.ReleaseHandle(ref _nativeHandle, _ownsHandle, false, Interop.native_keyboard_monitor_free); GC.SuppressFinalize(this); }

    /// <summary>Creates a new KeyboardMonitor; returns null if the native side failed.</summary>
    public static KeyboardMonitor? Create() => Interop.WrapOwned(Interop.native_keyboard_monitor_create(), static __h => new KeyboardMonitor(__h));

    public void Start() => Interop.WithHandle(this, NativeHandle, __h => Interop.native_keyboard_monitor_start(__h));

    public void Stop() => Interop.WithHandle(this, NativeHandle, __h => Interop.native_keyboard_monitor_stop(__h));

    public bool IsMonitoring => Interop.WithHandle(this, NativeHandle, __h => Interop.native_keyboard_monitor_is_monitoring(__h));

    /// <summary>Registers <paramref name="callback"/> for every KeyboardEvent this KeyboardMonitor emits.</summary>
    /// <remarks>
    /// The delegate is kept alive until the listener is removed or its emitter
    /// destroyed; the core releases it then.
    /// </remarks>
    public ulong AddListener(Action<KeyboardEvent> callback)
    {
        KeyboardEventNativeCallback native = (evt, userData) =>
        {
            try
            {
                if (evt == IntPtr.Zero)
                {
                    return;
                }
                var value = KeyboardEvent.FromRaw(Marshal.PtrToStructure<native_keyboard_event_t>(evt));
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
            return Interop.native_keyboard_monitor_add_listener(NativeHandle, native, CallbackKeeper.Hold(native), CallbackKeeper.Release);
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
            return Interop.native_keyboard_monitor_remove_listener(NativeHandle, listenerId);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

}

