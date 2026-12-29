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
    public Preferences(ulong nativeHandle, bool ownsHandle = true) { _nativeHandle = nativeHandle; _ownsHandle = ownsHandle; if (!ownsHandle) GC.SuppressFinalize(this); }
    ~Preferences() => Interop.ReleaseHandle(ref _nativeHandle, _ownsHandle, true, Interop.native_preferences_free);
    public void Dispose() { Interop.ReleaseHandle(ref _nativeHandle, _ownsHandle, false, Interop.native_preferences_free); GC.SuppressFinalize(this); }

    /// <summary>Creates a new Preferences; returns null if the native side failed.</summary>
    public static Preferences? Create() => Interop.WrapOwned(Interop.native_preferences_create(), static __h => new Preferences(__h));

    /// <summary>Creates a new Preferences; returns null if the native side failed.</summary>
    public static Preferences? CreateWithScope(string scope) => Interop.WrapOwned(Interop.native_preferences_create_with_scope(scope), static __h => new Preferences(__h));

    public static bool IsSupported() => Interop.native_preferences_is_supported();

    public bool Set(string key, string value) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_preferences_set(__h, key, value));

    public string? Get(string key, string defaultValue) => Interop.WithHandle(this, NativeHandle, __h => Interop.ConsumeString(Interop.native_preferences_get(__h, key, defaultValue)));

    public string? GetOptional(string key) => Interop.WithHandle(this, NativeHandle, __h => Interop.ConsumeString(Interop.native_preferences_get_optional(__h, key)));

    public bool Remove(string key) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_preferences_remove(__h, key));

    public bool Clear() => Interop.WithHandle(this, NativeHandle, __h => Interop.native_preferences_clear(__h));

    public bool Contains(string key) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_preferences_contains(__h, key));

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

    public ulong Size => Interop.WithHandle(this, NativeHandle, __h => (ulong)Interop.native_preferences_get_size(__h).Value);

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

    public string? Scope => Interop.WithHandle(this, NativeHandle, __h => Interop.ConsumeString(Interop.native_preferences_get_scope(__h)));

}

