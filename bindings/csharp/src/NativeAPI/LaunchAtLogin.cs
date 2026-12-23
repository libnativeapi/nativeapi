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

    public LaunchAtLogin(ulong nativeHandle, bool ownsHandle = true)
    {
        _nativeHandle = nativeHandle;
        _ownsHandle = ownsHandle;
        if (!ownsHandle)
        {
            GC.SuppressFinalize(this);
        }
    }

    ~LaunchAtLogin() => ReleaseHandle(finalizing: true);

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
                Interop.native_launch_at_login_free(handle);
            }
        }
    }

    /// <summary>Creates a new LaunchAtLogin; returns null if the native side failed.</summary>
    public static LaunchAtLogin? Create()
    {
        var handle = Interop.native_launch_at_login_create();
        return handle == 0 ? null : new LaunchAtLogin(handle);
    }

    /// <summary>Creates a new LaunchAtLogin; returns null if the native side failed.</summary>
    public static LaunchAtLogin? CreateWithId(string id)
    {
        var handle = Interop.native_launch_at_login_create_with_id(id);
        return handle == 0 ? null : new LaunchAtLogin(handle);
    }

    /// <summary>Creates a new LaunchAtLogin; returns null if the native side failed.</summary>
    public static LaunchAtLogin? CreateWithIdAndDisplayName(string id, string displayName)
    {
        var handle = Interop.native_launch_at_login_create_with_id_and_display_name(id, displayName);
        return handle == 0 ? null : new LaunchAtLogin(handle);
    }

    public static bool IsSupported()
    {
        var rawResult = Interop.native_launch_at_login_is_supported();
        return rawResult;
    }

    public string? Id
    {
        get
        {
            try
            {
                var rawResult = Interop.native_launch_at_login_get_id(NativeHandle);
                return Interop.ConsumeString(rawResult);
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public string? DisplayName
    {
        get
        {
            try
            {
                var rawResult = Interop.native_launch_at_login_get_display_name(NativeHandle);
                return Interop.ConsumeString(rawResult);
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public bool SetDisplayName(string displayName)
    {
        try
        {
            var rawResult = Interop.native_launch_at_login_set_display_name(NativeHandle, displayName);
            return rawResult;
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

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

    public string? ExecutablePath
    {
        get
        {
            try
            {
                var rawResult = Interop.native_launch_at_login_get_executable_path(NativeHandle);
                return Interop.ConsumeString(rawResult);
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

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

    public bool Enable()
    {
        try
        {
            var rawResult = Interop.native_launch_at_login_enable(NativeHandle);
            return rawResult;
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public bool Disable()
    {
        try
        {
            var rawResult = Interop.native_launch_at_login_disable(NativeHandle);
            return rawResult;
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
                var rawResult = Interop.native_launch_at_login_is_enabled(NativeHandle);
                return rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

}

