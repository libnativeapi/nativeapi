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
    public DropTarget(ulong nativeHandle, bool ownsHandle = true) { _nativeHandle = nativeHandle; _ownsHandle = ownsHandle; if (!ownsHandle) GC.SuppressFinalize(this); }
    ~DropTarget() => Interop.ReleaseHandle(ref _nativeHandle, _ownsHandle, true, Interop.native_drop_target_free);
    public void Dispose() { Interop.ReleaseHandle(ref _nativeHandle, _ownsHandle, false, Interop.native_drop_target_free); GC.SuppressFinalize(this); }

    /// <summary>Creates a new DropTarget; returns null if the native side failed.</summary>
    public static DropTarget? Create(Window? window) => Interop.WrapOwned(Interop.native_drop_target_create(window?.NativeHandle ?? 0), static __h => new DropTarget(__h));

    public static bool IsSupported() => Interop.native_drop_target_is_supported();

    public uint WindowId => Interop.WithHandle(this, NativeHandle, __h => Interop.native_drop_target_get_window_id(__h));

    public void SetDropOperation(DragOperation operation) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_drop_target_set_drop_operation(__h, (int)operation));

    public DragOperation DropOperation => Interop.WithHandle(this, NativeHandle, __h => (DragOperation)Interop.native_drop_target_get_drop_operation(__h));

    public void SetEnabled(bool isEnabled) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_drop_target_set_enabled(__h, isEnabled));

    public bool IsEnabled => Interop.WithHandle(this, NativeHandle, __h => Interop.native_drop_target_is_enabled(__h));

    public bool IsActive => Interop.WithHandle(this, NativeHandle, __h => Interop.native_drop_target_is_active(__h));

    public void ReleaseTemporaryFiles() => Interop.WithHandle(this, NativeHandle, __h => Interop.native_drop_target_release_temporary_files(__h));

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

