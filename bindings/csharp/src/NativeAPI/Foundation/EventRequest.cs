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

    public EventDecision(ulong nativeHandle, bool ownsHandle = true)
    {
        _nativeHandle = nativeHandle;
        _ownsHandle = ownsHandle;
        if (!ownsHandle)
        {
            GC.SuppressFinalize(this);
        }
    }

    ~EventDecision() => ReleaseHandle(finalizing: true);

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
                Interop.native_event_decision_free(handle);
            }
        }
    }

    public bool Accept()
    {
        try
        {
            var rawResult = Interop.native_event_decision_accept(NativeHandle);
            return rawResult;
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public bool Cancel()
    {
        try
        {
            var rawResult = Interop.native_event_decision_cancel(NativeHandle);
            return rawResult;
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public bool IsPending
    {
        get
        {
            try
            {
                var rawResult = Interop.native_event_decision_is_pending(NativeHandle);
                return rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

}

/// <summary>Owned handle to a native EventRequest.</summary>
public sealed partial class EventRequest : IDisposable
{
    private ulong _nativeHandle;
    public ulong NativeHandle => Volatile.Read(ref _nativeHandle);
    private readonly bool _ownsHandle;

    public EventRequest(ulong nativeHandle, bool ownsHandle = true)
    {
        _nativeHandle = nativeHandle;
        _ownsHandle = ownsHandle;
        if (!ownsHandle)
        {
            GC.SuppressFinalize(this);
        }
    }

    ~EventRequest() => ReleaseHandle(finalizing: true);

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
                Interop.native_event_request_free(handle);
            }
        }
    }

    public bool IsCancelable
    {
        get
        {
            try
            {
                var rawResult = Interop.native_event_request_is_cancelable(NativeHandle);
                return rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public bool IsCancelled
    {
        get
        {
            try
            {
                var rawResult = Interop.native_event_request_is_cancelled(NativeHandle);
                return rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public bool IsPending
    {
        get
        {
            try
            {
                var rawResult = Interop.native_event_request_is_pending(NativeHandle);
                return rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public bool Cancel()
    {
        try
        {
            var rawResult = Interop.native_event_request_cancel(NativeHandle);
            return rawResult;
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public EventDecision? Defer()
    {
        try
        {
            var rawResult = Interop.native_event_request_defer(NativeHandle);
            return rawResult == 0 ? null : new EventDecision(rawResult);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

}

