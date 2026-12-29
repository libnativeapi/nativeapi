// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#nullable enable

using System;
using System.Collections.Generic;
using System.Runtime.InteropServices;
using System.Threading;
using CNativeAPI;

namespace NativeAPI;

public enum SecureStorageAccessibility
{
    AfterFirstUnlock = 0,
    WhenUnlocked = 1,
    AfterFirstUnlockThisDeviceOnly = 2,
    WhenUnlockedThisDeviceOnly = 3,
}

public enum SecureStorageStatus
{
    Ok = 0,
    NotFound = 1,
    AccessDenied = 2,
    DeviceLocked = 3,
    InvalidArgument = 4,
    TooLarge = 5,
    IoError = 6,
    Unsupported = 7,
}

public struct SecureReadResult
{
    public SecureStorageStatus Status;
    public string? Value;

    public SecureReadResult(SecureStorageStatus status, string? value)
    {
        Status = status;
        Value = value;
    }

    internal static SecureReadResult FromRaw(in native_secure_read_result_t raw)
    {
        return new SecureReadResult((SecureStorageStatus)raw.status, Marshal.PtrToStringUTF8(raw.value));
    }

    internal native_secure_read_result_t ToRaw()
    {
        var raw = new native_secure_read_result_t();
        raw.status = (int)Status;
        raw.value = Marshal.StringToCoTaskMemUTF8(Value);
        return raw;
    }

    internal static void ReleaseRaw(ref native_secure_read_result_t raw)
    {
        Marshal.FreeCoTaskMem(raw.value);
        raw.value = IntPtr.Zero;
    }
}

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

    public static bool IsSupported() => Interop.native_secure_storage_is_supported();

    public static bool IsAvailable() => Interop.native_secure_storage_is_available();

    public void SetAccessibility(SecureStorageAccessibility accessibility) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_secure_storage_set_accessibility(__h, (int)accessibility));

    public SecureStorageAccessibility Accessibility => Interop.WithHandle(this, NativeHandle, __h => (SecureStorageAccessibility)Interop.native_secure_storage_get_accessibility(__h));

    public void SetInteractionAllowed(bool isInteractionAllowed) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_secure_storage_set_interaction_allowed(__h, isInteractionAllowed));

    public bool IsInteractionAllowed => Interop.WithHandle(this, NativeHandle, __h => Interop.native_secure_storage_is_interaction_allowed(__h));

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

    public SecureReadResult Read(string key)
    {
        try
        {
            var rawResult = Interop.native_secure_storage_read(NativeHandle, key);
            var result = SecureReadResult.FromRaw(in rawResult);
            Interop.native_secure_read_result_free(ref rawResult);
            return result;
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public bool WriteBase64(string key, string base64Data) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_secure_storage_write_base64(__h, key, base64Data));

    public SecureReadResult ReadBase64(string key)
    {
        try
        {
            var rawResult = Interop.native_secure_storage_read_base64(NativeHandle, key);
            var result = SecureReadResult.FromRaw(in rawResult);
            Interop.native_secure_read_result_free(ref rawResult);
            return result;
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public string[] GetKeysWithPrefix(string prefix)
    {
        try
        {
            var rawResult = Interop.native_secure_storage_get_keys_with_prefix(NativeHandle, prefix);
            return Interop.ConsumeStringList(ref rawResult);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public string? Scope => Interop.WithHandle(this, NativeHandle, __h => Interop.ConsumeString(Interop.native_secure_storage_get_scope(__h)));

}

