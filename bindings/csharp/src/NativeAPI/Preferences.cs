// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#nullable enable

using System;
using System.Collections.Generic;
using System.Runtime.InteropServices;
using System.Threading;
using CNativeAPI;

namespace NativeAPI;

/// <summary>Owned handle to a native Preferences.</summary>
public sealed partial class Preferences : IDisposable
{
    private ulong _nativeHandle;
    public ulong NativeHandle => Volatile.Read(ref _nativeHandle);
    private readonly bool _ownsHandle;

    public Preferences(ulong nativeHandle, bool ownsHandle = true)
    {
        _nativeHandle = nativeHandle;
        _ownsHandle = ownsHandle;
        if (!ownsHandle)
        {
            GC.SuppressFinalize(this);
        }
    }

    ~Preferences() => ReleaseHandle(finalizing: true);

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
                Interop.native_preferences_free(handle);
            }
        }
    }

    /// <summary>Creates a new Preferences; returns null if the native side failed.</summary>
    public static Preferences? Create()
    {
        var handle = Interop.native_preferences_create();
        return handle == 0 ? null : new Preferences(handle);
    }

    /// <summary>Creates a new Preferences; returns null if the native side failed.</summary>
    public static Preferences? CreateWithScope(string scope)
    {
        var handle = Interop.native_preferences_create_with_scope(scope);
        return handle == 0 ? null : new Preferences(handle);
    }

    public bool Set(string key, string value)
    {
        try
        {
            var rawResult = Interop.native_preferences_set(NativeHandle, key, value);
            return rawResult;
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public string? Get(string key, string defaultValue)
    {
        try
        {
            var rawResult = Interop.native_preferences_get(NativeHandle, key, defaultValue);
            return Interop.ConsumeString(rawResult);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public bool Remove(string key)
    {
        try
        {
            var rawResult = Interop.native_preferences_remove(NativeHandle, key);
            return rawResult;
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public bool Clear()
    {
        try
        {
            var rawResult = Interop.native_preferences_clear(NativeHandle);
            return rawResult;
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public bool Contains(string key)
    {
        try
        {
            var rawResult = Interop.native_preferences_contains(NativeHandle, key);
            return rawResult;
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public string[] Keys
    {
        get
        {
            try
            {
                var rawResult = Interop.native_preferences_get_keys(NativeHandle);
                return Interop.ConsumeStringList(ref rawResult);
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public ulong Size
    {
        get
        {
            try
            {
                var rawResult = Interop.native_preferences_get_size(NativeHandle);
                return (ulong)rawResult.Value;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public Dictionary<string, string> All
    {
        get
        {
            try
            {
                var rawResult = Interop.native_preferences_get_all(NativeHandle);
                return Interop.ConsumeStringMap(ref rawResult);
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public string? Scope
    {
        get
        {
            try
            {
                var rawResult = Interop.native_preferences_get_scope(NativeHandle);
                return Interop.ConsumeString(rawResult);
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

}

