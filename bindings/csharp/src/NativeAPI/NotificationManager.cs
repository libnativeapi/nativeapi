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

public enum NotificationPermissionStatus
{
    NotDetermined = 0,
    Granted = 1,
    Denied = 2,
    PermanentlyDenied = 3,
    Provisional = 4,
    Unsupported = 5,
}

public enum NotificationImportance
{
    Default = 0,
    Min = 1,
    Low = 2,
    High = 3,
}

public struct NotificationPermissionOptions
{
    public bool AllowAlert;
    public bool AllowSound;
    public bool AllowBadge;
    public bool AllowProvisional;

    public NotificationPermissionOptions(bool allowAlert, bool allowSound, bool allowBadge, bool allowProvisional)
    {
        AllowAlert = allowAlert;
        AllowSound = allowSound;
        AllowBadge = allowBadge;
        AllowProvisional = allowProvisional;
    }

    internal static NotificationPermissionOptions FromRaw(in native_notification_permission_options_t raw)
    {
        return new NotificationPermissionOptions(raw.allow_alert != 0, raw.allow_sound != 0, raw.allow_badge != 0, raw.allow_provisional != 0);
    }

    internal native_notification_permission_options_t ToRaw()
    {
        var raw = new native_notification_permission_options_t();
        raw.allow_alert = (byte)(AllowAlert ? 1 : 0);
        raw.allow_sound = (byte)(AllowSound ? 1 : 0);
        raw.allow_badge = (byte)(AllowBadge ? 1 : 0);
        raw.allow_provisional = (byte)(AllowProvisional ? 1 : 0);
        return raw;
    }
}

public struct NotificationPermissionResult
{
    public NotificationPermissionStatus Status;

    public NotificationPermissionResult(NotificationPermissionStatus status)
    {
        Status = status;
    }

    internal static NotificationPermissionResult FromRaw(in native_notification_permission_result_t raw)
    {
        return new NotificationPermissionResult((NotificationPermissionStatus)raw.status);
    }

    internal native_notification_permission_result_t ToRaw()
    {
        var raw = new native_notification_permission_result_t();
        raw.status = (int)Status;
        return raw;
    }
}

public struct NotificationChannel
{
    public string? Id;
    public string? Name;
    public string? Description;
    public NotificationImportance Importance;
    public bool EnableSound;
    public bool EnableVibration;
    public bool ShowBadge;

    public NotificationChannel(string? id, string? name, string? description, NotificationImportance importance, bool enableSound, bool enableVibration, bool showBadge)
    {
        Id = id;
        Name = name;
        Description = description;
        Importance = importance;
        EnableSound = enableSound;
        EnableVibration = enableVibration;
        ShowBadge = showBadge;
    }

    internal static NotificationChannel FromRaw(in native_notification_channel_t raw)
    {
        return new NotificationChannel(Marshal.PtrToStringUTF8(raw.id), Marshal.PtrToStringUTF8(raw.name), Marshal.PtrToStringUTF8(raw.description), (NotificationImportance)raw.importance, raw.enable_sound != 0, raw.enable_vibration != 0, raw.show_badge != 0);
    }

    internal native_notification_channel_t ToRaw()
    {
        var raw = new native_notification_channel_t();
        raw.id = Marshal.StringToCoTaskMemUTF8(Id);
        raw.name = Marshal.StringToCoTaskMemUTF8(Name);
        raw.description = Marshal.StringToCoTaskMemUTF8(Description);
        raw.importance = (int)Importance;
        raw.enable_sound = (byte)(EnableSound ? 1 : 0);
        raw.enable_vibration = (byte)(EnableVibration ? 1 : 0);
        raw.show_badge = (byte)(ShowBadge ? 1 : 0);
        return raw;
    }

    internal static void ReleaseRaw(ref native_notification_channel_t raw)
    {
        Marshal.FreeCoTaskMem(raw.id);
        raw.id = IntPtr.Zero;
        Marshal.FreeCoTaskMem(raw.name);
        raw.name = IntPtr.Zero;
        Marshal.FreeCoTaskMem(raw.description);
        raw.description = IntPtr.Zero;
    }
}

public struct NotificationRequest
{
    public string? Tag;
    public string? Title;
    public string? Subtitle;
    public string? Body;
    public string? ChannelId;
    public string? Payload;
    public string[] Actions;
    public bool IsSilent;
    public int BadgeNumber;
    public long DelayMs;

    public NotificationRequest(string? tag, string? title, string? subtitle, string? body, string? channelId, string? payload, string[] actions, bool isSilent, int badgeNumber, long delayMs)
    {
        Tag = tag;
        Title = title;
        Subtitle = subtitle;
        Body = body;
        ChannelId = channelId;
        Payload = payload;
        Actions = actions;
        IsSilent = isSilent;
        BadgeNumber = badgeNumber;
        DelayMs = delayMs;
    }

    internal static NotificationRequest FromRaw(in native_notification_request_t raw)
    {
        return new NotificationRequest(Marshal.PtrToStringUTF8(raw.tag), Marshal.PtrToStringUTF8(raw.title), Marshal.PtrToStringUTF8(raw.subtitle), Marshal.PtrToStringUTF8(raw.body), Marshal.PtrToStringUTF8(raw.channel_id), Marshal.PtrToStringUTF8(raw.payload), Interop.ReadStringList(in raw.actions), raw.is_silent != 0, raw.badge_number, raw.delay_ms);
    }

    internal native_notification_request_t ToRaw()
    {
        var raw = new native_notification_request_t();
        raw.tag = Marshal.StringToCoTaskMemUTF8(Tag);
        raw.title = Marshal.StringToCoTaskMemUTF8(Title);
        raw.subtitle = Marshal.StringToCoTaskMemUTF8(Subtitle);
        raw.body = Marshal.StringToCoTaskMemUTF8(Body);
        raw.channel_id = Marshal.StringToCoTaskMemUTF8(ChannelId);
        raw.payload = Marshal.StringToCoTaskMemUTF8(Payload);
        var actionsValues = Actions ?? Array.Empty<string>();
        raw.actions.count = new CLong(actionsValues.Length);
        raw.actions.items = Marshal.AllocCoTaskMem(IntPtr.Size * actionsValues.Length);
        for (var i = 0; i < actionsValues.Length; ++i) Marshal.WriteIntPtr(raw.actions.items, i * IntPtr.Size, Marshal.StringToCoTaskMemUTF8(actionsValues[i]));
        raw.is_silent = (byte)(IsSilent ? 1 : 0);
        raw.badge_number = BadgeNumber;
        raw.delay_ms = DelayMs;
        return raw;
    }

    internal static void ReleaseRaw(ref native_notification_request_t raw)
    {
        Marshal.FreeCoTaskMem(raw.tag);
        raw.tag = IntPtr.Zero;
        Marshal.FreeCoTaskMem(raw.title);
        raw.title = IntPtr.Zero;
        Marshal.FreeCoTaskMem(raw.subtitle);
        raw.subtitle = IntPtr.Zero;
        Marshal.FreeCoTaskMem(raw.body);
        raw.body = IntPtr.Zero;
        Marshal.FreeCoTaskMem(raw.channel_id);
        raw.channel_id = IntPtr.Zero;
        Marshal.FreeCoTaskMem(raw.payload);
        raw.payload = IntPtr.Zero;
        for (var i = 0; i < (int)raw.actions.count.Value; ++i) Marshal.FreeCoTaskMem(Marshal.ReadIntPtr(raw.actions.items, i * IntPtr.Size));
        Marshal.FreeCoTaskMem(raw.actions.items);
        raw.actions = default;
    }
}

/// <summary>One NotificationEvent, in its concrete form.</summary>
public abstract record NotificationEvent
{
    private NotificationEvent() { }

    public sealed record Activated(string? Argument, string? Tag, int ActionIndex, string? Payload) : NotificationEvent;
    public sealed record Shown(string? Tag) : NotificationEvent;
    public sealed record Closed(string? Tag, NotificationCloseReason Reason) : NotificationEvent;
    public sealed record Failed(string? Tag, string? Message) : NotificationEvent;

    internal static NotificationEvent? FromRaw(in native_notification_event_t raw)
    {
        switch (raw.type)
        {
            case 0: return new Activated(Marshal.PtrToStringUTF8(raw.data.activated.argument), Marshal.PtrToStringUTF8(raw.data.activated.tag), raw.data.activated.action_index, Marshal.PtrToStringUTF8(raw.data.activated.payload));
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

    public bool IsSupported() => Interop.native_notification_manager_is_supported();

    public bool Initialize() => Interop.native_notification_manager_initialize();

    public bool InitializeForApp(string appName, NotificationShortcutPolicy shortcutPolicy) => Interop.native_notification_manager_initialize_for_app(appName, (int)shortcutPolicy);

    public void Shutdown() => Interop.native_notification_manager_shutdown();

    public void GetPermissionStatusAsync(Action<NotificationPermissionResult> callback)
    {
        NotificationManagerGetPermissionStatusAsyncCallbackNativeCallback nativeCallback = (arg0, delivery, userData) => { var accept = false; try { if (!Interop.native_event_delivery_is_active(delivery)) return; if (arg0 == IntPtr.Zero) return; var raw0 = Marshal.PtrToStructure<native_notification_permission_result_t>(arg0); callback(NotificationPermissionResult.FromRaw(in raw0)); accept = true; } catch (Exception) { } finally { Interop.native_event_delivery_complete(delivery, accept); } };
        Interop.native_notification_manager_get_permission_status_async(nativeCallback, CallbackKeeper.Hold(nativeCallback), CallbackKeeper.Release);
    }

    public void RequestPermissionAsync(NotificationPermissionOptions options, Action<NotificationPermissionResult> callback)
    {
        var rawOptions = options.ToRaw();
        NotificationManagerRequestPermissionAsyncCallbackNativeCallback nativeCallback = (arg0, delivery, userData) => { var accept = false; try { if (!Interop.native_event_delivery_is_active(delivery)) return; if (arg0 == IntPtr.Zero) return; var raw0 = Marshal.PtrToStructure<native_notification_permission_result_t>(arg0); callback(NotificationPermissionResult.FromRaw(in raw0)); accept = true; } catch (Exception) { } finally { Interop.native_event_delivery_complete(delivery, accept); } };
        Interop.native_notification_manager_request_permission_async(rawOptions, nativeCallback, CallbackKeeper.Hold(nativeCallback), CallbackKeeper.Release);
    }

    public bool RegisterChannel(NotificationChannel channel)
    {
        native_notification_channel_t rawChannel = default;
        var hasRawChannel = false;
        try
        {
            rawChannel = channel.ToRaw();
            hasRawChannel = true;
            var rawResult = Interop.native_notification_manager_register_channel(rawChannel);
            return rawResult;
        }
        finally
        {
            if (hasRawChannel) NotificationChannel.ReleaseRaw(ref rawChannel);
        }
    }

    public void PostAsync(NotificationRequest request, Action<bool> callback)
    {
        native_notification_request_t rawRequest = default;
        var hasRawRequest = false;
        try
        {
            rawRequest = request.ToRaw();
            hasRawRequest = true;
            NotificationManagerPostAsyncCallbackNativeCallback nativeCallback = (arg0, userData) => { try { callback(arg0); } catch (Exception) { } };
            Interop.native_notification_manager_post_async(rawRequest, nativeCallback, CallbackKeeper.Hold(nativeCallback), CallbackKeeper.Release);
        }
        finally
        {
            if (hasRawRequest) NotificationRequest.ReleaseRaw(ref rawRequest);
        }
    }

    public bool Show(string title, string message, string tag, string buttonLabel) => Interop.native_notification_manager_show(title, message, tag, buttonLabel);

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

    public bool Remove(string tag) => Interop.native_notification_manager_remove(tag);

    public bool RemoveAll() => Interop.native_notification_manager_remove_all();

    public string? GetLastError() => Interop.ConsumeString(Interop.native_notification_manager_get_last_error());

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

