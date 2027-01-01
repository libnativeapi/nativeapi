// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#nullable enable

using System;
using System.Collections.Generic;
using System.Runtime.InteropServices;
using System.Threading;
using CNativeAPI;

namespace NativeAPI;

public enum Permission
{
    Unknown = 0,
    Camera = 1,
    Microphone = 2,
    PhotosRead = 3,
    PhotosAdd = 4,
    AudioMediaRead = 5,
    LocationWhenInUse = 6,
    LocationAlways = 7,
    LocationCoarse = 8,
    Notifications = 9,
    Bluetooth = 10,
    Contacts = 11,
    Calendar = 12,
    Reminders = 13,
    Sensors = 14,
    PasteboardRead = 15,
}

public enum PermissionStatus
{
    NotDetermined = 0,
    Granted = 1,
    Limited = 2,
    Denied = 3,
    PermanentlyDenied = 4,
    Restricted = 5,
}

public struct PermissionRequestItem
{
    public Permission Permission;

    public PermissionRequestItem(Permission permission)
    {
        Permission = permission;
    }

    internal static PermissionRequestItem FromRaw(in native_permission_request_item_t raw)
    {
        return new PermissionRequestItem((Permission)raw.permission);
    }

    internal native_permission_request_item_t ToRaw()
    {
        var raw = new native_permission_request_item_t();
        raw.permission = (int)Permission;
        return raw;
    }
}

public struct PermissionResult
{
    public Permission Permission;
    public PermissionStatus Status;
    public string? ErrorMessage;

    public PermissionResult(Permission permission, PermissionStatus status, string? errorMessage)
    {
        Permission = permission;
        Status = status;
        ErrorMessage = errorMessage;
    }

    internal static PermissionResult FromRaw(in native_permission_result_t raw)
    {
        return new PermissionResult((Permission)raw.permission, (PermissionStatus)raw.status, Marshal.PtrToStringUTF8(raw.error_message));
    }

    internal native_permission_result_t ToRaw()
    {
        var raw = new native_permission_result_t();
        raw.permission = (int)Permission;
        raw.status = (int)Status;
        raw.error_message = Marshal.StringToCoTaskMemUTF8(ErrorMessage);
        return raw;
    }

    internal static void ReleaseRaw(ref native_permission_result_t raw)
    {
        Marshal.FreeCoTaskMem(raw.error_message);
        raw.error_message = IntPtr.Zero;
    }
}

/// <summary>Owned handle to a native PermissionBatchResult.</summary>
public sealed partial class PermissionBatchResult : IDisposable
{
    private ulong _nativeHandle;
    public ulong NativeHandle => Volatile.Read(ref _nativeHandle);
    private readonly bool _ownsHandle;
    public PermissionBatchResult(ulong nativeHandle, bool ownsHandle = true) { _nativeHandle = nativeHandle; _ownsHandle = ownsHandle; if (!ownsHandle) GC.SuppressFinalize(this); }
    ~PermissionBatchResult() => Interop.ReleaseHandle(ref _nativeHandle, _ownsHandle, true, Interop.native_permission_batch_result_free);
    public void Dispose() { Interop.ReleaseHandle(ref _nativeHandle, _ownsHandle, false, Interop.native_permission_batch_result_free); GC.SuppressFinalize(this); }

    public Permission[] Permissions
    {
        get
        {
            try
            {
                var rawResult = Interop.native_permission_batch_result_get_permissions(NativeHandle);
                var count = rawResult.values == IntPtr.Zero ? 0 : checked((int)rawResult.count.Value);
                var items = new Permission[count];
                for (var i = 0; i < count; i++)
                {
                    items[i] = (Permission)Marshal.ReadInt32(rawResult.values, i * sizeof(int));
                }
                Interop.native_permission_list_free(ref rawResult);
                return items;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public PermissionStatus[] Statuses
    {
        get
        {
            try
            {
                var rawResult = Interop.native_permission_batch_result_get_statuses(NativeHandle);
                var count = rawResult.values == IntPtr.Zero ? 0 : checked((int)rawResult.count.Value);
                var items = new PermissionStatus[count];
                for (var i = 0; i < count; i++)
                {
                    items[i] = (PermissionStatus)Marshal.ReadInt32(rawResult.values, i * sizeof(int));
                }
                Interop.native_permission_status_list_free(ref rawResult);
                return items;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public PermissionStatus GetStatusFor(Permission permission) => Interop.WithHandle(this, NativeHandle, __h => (PermissionStatus)Interop.native_permission_batch_result_get_status_for(__h, (int)permission));

    public bool IsAllGranted => Interop.WithHandle(this, NativeHandle, __h => Interop.native_permission_batch_result_is_all_granted(__h));

    public string? ErrorMessage => Interop.WithHandle(this, NativeHandle, __h => Interop.ConsumeString(Interop.native_permission_batch_result_get_error_message(__h)));

}

public sealed partial class PermissionManager
{
    /// <summary>The shared instance backed by the native singleton.</summary>
    public static PermissionManager Shared { get; } = new PermissionManager();
    private PermissionManager() { }

    public bool IsSupported() => Interop.native_permission_manager_is_supported();

    public bool IsPermissionSupported(Permission permission) => Interop.native_permission_manager_is_permission_supported((int)permission);

    public PermissionStatus GetStatus(Permission permission) => (PermissionStatus)Interop.native_permission_manager_get_status((int)permission);

    public bool IsRationaleRecommended(Permission permission) => Interop.native_permission_manager_is_rationale_recommended((int)permission);

    public void Request(Permission permission, Action<PermissionResult> callback)
    {
        PermissionManagerRequestCallbackNativeCallback nativeCallback = (arg0, delivery, userData) => { var accept = false; try { if (!Interop.native_event_delivery_is_active(delivery)) return; if (arg0 == IntPtr.Zero) return; var raw0 = Marshal.PtrToStructure<native_permission_result_t>(arg0); callback(PermissionResult.FromRaw(in raw0)); accept = true; } catch (Exception) { } finally { Interop.native_event_delivery_complete(delivery, accept); } };
        Interop.native_permission_manager_request((int)permission, nativeCallback, CallbackKeeper.Hold(nativeCallback), CallbackKeeper.Release);
    }

    public void RequestMultiple(IReadOnlyList<PermissionRequestItem> items, Action<PermissionBatchResult?> callback)
    {
        native_permission_request_item_t[]? rawItemsItems = null;
        var builtItemsCount = 0;
        var ptrItems = IntPtr.Zero;
        try
        {
            rawItemsItems = new native_permission_request_item_t[items.Count];
            if (items.Count > 0)
            {
                var itemSizeItems = Marshal.SizeOf<native_permission_request_item_t>();
                ptrItems = Marshal.AllocHGlobal(itemSizeItems * items.Count);
                for (var i = 0; i < items.Count; ++i)
                {
                    rawItemsItems[i] = items[i].ToRaw();
                    builtItemsCount = i + 1;
                    Marshal.StructureToPtr(rawItemsItems[i], IntPtr.Add(ptrItems, i * itemSizeItems), false);
                }
            }
            PermissionManagerRequestMultipleCallbackNativeCallback nativeCallback = (arg0, delivery, userData) => { var accept = false; try { if (!Interop.native_event_delivery_is_active(delivery)) return; var retained0 = arg0 == 0 ? 0UL : Interop.native_handle_retain(arg0); callback(retained0 == 0 ? null : new PermissionBatchResult(retained0)); accept = true; } catch (Exception) { } finally { Interop.native_event_delivery_complete(delivery, accept); } };
            Interop.native_permission_manager_request_multiple(ptrItems, (nuint)rawItemsItems.Length, nativeCallback, CallbackKeeper.Hold(nativeCallback), CallbackKeeper.Release);
        }
        finally
        {
            if (ptrItems != IntPtr.Zero)
            {
                Marshal.FreeHGlobal(ptrItems);
            }
        }
    }

    public void OpenAppSettingsAsync(Action<bool> callback)
    {
        PermissionManagerOpenAppSettingsAsyncCallbackNativeCallback nativeCallback = (arg0, userData) => { try { callback(arg0); } catch (Exception) { } };
        Interop.native_permission_manager_open_app_settings_async(nativeCallback, CallbackKeeper.Hold(nativeCallback), CallbackKeeper.Release);
    }

}

