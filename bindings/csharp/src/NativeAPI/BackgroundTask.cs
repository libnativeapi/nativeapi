// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#nullable enable

using System;
using System.Collections.Generic;
using System.Runtime.InteropServices;
using System.Threading;
using CNativeAPI;

namespace NativeAPI;

public sealed partial class BackgroundTaskManager
{
    /// <summary>The shared instance backed by the native singleton.</summary>
    public static BackgroundTaskManager Shared { get; } = new BackgroundTaskManager();
    private BackgroundTaskManager() { }

    public bool IsSupported() => Interop.native_background_task_manager_is_supported();

    public ulong BeginTask(string reason, Action onExpiration)
    {
        BackgroundTaskManagerBeginTaskOnExpirationNativeCallback nativeOnExpiration = (userData) => { try { onExpiration(); } catch (Exception) { } };
        var rawResult = Interop.native_background_task_manager_begin_task(reason, nativeOnExpiration, CallbackKeeper.Hold(nativeOnExpiration), CallbackKeeper.Release);
        return rawResult;
    }

    public bool EndTask(ulong taskId) => Interop.native_background_task_manager_end_task(taskId);

    public long GetRemainingTimeMs(ulong taskId) => Interop.native_background_task_manager_get_remaining_time_ms(taskId);

}

