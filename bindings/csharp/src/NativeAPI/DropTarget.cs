// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#nullable enable

using System;
using System.Collections.Generic;
using System.Runtime.InteropServices;
using System.Threading;
using CNativeAPI;

namespace NativeAPI;

/// <summary>One DropTargetEvent, in its concrete form.</summary>
public abstract record DropTargetEvent
{
    private DropTargetEvent() { }

    public sealed record Entered(uint WindowId, Point Position) : DropTargetEvent;
    public sealed record Moved(uint WindowId, Point Position) : DropTargetEvent;
    public sealed record Exited(uint WindowId, Point Position) : DropTargetEvent;
    public sealed record Dropped(uint WindowId, Point Position, string?[] FilePaths, string? Text) : DropTargetEvent;
    public sealed record Validating(uint WindowId, Point Position) : DropTargetEvent;
    public sealed record Receiving(uint WindowId, Point Position) : DropTargetEvent;
    public sealed record Failed(uint WindowId, Point Position, string? Message) : DropTargetEvent;

    internal static DropTargetEvent? FromRaw(in native_drop_target_event_t raw)
    {
        switch (raw.type)
        {
            case 0: return new Entered(raw.window_id, Point.FromRaw(in raw.position));
            case 1: return new Moved(raw.window_id, Point.FromRaw(in raw.position));
            case 2: return new Exited(raw.window_id, Point.FromRaw(in raw.position));
            case 3: return new Dropped(raw.window_id, Point.FromRaw(in raw.position), Interop.ReadStringList(in raw.data.dropped.file_paths), Marshal.PtrToStringUTF8(raw.data.dropped.text));
            case 4: return new Validating(raw.window_id, Point.FromRaw(in raw.position));
            case 5: return new Receiving(raw.window_id, Point.FromRaw(in raw.position));
            case 6: return new Failed(raw.window_id, Point.FromRaw(in raw.position), Marshal.PtrToStringUTF8(raw.data.failed.message));
            default: return null;
        }
    }
}

/// <summary>Owned handle to a native DropTarget.</summary>
public sealed partial class DropTarget : IDisposable
{
    private ulong _nativeHandle;
    public ulong NativeHandle => Volatile.Read(ref _nativeHandle);
    private readonly bool _ownsHandle;

    public DropTarget(ulong nativeHandle, bool ownsHandle = true)
    {
        _nativeHandle = nativeHandle;
        _ownsHandle = ownsHandle;
        if (!ownsHandle)
        {
            GC.SuppressFinalize(this);
        }
    }

    ~DropTarget() => ReleaseHandle(finalizing: true);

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
                Interop.native_drop_target_free(handle);
            }
        }
    }

    /// <summary>Creates a new DropTarget; returns null if the native side failed.</summary>
    public static DropTarget? Create(Window? window)
    {
        var handle = Interop.native_drop_target_create(window?.NativeHandle ?? 0);
        return handle == 0 ? null : new DropTarget(handle);
    }

    public static bool IsSupported()
    {
        var rawResult = Interop.native_drop_target_is_supported();
        return rawResult;
    }

    public uint WindowId
    {
        get
        {
            try
            {
                var rawResult = Interop.native_drop_target_get_window_id(NativeHandle);
                return rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public void SetDropOperation(DragOperation operation)
    {
        try
        {
            Interop.native_drop_target_set_drop_operation(NativeHandle, (int)operation);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public DragOperation DropOperation
    {
        get
        {
            try
            {
                var rawResult = Interop.native_drop_target_get_drop_operation(NativeHandle);
                return (DragOperation)rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public void SetEnabled(bool isEnabled)
    {
        try
        {
            Interop.native_drop_target_set_enabled(NativeHandle, isEnabled);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public bool IsEnabled
    {
        get
        {
            try
            {
                var rawResult = Interop.native_drop_target_is_enabled(NativeHandle);
                return rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public bool IsActive
    {
        get
        {
            try
            {
                var rawResult = Interop.native_drop_target_is_active(NativeHandle);
                return rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    /// <summary>Registers <paramref name="callback"/> for every DropTargetEvent this DropTarget emits.</summary>
    /// <remarks>
    /// The delegate is kept alive until the listener is removed or its emitter
    /// destroyed; the core releases it then.
    /// </remarks>
    public ulong AddListener(Action<DropTargetEvent> callback)
    {
        DropTargetEventNativeCallback native = (evt, userData) =>
        {
            try
            {
                if (evt == IntPtr.Zero)
                {
                    return;
                }
                var value = DropTargetEvent.FromRaw(Marshal.PtrToStructure<native_drop_target_event_t>(evt));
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
            return Interop.native_drop_target_add_listener(NativeHandle, native, CallbackKeeper.Hold(native), CallbackKeeper.Release);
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
            return Interop.native_drop_target_remove_listener(NativeHandle, listenerId);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

}

