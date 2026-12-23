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
    public Shortcut(ulong nativeHandle, bool ownsHandle = true) { _nativeHandle = nativeHandle; _ownsHandle = ownsHandle; if (!ownsHandle) GC.SuppressFinalize(this); }
    ~Shortcut() => Interop.ReleaseHandle(ref _nativeHandle, _ownsHandle, true, Interop.native_shortcut_free);
    public void Dispose() { Interop.ReleaseHandle(ref _nativeHandle, _ownsHandle, false, Interop.native_shortcut_free); GC.SuppressFinalize(this); }

    /// <summary>Creates a new Shortcut; returns null if the native side failed.</summary>
    public static Shortcut? CreateWithIdAndOptions(uint id, ShortcutOptions options)
    {
        native_shortcut_options_t rawOptions = default;
        var hasRawOptions = false;
        try
        {
            rawOptions = options.ToRaw();
            hasRawOptions = true;
            return Interop.WrapOwned(Interop.native_shortcut_create_with_id_and_options(id, rawOptions), static __h => new Shortcut(__h));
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
        return Interop.WrapOwned(Interop.native_shortcut_create_with_id_and_accelerator_and_callback(id, accelerator, nativeCallback, CallbackKeeper.Hold(nativeCallback), CallbackKeeper.Release), static __h => new Shortcut(__h));
    }

    public uint Id => Interop.WithHandle(this, NativeHandle, __h => Interop.native_shortcut_get_id(__h));

    public string? Accelerator => Interop.WithHandle(this, NativeHandle, __h => Interop.ConsumeString(Interop.native_shortcut_get_accelerator(__h)));

    public string? RegistrationKey => Interop.WithHandle(this, NativeHandle, __h => Interop.ConsumeString(Interop.native_shortcut_get_registration_key(__h)));

    public string? TriggerDescription => Interop.WithHandle(this, NativeHandle, __h => Interop.ConsumeString(Interop.native_shortcut_get_trigger_description(__h)));

    public string? Description => Interop.WithHandle(this, NativeHandle, __h => Interop.ConsumeString(Interop.native_shortcut_get_description(__h)));

    public void SetDescription(string description) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_shortcut_set_description(__h, description));

    public ShortcutScope Scope => Interop.WithHandle(this, NativeHandle, __h => (ShortcutScope)Interop.native_shortcut_get_scope(__h));

    public void SetEnabled(bool enabled) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_shortcut_set_enabled(__h, enabled));

    public bool IsEnabled => Interop.WithHandle(this, NativeHandle, __h => Interop.native_shortcut_is_enabled(__h));

    public void Invoke() => Interop.WithHandle(this, NativeHandle, __h => Interop.native_shortcut_invoke(__h));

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

