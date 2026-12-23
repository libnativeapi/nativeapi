// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#nullable enable

using System;
using System.Collections.Generic;
using System.Runtime.InteropServices;
using System.Threading;
using CNativeAPI;

namespace NativeAPI;

/// <summary>Owned handle to a native LaunchAtLogin.</summary>
public sealed partial class LaunchAtLogin : IDisposable
{
    private ulong _nativeHandle;
    public ulong NativeHandle => Volatile.Read(ref _nativeHandle);
    private readonly bool _ownsHandle;
    public LaunchAtLogin(ulong nativeHandle, bool ownsHandle = true) { _nativeHandle = nativeHandle; _ownsHandle = ownsHandle; if (!ownsHandle) GC.SuppressFinalize(this); }
    ~LaunchAtLogin() => Interop.ReleaseHandle(ref _nativeHandle, _ownsHandle, true, Interop.native_launch_at_login_free);
    public void Dispose() { Interop.ReleaseHandle(ref _nativeHandle, _ownsHandle, false, Interop.native_launch_at_login_free); GC.SuppressFinalize(this); }

    /// <summary>Creates a new LaunchAtLogin; returns null if the native side failed.</summary>
    public static LaunchAtLogin? Create() => Interop.WrapOwned(Interop.native_launch_at_login_create(), static __h => new LaunchAtLogin(__h));

    /// <summary>Creates a new LaunchAtLogin; returns null if the native side failed.</summary>
    public static LaunchAtLogin? CreateWithId(string id) => Interop.WrapOwned(Interop.native_launch_at_login_create_with_id(id), static __h => new LaunchAtLogin(__h));

    /// <summary>Creates a new LaunchAtLogin; returns null if the native side failed.</summary>
    public static LaunchAtLogin? CreateWithIdAndDisplayName(string id, string displayName) => Interop.WrapOwned(Interop.native_launch_at_login_create_with_id_and_display_name(id, displayName), static __h => new LaunchAtLogin(__h));

    public static bool IsSupported() => Interop.native_launch_at_login_is_supported();

    public string? Id => Interop.WithHandle(this, NativeHandle, __h => Interop.ConsumeString(Interop.native_launch_at_login_get_id(__h)));

    public string? DisplayName => Interop.WithHandle(this, NativeHandle, __h => Interop.ConsumeString(Interop.native_launch_at_login_get_display_name(__h)));

    public bool SetDisplayName(string displayName) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_launch_at_login_set_display_name(__h, displayName));

    public bool SetProgram(string executablePath, IReadOnlyList<string> arguments)
    {
        IntPtr[]? itemsArguments = null;
        var blockArguments = IntPtr.Zero;
        try
        {
            itemsArguments = Interop.AllocUtf8Array(arguments);
            blockArguments = Interop.AllocPointerArray(itemsArguments);
            var listArguments = new native_string_list_t { items = blockArguments, count = new CLong(itemsArguments.Length) };
            var rawResult = Interop.native_launch_at_login_set_program(NativeHandle, executablePath, listArguments);
            return rawResult;
        }
        finally
        {
            if (itemsArguments is not null) Interop.FreeUtf8Array(itemsArguments);
            if (blockArguments != IntPtr.Zero) Marshal.FreeHGlobal(blockArguments);
            GC.KeepAlive(this);
        }
    }

    public string? ExecutablePath => Interop.WithHandle(this, NativeHandle, __h => Interop.ConsumeString(Interop.native_launch_at_login_get_executable_path(__h)));

    public string[] Arguments
    {
        get
        {
            try
            {
                var rawResult = Interop.native_launch_at_login_get_arguments(NativeHandle);
                return Interop.ConsumeStringList(ref rawResult);
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public bool Enable() => Interop.WithHandle(this, NativeHandle, __h => Interop.native_launch_at_login_enable(__h));

    public bool Disable() => Interop.WithHandle(this, NativeHandle, __h => Interop.native_launch_at_login_disable(__h));

    public bool IsEnabled => Interop.WithHandle(this, NativeHandle, __h => Interop.native_launch_at_login_is_enabled(__h));

}

