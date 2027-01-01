// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#nullable enable

using System;
using System.Collections.Generic;
using System.Runtime.InteropServices;
using System.Threading;
using CNativeAPI;

namespace NativeAPI;

/// <summary>Owned handle to a native FileLock.</summary>
public sealed partial class FileLock : IDisposable
{
    private ulong _nativeHandle;
    public ulong NativeHandle => Volatile.Read(ref _nativeHandle);
    private readonly bool _ownsHandle;
    public FileLock(ulong nativeHandle, bool ownsHandle = true) { _nativeHandle = nativeHandle; _ownsHandle = ownsHandle; if (!ownsHandle) GC.SuppressFinalize(this); }
    ~FileLock() => Interop.ReleaseHandle(ref _nativeHandle, _ownsHandle, true, Interop.native_file_lock_free);
    public void Dispose() { Interop.ReleaseHandle(ref _nativeHandle, _ownsHandle, false, Interop.native_file_lock_free); GC.SuppressFinalize(this); }

    /// <summary>Creates a new FileLock; returns null if the native side failed.</summary>
    public static FileLock? Create(string path) => Interop.WrapOwned(Interop.native_file_lock_create(path), static __h => new FileLock(__h));

    public static bool IsSupported() => Interop.native_file_lock_is_supported();

    public uint Id => Interop.WithHandle(this, NativeHandle, __h => Interop.native_file_lock_get_id(__h));

    public string? Path => Interop.WithHandle(this, NativeHandle, __h => Interop.ConsumeString(Interop.native_file_lock_get_path(__h)));

    public bool Lock() => Interop.WithHandle(this, NativeHandle, __h => Interop.native_file_lock_lock(__h));

    public bool TryLock() => Interop.WithHandle(this, NativeHandle, __h => Interop.native_file_lock_try_lock(__h));

    public bool Unlock() => Interop.WithHandle(this, NativeHandle, __h => Interop.native_file_lock_unlock(__h));

    public bool IsLocked => Interop.WithHandle(this, NativeHandle, __h => Interop.native_file_lock_is_locked(__h));

}

