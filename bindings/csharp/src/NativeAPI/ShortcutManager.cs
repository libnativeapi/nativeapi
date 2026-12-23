// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#nullable enable

using System;
using System.Collections.Generic;
using System.Runtime.InteropServices;
using System.Threading;
using CNativeAPI;

namespace NativeAPI;

public sealed partial class ShortcutManager
{
    /// <summary>The shared instance backed by the native singleton.</summary>
    public static ShortcutManager Shared { get; } = new ShortcutManager();
    private ShortcutManager() { }

    public bool IsSupported() => Interop.native_shortcut_manager_is_supported();

    public Shortcut? RegisterWithAcceleratorAndCallback(string accelerator, Action callback)
    {
        ShortcutManagerRegisterWithAcceleratorAndCallbackCallbackNativeCallback nativeCallback = (userData) => { try { callback(); } catch (Exception) { } };
        var rawResult = Interop.native_shortcut_manager_register_with_accelerator_and_callback(accelerator, nativeCallback, CallbackKeeper.Hold(nativeCallback), CallbackKeeper.Release);
        return rawResult == 0 ? null : new Shortcut(rawResult);
    }

    public Shortcut? RegisterWithOptions(ShortcutOptions options)
    {
        native_shortcut_options_t rawOptions = default;
        var hasRawOptions = false;
        try
        {
            rawOptions = options.ToRaw();
            hasRawOptions = true;
            var rawResult = Interop.native_shortcut_manager_register_with_options(rawOptions);
            return rawResult == 0 ? null : new Shortcut(rawResult);
        }
        finally
        {
            if (hasRawOptions) ShortcutOptions.ReleaseRaw(ref rawOptions);
        }
    }

    public uint RequestRegistration(ShortcutOptions options, string registrationKey)
    {
        native_shortcut_options_t rawOptions = default;
        var hasRawOptions = false;
        try
        {
            rawOptions = options.ToRaw();
            hasRawOptions = true;
            var rawResult = Interop.native_shortcut_manager_request_registration(rawOptions, registrationKey);
            return rawResult;
        }
        finally
        {
            if (hasRawOptions) ShortcutOptions.ReleaseRaw(ref rawOptions);
        }
    }

    public bool CancelRegistration(uint requestId) => Interop.native_shortcut_manager_cancel_registration(requestId);

    public ulong CancelPendingRegistrations(string registrationKeyPrefix) => (ulong)Interop.native_shortcut_manager_cancel_pending_registrations(registrationKeyPrefix).Value;

    public bool IsRegistrationPending(uint requestId) => Interop.native_shortcut_manager_is_registration_pending(requestId);

    public bool UnregisterWithId(uint id) => Interop.native_shortcut_manager_unregister_with_id(id);

    public bool UnregisterWithAccelerator(string accelerator) => Interop.native_shortcut_manager_unregister_with_accelerator(accelerator);

    public int UnregisterAll() => Interop.native_shortcut_manager_unregister_all();

    public Shortcut? GetWithId(uint id) => Interop.WrapOwned(Interop.native_shortcut_manager_get_with_id(id), static __h => new Shortcut(__h));

    public Shortcut? GetWithAccelerator(string accelerator) => Interop.WrapOwned(Interop.native_shortcut_manager_get_with_accelerator(accelerator), static __h => new Shortcut(__h));

    public Shortcut[] GetAll()
    {
        var rawResult = Interop.native_shortcut_manager_get_all();
        var count = rawResult.shortcuts == IntPtr.Zero ? 0 : checked((int)rawResult.count.Value);
        var items = new Shortcut[count];
        for (var i = 0; i < count; i++)
        {
            items[i] = new Shortcut((ulong)Marshal.ReadInt64(rawResult.shortcuts, i * 8));
        }
        // The handles now belong to `items`; free just the array.
        Interop.native_shortcut_list_release(ref rawResult);
        return items;
    }

    public Shortcut[] GetByScope(ShortcutScope scope)
    {
        var rawResult = Interop.native_shortcut_manager_get_by_scope((int)scope);
        var count = rawResult.shortcuts == IntPtr.Zero ? 0 : checked((int)rawResult.count.Value);
        var items = new Shortcut[count];
        for (var i = 0; i < count; i++)
        {
            items[i] = new Shortcut((ulong)Marshal.ReadInt64(rawResult.shortcuts, i * 8));
        }
        // The handles now belong to `items`; free just the array.
        Interop.native_shortcut_list_release(ref rawResult);
        return items;
    }

    public bool IsAvailable(string accelerator) => Interop.native_shortcut_manager_is_available(accelerator);

    public bool IsValidAccelerator(string accelerator) => Interop.native_shortcut_manager_is_valid_accelerator(accelerator);

    public void SetEnabled(bool enabled) => Interop.native_shortcut_manager_set_enabled(enabled);

    public bool IsEnabled() => Interop.native_shortcut_manager_is_enabled();

    public void EmitShortcutActivated(uint id, string accelerator) => Interop.native_shortcut_manager_emit_shortcut_activated(id, accelerator);

    /// <summary>Registers <paramref name="callback"/> for every ShortcutEvent this ShortcutManager emits.</summary>
    /// <remarks>
    /// The delegate is kept alive until the listener is removed or its emitter
    /// destroyed; the core releases it then.
    /// </remarks>
    public ulong AddListener(Action<ShortcutEvent> callback)
    {
        ShortcutEventNativeCallback native = (evt, userData) =>
        {
            try
            {
                if (evt == IntPtr.Zero)
                {
                    return;
                }
                var value = ShortcutEvent.FromRaw(Marshal.PtrToStructure<native_shortcut_event_t>(evt));
                if (value is not null)
                {
                    callback(value);
                }
            }
            catch (Exception)
            {
            }
        };
        return Interop.native_shortcut_manager_add_listener(native, CallbackKeeper.Hold(native), CallbackKeeper.Release);
    }

    /// <summary>Unregisters a listener. Returns false if unknown.</summary>
    public bool RemoveListener(ulong listenerId)
    {
        return Interop.native_shortcut_manager_remove_listener(listenerId);
    }

}

