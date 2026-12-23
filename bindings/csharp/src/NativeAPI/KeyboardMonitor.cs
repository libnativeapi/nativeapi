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

    public KeyboardMonitor(ulong nativeHandle, bool ownsHandle = true)
    {
        _nativeHandle = nativeHandle;
        _ownsHandle = ownsHandle;
        if (!ownsHandle)
        {
            GC.SuppressFinalize(this);
        }
    }

    ~KeyboardMonitor() => ReleaseHandle(finalizing: true);

    public void Dispose()
    {
        ReleaseHandle(finalizing: false);
        GC.SuppressFinalize(this);
    }

    private void ReleaseHandle(bool finalizing)
    {
        if (!_ownsHandle)
        {
            return;
        }
        var handle = Interlocked.Exchange(ref _nativeHandle, 0);
        if (handle != 0)
        {
            if (finalizing)
            {
                Interop.native_handle_finalize_u64(handle);
            }
            else
            {
                Interop.native_keyboard_monitor_free(handle);
            }
        }
    }

    /// <summary>Creates a new KeyboardMonitor; returns null if the native side failed.</summary>
    public static KeyboardMonitor? Create()
    {
        var handle = Interop.native_keyboard_monitor_create();
        return handle == 0 ? null : new KeyboardMonitor(handle);
    }

    public void Start()
    {
        try
        {
            Interop.native_keyboard_monitor_start(NativeHandle);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public void Stop()
    {
        try
        {
            Interop.native_keyboard_monitor_stop(NativeHandle);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public bool IsMonitoring
    {
        get
        {
            try
            {
                var rawResult = Interop.native_keyboard_monitor_is_monitoring(NativeHandle);
                return rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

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

