// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#nullable enable

using System;
using System.Collections.Generic;
using System.Runtime.InteropServices;
using System.Threading;
using CNativeAPI;

namespace NativeAPI;

public enum ShortcutScope
{
    Global = 0,
    Application = 1,
}

public struct ShortcutOptions
{
    public string? Accelerator;
    public Action? Callback;
    public string? Description;
    public ShortcutScope Scope;
    public bool Enabled;

    public ShortcutOptions(string? accelerator, Action? callback, string? description, ShortcutScope scope, bool enabled)
    {
        Accelerator = accelerator;
        Callback = callback;
        Description = description;
        Scope = scope;
        Enabled = enabled;
    }

    internal static ShortcutOptions FromRaw(in native_shortcut_options_t raw)
    {
        return new ShortcutOptions(Marshal.PtrToStringUTF8(raw.accelerator), null, Marshal.PtrToStringUTF8(raw.description), (ShortcutScope)raw.scope, raw.enabled != 0);
    }

    internal native_shortcut_options_t ToRaw()
    {
        var raw = new native_shortcut_options_t();
        raw.accelerator = Marshal.StringToCoTaskMemUTF8(Accelerator);
        if (Callback is { } callbackBody)
        {
            ShortcutOptionsCallbackNativeCallback callbackNative = (userData) => { try { callbackBody(); } catch (Exception) { } };
            raw.callback = Marshal.GetFunctionPointerForDelegate(callbackNative);
            raw.callback_user_data = CallbackKeeper.Hold(callbackNative);
            raw.callback_release_user_data = CallbackKeeper.ReleasePointer;
        }
        raw.description = Marshal.StringToCoTaskMemUTF8(Description);
        raw.scope = (int)Scope;
        raw.enabled = (byte)(Enabled ? 1 : 0);
        return raw;
    }

    internal static void ReleaseRaw(ref native_shortcut_options_t raw)
    {
        Marshal.FreeCoTaskMem(raw.accelerator);
        raw.accelerator = IntPtr.Zero;
        Marshal.FreeCoTaskMem(raw.description);
        raw.description = IntPtr.Zero;
    }
}

/// <summary>One ShortcutEvent, in its concrete form.</summary>
public abstract record ShortcutEvent
{
    private ShortcutEvent() { }

    public sealed record Activated(uint ShortcutId, string? Accelerator) : ShortcutEvent;
    public sealed record Registered(uint ShortcutId, string? Accelerator) : ShortcutEvent;
    public sealed record Unregistered(uint ShortcutId, string? Accelerator) : ShortcutEvent;
    public sealed record RegistrationFailed(uint ShortcutId, string? Accelerator, string? ErrorMessage) : ShortcutEvent;
    public sealed record Released(uint ShortcutId, string? Accelerator) : ShortcutEvent;

    internal static ShortcutEvent? FromRaw(in native_shortcut_event_t raw)
    {
        switch (raw.type)
        {
            case 0: return new Activated(raw.shortcut_id, Marshal.PtrToStringUTF8(raw.accelerator));
            case 1: return new Registered(raw.shortcut_id, Marshal.PtrToStringUTF8(raw.accelerator));
            case 2: return new Unregistered(raw.shortcut_id, Marshal.PtrToStringUTF8(raw.accelerator));
            case 3: return new RegistrationFailed(raw.shortcut_id, Marshal.PtrToStringUTF8(raw.accelerator), Marshal.PtrToStringUTF8(raw.data.registration_failed.error_message));
            case 4: return new Released(raw.shortcut_id, Marshal.PtrToStringUTF8(raw.accelerator));
            default: return null;
        }
    }
}

/// <summary>Owned handle to a native Shortcut.</summary>
public sealed partial class Shortcut : IDisposable
{
    private ulong _nativeHandle;
    public ulong NativeHandle => Volatile.Read(ref _nativeHandle);
    private readonly bool _ownsHandle;

    public Shortcut(ulong nativeHandle, bool ownsHandle = true)
    {
        _nativeHandle = nativeHandle;
        _ownsHandle = ownsHandle;
        if (!ownsHandle)
        {
            GC.SuppressFinalize(this);
        }
    }

    ~Shortcut() => ReleaseHandle(finalizing: true);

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
                Interop.native_shortcut_free(handle);
            }
        }
    }

    /// <summary>Creates a new Shortcut; returns null if the native side failed.</summary>
    public static Shortcut? CreateWithIdAndOptions(uint id, ShortcutOptions options)
    {
        native_shortcut_options_t rawOptions = default;
        var hasRawOptions = false;
        try
        {
            rawOptions = options.ToRaw();
            hasRawOptions = true;
            var handle = Interop.native_shortcut_create_with_id_and_options(id, rawOptions);
            return handle == 0 ? null : new Shortcut(handle);
        }
        finally
        {
            if (hasRawOptions) ShortcutOptions.ReleaseRaw(ref rawOptions);
        }
    }

    /// <summary>Creates a new Shortcut; returns null if the native side failed.</summary>
    public static Shortcut? CreateWithIdAndAcceleratorAndCallback(uint id, string accelerator, Action callback)
    {
        ShortcutCreateWithIdAndAcceleratorAndCallbackCallbackNativeCallback nativeCallback = (userData) => { try { callback(); } catch (Exception) { } };
        var handle = Interop.native_shortcut_create_with_id_and_accelerator_and_callback(id, accelerator, nativeCallback, CallbackKeeper.Hold(nativeCallback), CallbackKeeper.Release);
        return handle == 0 ? null : new Shortcut(handle);
    }

    public uint Id
    {
        get
        {
            try
            {
                var rawResult = Interop.native_shortcut_get_id(NativeHandle);
                return rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public string? Accelerator
    {
        get
        {
            try
            {
                var rawResult = Interop.native_shortcut_get_accelerator(NativeHandle);
                return Interop.ConsumeString(rawResult);
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public string? RegistrationKey
    {
        get
        {
            try
            {
                var rawResult = Interop.native_shortcut_get_registration_key(NativeHandle);
                return Interop.ConsumeString(rawResult);
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public string? TriggerDescription
    {
        get
        {
            try
            {
                var rawResult = Interop.native_shortcut_get_trigger_description(NativeHandle);
                return Interop.ConsumeString(rawResult);
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public string? Description
    {
        get
        {
            try
            {
                var rawResult = Interop.native_shortcut_get_description(NativeHandle);
                return Interop.ConsumeString(rawResult);
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public void SetDescription(string description)
    {
        try
        {
            Interop.native_shortcut_set_description(NativeHandle, description);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public ShortcutScope Scope
    {
        get
        {
            try
            {
                var rawResult = Interop.native_shortcut_get_scope(NativeHandle);
                return (ShortcutScope)rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public void SetEnabled(bool enabled)
    {
        try
        {
            Interop.native_shortcut_set_enabled(NativeHandle, enabled);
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
                var rawResult = Interop.native_shortcut_is_enabled(NativeHandle);
                return rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public void Invoke()
    {
        try
        {
            Interop.native_shortcut_invoke(NativeHandle);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public void SetCallback(Action callback)
    {
        try
        {
            ShortcutSetCallbackCallbackNativeCallback nativeCallback = (userData) => { try { callback(); } catch (Exception) { } };
            Interop.native_shortcut_set_callback(NativeHandle, nativeCallback, CallbackKeeper.Hold(nativeCallback), CallbackKeeper.Release);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

}

