// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#nullable enable

using System;
using System.Collections.Generic;
using System.Runtime.InteropServices;
using System.Threading;
using CNativeAPI;

namespace NativeAPI;

public sealed partial class WindowManager
{
    /// <summary>The shared instance backed by the native singleton.</summary>
    public static WindowManager Shared { get; } = new WindowManager();
    private WindowManager() { }

    public Window? Get(uint id) => Interop.WrapOwned(Interop.native_window_manager_get(id), static __h => new Window(__h));

    public Window[] GetAll()
    {
        var rawResult = Interop.native_window_manager_get_all();
        var count = rawResult.windows == IntPtr.Zero ? 0 : checked((int)rawResult.count.Value);
        var items = new Window[count];
        for (var i = 0; i < count; i++)
        {
            items[i] = new Window((ulong)Marshal.ReadInt64(rawResult.windows, i * 8));
        }
        // The handles now belong to `items`; free just the array.
        Interop.native_window_list_release(ref rawResult);
        return items;
    }

    public Window? GetCurrent() => Interop.WrapOwned(Interop.native_window_manager_get_current(), static __h => new Window(__h));

    public Window? GetFocused() => Interop.WrapOwned(Interop.native_window_manager_get_focused(), static __h => new Window(__h));

    public Window? GetKeyWindow() => Interop.WrapOwned(Interop.native_window_manager_get_key_window(), static __h => new Window(__h));

    public Window? GetMainWindow() => Interop.WrapOwned(Interop.native_window_manager_get_main_window(), static __h => new Window(__h));

    public Window? GetWindowAtPoint(Point point, uint excludedWindowId)
    {
        var rawPoint = point.ToRaw();
        var rawResult = Interop.native_window_manager_get_window_at_point(rawPoint, excludedWindowId);
        return rawResult == 0 ? null : new Window(rawResult);
    }

    public void SetWillShowHook(Action<uint>? hook)
    {
        WindowManagerSetWillShowHookHookNativeCallback? nativeHook = null;
        if (hook is { } bodyHook)
        {
            nativeHook = (arg0, userData) => { try { bodyHook(arg0); } catch (Exception) { } };
        }
        Interop.native_window_manager_set_will_show_hook(nativeHook, CallbackKeeper.Hold(nativeHook), CallbackKeeper.Release);
    }

    public void SetWillHideHook(Action<uint>? hook)
    {
        WindowManagerSetWillHideHookHookNativeCallback? nativeHook = null;
        if (hook is { } bodyHook)
        {
            nativeHook = (arg0, userData) => { try { bodyHook(arg0); } catch (Exception) { } };
        }
        Interop.native_window_manager_set_will_hide_hook(nativeHook, CallbackKeeper.Hold(nativeHook), CallbackKeeper.Release);
    }

    public bool HasWillShowHook() => Interop.native_window_manager_has_will_show_hook();

    public bool HasWillHideHook() => Interop.native_window_manager_has_will_hide_hook();

    public void HandleWillShow(uint id) => Interop.native_window_manager_handle_will_show(id);

    public void HandleWillHide(uint id) => Interop.native_window_manager_handle_will_hide(id);

    public bool CallOriginalShow(uint id) => Interop.native_window_manager_call_original_show(id);

    public bool CallOriginalHide(uint id) => Interop.native_window_manager_call_original_hide(id);

    /// <summary>Registers <paramref name="callback"/> for every WindowEvent this WindowManager emits.</summary>
    /// <remarks>
    /// The delegate is kept alive until the listener is removed or its emitter
    /// destroyed; the core releases it then.
    /// </remarks>
    public ulong AddListener(Action<WindowEvent> callback)
    {
        WindowEventNativeCallback native = (evt, userData) =>
        {
            try
            {
                if (evt == IntPtr.Zero)
                {
                    return;
                }
                var value = WindowEvent.FromRaw(Marshal.PtrToStructure<native_window_event_t>(evt));
                if (value is not null)
                {
                    callback(value);
                }
            }
            catch (Exception)
            {
            }
        };
        return Interop.native_window_manager_add_listener(native, CallbackKeeper.Hold(native), CallbackKeeper.Release);
    }

    /// <summary>Unregisters a listener. Returns false if unknown.</summary>
    public bool RemoveListener(ulong listenerId)
    {
        return Interop.native_window_manager_remove_listener(listenerId);
    }

}

