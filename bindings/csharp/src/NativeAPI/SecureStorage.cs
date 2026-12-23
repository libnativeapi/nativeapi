// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#nullable enable

using System;
using System.Collections.Generic;
using System.Runtime.InteropServices;
using System.Threading;
using CNativeAPI;

namespace NativeAPI;

/// <summary>Owned handle to a native SecureStorage.</summary>
public sealed partial class SecureStorage : IDisposable
{
    private ulong _nativeHandle;
    public ulong NativeHandle => Volatile.Read(ref _nativeHandle);
    private readonly bool _ownsHandle;
    public SecureStorage(ulong nativeHandle, bool ownsHandle = true) { _nativeHandle = nativeHandle; _ownsHandle = ownsHandle; if (!ownsHandle) GC.SuppressFinalize(this); }
    ~SecureStorage() => Interop.ReleaseHandle(ref _nativeHandle, _ownsHandle, true, Interop.native_secure_storage_free);
    public void Dispose() { Interop.ReleaseHandle(ref _nativeHandle, _ownsHandle, false, Interop.native_secure_storage_free); GC.SuppressFinalize(this); }

    /// <summary>Creates a new SecureStorage; returns null if the native side failed.</summary>
    public static SecureStorage? Create() => Interop.WrapOwned(Interop.native_secure_storage_create(), static __h => new SecureStorage(__h));

    /// <summary>Creates a new SecureStorage; returns null if the native side failed.</summary>
    public static SecureStorage? CreateWithScope(string scope) => Interop.WrapOwned(Interop.native_secure_storage_create_with_scope(scope), static __h => new SecureStorage(__h));

    public bool Set(string key, string value) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_secure_storage_set(__h, key, value));

    public string? Get(string key, string defaultValue) => Interop.WithHandle(this, NativeHandle, __h => Interop.ConsumeString(Interop.native_secure_storage_get(__h, key, defaultValue)));

    public bool Remove(string key) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_secure_storage_remove(__h, key));

    public bool Clear() => Interop.WithHandle(this, NativeHandle, __h => Interop.native_secure_storage_clear(__h));

    public bool Contains(string key) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_secure_storage_contains(__h, key));

    public string[] Keys
    {
        get
        {
            try
            {
                var rawResult = Interop.native_secure_storage_get_keys(NativeHandle);
                return Interop.ConsumeStringList(ref rawResult);
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public ulong Size => Interop.WithHandle(this, NativeHandle, __h => (ulong)Interop.native_secure_storage_get_size(__h).Value);

    public Dictionary<string, string> All
    {
        get
        {
            try
            {
                var rawResult = Interop.native_secure_storage_get_all(NativeHandle);
                return Interop.ConsumeStringMap(ref rawResult);
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public string? Scope => Interop.WithHandle(this, NativeHandle, __h => Interop.ConsumeString(Interop.native_secure_storage_get_scope(__h)));

    public static bool IsAvailable() => Interop.native_secure_storage_is_available();

}

