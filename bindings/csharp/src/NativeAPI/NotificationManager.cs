// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#nullable enable

using System;
using System.Collections.Generic;
using System.Runtime.InteropServices;
using System.Threading;
using CNativeAPI;

namespace NativeAPI;

public enum NotificationShortcutPolicy
{
    RequireCreate = 0,
    RequireNoCreate = 1,
    Ignore = 2,
}

public enum NotificationCloseReason
{
    Unknown = 0,
    UserCanceled = 1,
    TimedOut = 2,
}

/// <summary>One NotificationEvent, in its concrete form.</summary>
public abstract record NotificationEvent
{
    private NotificationEvent() { }

    public sealed record Activated(string? Argument) : NotificationEvent;
    public sealed record Shown(string? Tag) : NotificationEvent;
    public sealed record Closed(string? Tag, NotificationCloseReason Reason) : NotificationEvent;
    public sealed record Failed(string? Tag, string? Message) : NotificationEvent;

    internal static NotificationEvent? FromRaw(in native_notification_event_t raw)
    {
        switch (raw.type)
        {
            case 0: return new Activated(Marshal.PtrToStringUTF8(raw.data.activated.argument));
            case 1: return new Shown(Marshal.PtrToStringUTF8(raw.data.shown.tag));
            case 2: return new Closed(Marshal.PtrToStringUTF8(raw.data.closed.tag), (NotificationCloseReason)raw.data.closed.reason);
            case 3: return new Failed(Marshal.PtrToStringUTF8(raw.data.failed.tag), Marshal.PtrToStringUTF8(raw.data.failed.message));
            default: return null;
        }
    }
}

public sealed partial class NotificationManager
{
    /// <summary>The shared instance backed by the native singleton.</summary>
    public static NotificationManager Shared { get; } = new NotificationManager();

    private NotificationManager() { }

    public bool IsSupported()
    {
        var rawResult = Interop.native_notification_manager_is_supported();
        return rawResult;
    }

    public bool Initialize()
    {
        var rawResult = Interop.native_notification_manager_initialize();
        return rawResult;
    }

    public bool InitializeForApp(string appName, NotificationShortcutPolicy shortcutPolicy)
    {
        var rawResult = Interop.native_notification_manager_initialize_for_app(appName, (int)shortcutPolicy);
        return rawResult;
    }

    public void Shutdown()
    {
        Interop.native_notification_manager_shutdown();
    }

    public bool Show(string title, string message, string tag, string buttonLabel)
    {
        var rawResult = Interop.native_notification_manager_show(title, message, tag, buttonLabel);
        return rawResult;
    }

    public bool ShowLocal(string tag, string title, string subtitle, string message, bool isSilent, IReadOnlyList<string> actions)
    {
        IntPtr[]? itemsActions = null;
        var blockActions = IntPtr.Zero;
        try
        {
            itemsActions = Interop.AllocUtf8Array(actions);
            blockActions = Interop.AllocPointerArray(itemsActions);
            var listActions = new native_string_list_t { items = blockActions, count = new CLong(itemsActions.Length) };
            var rawResult = Interop.native_notification_manager_show_local(tag, title, subtitle, message, isSilent, listActions);
            return rawResult;
        }
        finally
        {
            if (itemsActions is not null) Interop.FreeUtf8Array(itemsActions);
            if (blockActions != IntPtr.Zero) Marshal.FreeHGlobal(blockActions);
        }
    }

    public bool Remove(string tag)
    {
        var rawResult = Interop.native_notification_manager_remove(tag);
        return rawResult;
    }

    public string? GetLastError()
    {
        var rawResult = Interop.native_notification_manager_get_last_error();
        return Interop.ConsumeString(rawResult);
    }

    /// <summary>Registers <paramref name="callback"/> for every NotificationEvent this NotificationManager emits.</summary>
    /// <remarks>
    /// The delegate is kept alive until the listener is removed or its emitter
    /// destroyed; the core releases it then.
    /// </remarks>
    public ulong AddListener(Action<NotificationEvent> callback)
    {
        NotificationEventNativeCallback native = (evt, userData) =>
        {
            try
            {
                if (evt == IntPtr.Zero)
                {
                    return;
                }
                var value = NotificationEvent.FromRaw(Marshal.PtrToStructure<native_notification_event_t>(evt));
                if (value is not null)
                {
                    callback(value);
                }
            }
            catch (Exception)
            {
            }
        };
        return Interop.native_notification_manager_add_listener(native, CallbackKeeper.Hold(native), CallbackKeeper.Release);
    }

    /// <summary>Unregisters a listener. Returns false if unknown.</summary>
    public bool RemoveListener(ulong listenerId)
    {
        return Interop.native_notification_manager_remove_listener(listenerId);
    }

}

