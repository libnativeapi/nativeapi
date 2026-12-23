// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#nullable enable

using System;
using System.Collections.Generic;
using System.Runtime.InteropServices;
using System.Threading;
using CNativeAPI;

namespace NativeAPI;

public enum TaskbarProgressState
{
    None = 0,
    Indeterminate = 1,
    Normal = 2,
    Paused = 3,
    Error = 4,
}

public enum TaskbarFlashTarget
{
    All = 0,
    Caption = 1,
    Taskbar = 2,
}

public struct TaskbarFlashOptions
{
    public TaskbarFlashTarget Target;
    public int Count;
    public int TimeoutMs;
    public bool StopOnForeground;

    public TaskbarFlashOptions(TaskbarFlashTarget target, int count, int timeoutMs, bool stopOnForeground)
    {
        Target = target;
        Count = count;
        TimeoutMs = timeoutMs;
        StopOnForeground = stopOnForeground;
    }

    internal static TaskbarFlashOptions FromRaw(in native_taskbar_flash_options_t raw)
    {
        return new TaskbarFlashOptions((TaskbarFlashTarget)raw.target, raw.count, raw.timeout_ms, raw.stop_on_foreground != 0);
    }

    internal native_taskbar_flash_options_t ToRaw()
    {
        var raw = new native_taskbar_flash_options_t();
        raw.target = (int)Target;
        raw.count = Count;
        raw.timeout_ms = TimeoutMs;
        raw.stop_on_foreground = (byte)(StopOnForeground ? 1 : 0);
        return raw;
    }
}

/// <summary>One TaskbarEvent, in its concrete form.</summary>
public abstract record TaskbarEvent
{
    private TaskbarEvent() { }

    public sealed record ThumbnailButtonClicked(uint ButtonId) : TaskbarEvent;

    internal static TaskbarEvent? FromRaw(in native_taskbar_event_t raw)
    {
        switch (raw.type)
        {
            case 0: return new ThumbnailButtonClicked(raw.data.thumbnail_button_clicked.button_id);
            default: return null;
        }
    }
}

/// <summary>Owned handle to a native TaskbarThumbnailButton.</summary>
public sealed partial class TaskbarThumbnailButton : IDisposable
{
    private ulong _nativeHandle;
    public ulong NativeHandle => Volatile.Read(ref _nativeHandle);
    private readonly bool _ownsHandle;

    public TaskbarThumbnailButton(ulong nativeHandle, bool ownsHandle = true)
    {
        _nativeHandle = nativeHandle;
        _ownsHandle = ownsHandle;
        if (!ownsHandle)
        {
            GC.SuppressFinalize(this);
        }
    }

    ~TaskbarThumbnailButton() => ReleaseHandle(finalizing: true);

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
                Interop.native_taskbar_thumbnail_button_free(handle);
            }
        }
    }

    /// <summary>Creates a new TaskbarThumbnailButton; returns null if the native side failed.</summary>
    public static TaskbarThumbnailButton? Create(Image? icon, string tooltip)
    {
        var handle = Interop.native_taskbar_thumbnail_button_create(icon?.NativeHandle ?? 0, tooltip);
        return handle == 0 ? null : new TaskbarThumbnailButton(handle);
    }

    public uint Id
    {
        get
        {
            try
            {
                var rawResult = Interop.native_taskbar_thumbnail_button_get_id(NativeHandle);
                return rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public void SetIcon(Image? icon)
    {
        try
        {
            Interop.native_taskbar_thumbnail_button_set_icon(NativeHandle, icon?.NativeHandle ?? 0);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public Image? Icon
    {
        get
        {
            try
            {
                var rawResult = Interop.native_taskbar_thumbnail_button_get_icon(NativeHandle);
                return rawResult == 0 ? null : new Image(rawResult);
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public void SetTooltip(string tooltip)
    {
        try
        {
            Interop.native_taskbar_thumbnail_button_set_tooltip(NativeHandle, tooltip);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public string? Tooltip
    {
        get
        {
            try
            {
                var rawResult = Interop.native_taskbar_thumbnail_button_get_tooltip(NativeHandle);
                return Interop.ConsumeString(rawResult);
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public void SetEnabled(bool isEnabled)
    {
        try
        {
            Interop.native_taskbar_thumbnail_button_set_enabled(NativeHandle, isEnabled);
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
                var rawResult = Interop.native_taskbar_thumbnail_button_is_enabled(NativeHandle);
                return rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public void SetVisible(bool isVisible)
    {
        try
        {
            Interop.native_taskbar_thumbnail_button_set_visible(NativeHandle, isVisible);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public bool IsVisible
    {
        get
        {
            try
            {
                var rawResult = Interop.native_taskbar_thumbnail_button_is_visible(NativeHandle);
                return rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public void SetInteractive(bool isInteractive)
    {
        try
        {
            Interop.native_taskbar_thumbnail_button_set_interactive(NativeHandle, isInteractive);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public bool IsInteractive
    {
        get
        {
            try
            {
                var rawResult = Interop.native_taskbar_thumbnail_button_is_interactive(NativeHandle);
                return rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public void SetHasBackground(bool hasBackground)
    {
        try
        {
            Interop.native_taskbar_thumbnail_button_set_has_background(NativeHandle, hasBackground);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public bool HasBackground
    {
        get
        {
            try
            {
                var rawResult = Interop.native_taskbar_thumbnail_button_has_background(NativeHandle);
                return rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public void SetDismissOnClick(bool isDismissOnClick)
    {
        try
        {
            Interop.native_taskbar_thumbnail_button_set_dismiss_on_click(NativeHandle, isDismissOnClick);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public bool IsDismissOnClick
    {
        get
        {
            try
            {
                var rawResult = Interop.native_taskbar_thumbnail_button_is_dismiss_on_click(NativeHandle);
                return rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    /// <summary>Registers <paramref name="callback"/> for every TaskbarEvent this TaskbarThumbnailButton emits.</summary>
    /// <remarks>
    /// The delegate is kept alive until the listener is removed or its emitter
    /// destroyed; the core releases it then.
    /// </remarks>
    public ulong AddListener(Action<TaskbarEvent> callback)
    {
        TaskbarEventNativeCallback native = (evt, userData) =>
        {
            try
            {
                if (evt == IntPtr.Zero)
                {
                    return;
                }
                var value = TaskbarEvent.FromRaw(Marshal.PtrToStructure<native_taskbar_event_t>(evt));
                if (value is not null)
                {
                    callback(value);
                }
            }
            catch (Exception)
            {
            }
        };
        try
        {
            return Interop.native_taskbar_thumbnail_button_add_listener(NativeHandle, native, CallbackKeeper.Hold(native), CallbackKeeper.Release);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    /// <summary>Unregisters a listener. Returns false if unknown.</summary>
    public bool RemoveListener(ulong listenerId)
    {
        try
        {
            return Interop.native_taskbar_thumbnail_button_remove_listener(NativeHandle, listenerId);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

}

/// <summary>Owned handle to a native WindowTaskbar.</summary>
public sealed partial class WindowTaskbar : IDisposable
{
    private ulong _nativeHandle;
    public ulong NativeHandle => Volatile.Read(ref _nativeHandle);
    private readonly bool _ownsHandle;

    public WindowTaskbar(ulong nativeHandle, bool ownsHandle = true)
    {
        _nativeHandle = nativeHandle;
        _ownsHandle = ownsHandle;
        if (!ownsHandle)
        {
            GC.SuppressFinalize(this);
        }
    }

    ~WindowTaskbar() => ReleaseHandle(finalizing: true);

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
                Interop.native_window_taskbar_free(handle);
            }
        }
    }

    public static bool IsSupported()
    {
        var rawResult = Interop.native_window_taskbar_is_supported();
        return rawResult;
    }

    public static ulong GetMaxThumbnailButtonCount()
    {
        var rawResult = Interop.native_window_taskbar_get_max_thumbnail_button_count();
        return (ulong)rawResult.Value;
    }

    public bool SetProgressState(TaskbarProgressState state)
    {
        try
        {
            var rawResult = Interop.native_window_taskbar_set_progress_state(NativeHandle, (int)state);
            return rawResult;
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public TaskbarProgressState ProgressState
    {
        get
        {
            try
            {
                var rawResult = Interop.native_window_taskbar_get_progress_state(NativeHandle);
                return (TaskbarProgressState)rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public bool SetProgressValue(double progress)
    {
        try
        {
            var rawResult = Interop.native_window_taskbar_set_progress_value(NativeHandle, progress);
            return rawResult;
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public double ProgressValue
    {
        get
        {
            try
            {
                var rawResult = Interop.native_window_taskbar_get_progress_value(NativeHandle);
                return rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public bool SetOverlayIcon(Image? icon, string description)
    {
        try
        {
            var rawResult = Interop.native_window_taskbar_set_overlay_icon(NativeHandle, icon?.NativeHandle ?? 0, description);
            return rawResult;
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public Image? OverlayIcon
    {
        get
        {
            try
            {
                var rawResult = Interop.native_window_taskbar_get_overlay_icon(NativeHandle);
                return rawResult == 0 ? null : new Image(rawResult);
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public string? OverlayIconDescription
    {
        get
        {
            try
            {
                var rawResult = Interop.native_window_taskbar_get_overlay_icon_description(NativeHandle);
                return Interop.ConsumeString(rawResult);
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public bool SetThumbnail(Image? thumbnail)
    {
        try
        {
            var rawResult = Interop.native_window_taskbar_set_thumbnail(NativeHandle, thumbnail?.NativeHandle ?? 0);
            return rawResult;
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public Image? Thumbnail
    {
        get
        {
            try
            {
                var rawResult = Interop.native_window_taskbar_get_thumbnail(NativeHandle);
                return rawResult == 0 ? null : new Image(rawResult);
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public bool ResetThumbnail()
    {
        try
        {
            var rawResult = Interop.native_window_taskbar_reset_thumbnail(NativeHandle);
            return rawResult;
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public bool AddThumbnailButton(TaskbarThumbnailButton? button)
    {
        try
        {
            var rawResult = Interop.native_window_taskbar_add_thumbnail_button(NativeHandle, button?.NativeHandle ?? 0);
            return rawResult;
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public bool InsertThumbnailButton(ulong index, TaskbarThumbnailButton? button)
    {
        try
        {
            var rawResult = Interop.native_window_taskbar_insert_thumbnail_button(NativeHandle, new CULong(checked((nuint)index)), button?.NativeHandle ?? 0);
            return rawResult;
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public bool RemoveThumbnailButton(TaskbarThumbnailButton? button)
    {
        try
        {
            var rawResult = Interop.native_window_taskbar_remove_thumbnail_button(NativeHandle, button?.NativeHandle ?? 0);
            return rawResult;
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public bool RemoveThumbnailButtonById(uint buttonId)
    {
        try
        {
            var rawResult = Interop.native_window_taskbar_remove_thumbnail_button_by_id(NativeHandle, buttonId);
            return rawResult;
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public bool RemoveThumbnailButtonAt(ulong index)
    {
        try
        {
            var rawResult = Interop.native_window_taskbar_remove_thumbnail_button_at(NativeHandle, new CULong(checked((nuint)index)));
            return rawResult;
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public void ClearThumbnailButtons()
    {
        try
        {
            Interop.native_window_taskbar_clear_thumbnail_buttons(NativeHandle);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public ulong ThumbnailButtonCount
    {
        get
        {
            try
            {
                var rawResult = Interop.native_window_taskbar_get_thumbnail_button_count(NativeHandle);
                return (ulong)rawResult.Value;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public TaskbarThumbnailButton? GetThumbnailButtonAt(ulong index)
    {
        try
        {
            var rawResult = Interop.native_window_taskbar_get_thumbnail_button_at(NativeHandle, new CULong(checked((nuint)index)));
            return rawResult == 0 ? null : new TaskbarThumbnailButton(rawResult);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public TaskbarThumbnailButton? GetThumbnailButtonById(uint buttonId)
    {
        try
        {
            var rawResult = Interop.native_window_taskbar_get_thumbnail_button_by_id(NativeHandle, buttonId);
            return rawResult == 0 ? null : new TaskbarThumbnailButton(rawResult);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public TaskbarThumbnailButton[] AllThumbnailButtons
    {
        get
        {
            try
            {
                var rawResult = Interop.native_window_taskbar_get_all_thumbnail_buttons(NativeHandle);
                var count = rawResult.taskbar_thumbnail_buttons == IntPtr.Zero ? 0 : checked((int)rawResult.count.Value);
                var items = new TaskbarThumbnailButton[count];
                for (var i = 0; i < count; i++)
                {
                    items[i] = new TaskbarThumbnailButton((ulong)Marshal.ReadInt64(rawResult.taskbar_thumbnail_buttons, i * 8));
                }
                // The handles now belong to `items`; free just the array.
                Interop.native_taskbar_thumbnail_button_list_release(ref rawResult);
                return items;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public bool StartFlashing(TaskbarFlashOptions options)
    {
        try
        {
            var rawOptions = options.ToRaw();
            var rawResult = Interop.native_window_taskbar_start_flashing(NativeHandle, rawOptions);
            return rawResult;
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public bool StopFlashing()
    {
        try
        {
            var rawResult = Interop.native_window_taskbar_stop_flashing(NativeHandle);
            return rawResult;
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    /// <summary>Registers <paramref name="callback"/> for every TaskbarEvent this WindowTaskbar emits.</summary>
    /// <remarks>
    /// The delegate is kept alive until the listener is removed or its emitter
    /// destroyed; the core releases it then.
    /// </remarks>
    public ulong AddListener(Action<TaskbarEvent> callback)
    {
        TaskbarEventNativeCallback native = (evt, userData) =>
        {
            try
            {
                if (evt == IntPtr.Zero)
                {
                    return;
                }
                var value = TaskbarEvent.FromRaw(Marshal.PtrToStructure<native_taskbar_event_t>(evt));
                if (value is not null)
                {
                    callback(value);
                }
            }
            catch (Exception)
            {
            }
        };
        try
        {
            return Interop.native_window_taskbar_add_listener(NativeHandle, native, CallbackKeeper.Hold(native), CallbackKeeper.Release);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    /// <summary>Unregisters a listener. Returns false if unknown.</summary>
    public bool RemoveListener(ulong listenerId)
    {
        try
        {
            return Interop.native_window_taskbar_remove_listener(NativeHandle, listenerId);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

}

