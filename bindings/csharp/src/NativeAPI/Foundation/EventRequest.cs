// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#nullable enable

using System;
using System.Collections.Generic;
using System.Runtime.InteropServices;
using System.Threading;
using CNativeAPI;

namespace NativeAPI;

/// <summary>Owned handle to a native EventDecision.</summary>
public sealed partial class EventDecision : IDisposable
{
    private ulong _nativeHandle;
    public ulong NativeHandle => Volatile.Read(ref _nativeHandle);
    private readonly bool _ownsHandle;
    public EventDecision(ulong nativeHandle, bool ownsHandle = true) { _nativeHandle = nativeHandle; _ownsHandle = ownsHandle; if (!ownsHandle) GC.SuppressFinalize(this); }
    ~EventDecision() => Interop.ReleaseHandle(ref _nativeHandle, _ownsHandle, true, Interop.native_event_decision_free);
    public void Dispose() { Interop.ReleaseHandle(ref _nativeHandle, _ownsHandle, false, Interop.native_event_decision_free); GC.SuppressFinalize(this); }

    public bool Accept() => Interop.WithHandle(this, NativeHandle, __h => Interop.native_event_decision_accept(__h));

    public bool Cancel() => Interop.WithHandle(this, NativeHandle, __h => Interop.native_event_decision_cancel(__h));

    public bool IsPending => Interop.WithHandle(this, NativeHandle, __h => Interop.native_event_decision_is_pending(__h));

}

/// <summary>Owned handle to a native EventRequest.</summary>
public sealed partial class EventRequest : IDisposable
{
    private ulong _nativeHandle;
    public ulong NativeHandle => Volatile.Read(ref _nativeHandle);
    private readonly bool _ownsHandle;
    public EventRequest(ulong nativeHandle, bool ownsHandle = true) { _nativeHandle = nativeHandle; _ownsHandle = ownsHandle; if (!ownsHandle) GC.SuppressFinalize(this); }
    ~EventRequest() => Interop.ReleaseHandle(ref _nativeHandle, _ownsHandle, true, Interop.native_event_request_free);
    public void Dispose() { Interop.ReleaseHandle(ref _nativeHandle, _ownsHandle, false, Interop.native_event_request_free); GC.SuppressFinalize(this); }

    public bool IsCancelable => Interop.WithHandle(this, NativeHandle, __h => Interop.native_event_request_is_cancelable(__h));

    public bool IsCancelled => Interop.WithHandle(this, NativeHandle, __h => Interop.native_event_request_is_cancelled(__h));

    public bool IsPending => Interop.WithHandle(this, NativeHandle, __h => Interop.native_event_request_is_pending(__h));

    public bool Cancel() => Interop.WithHandle(this, NativeHandle, __h => Interop.native_event_request_cancel(__h));

    public EventDecision? Defer() => Interop.WithHandle(this, NativeHandle, __h => Interop.WrapOwned(Interop.native_event_request_defer(__h), static __h => new EventDecision(__h)));

}

