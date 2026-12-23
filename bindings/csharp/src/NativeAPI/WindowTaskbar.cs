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
    public TaskbarThumbnailButton(ulong nativeHandle, bool ownsHandle = true) { _nativeHandle = nativeHandle; _ownsHandle = ownsHandle; if (!ownsHandle) GC.SuppressFinalize(this); }
    ~TaskbarThumbnailButton() => Interop.ReleaseHandle(ref _nativeHandle, _ownsHandle, true, Interop.native_taskbar_thumbnail_button_free);
    public void Dispose() { Interop.ReleaseHandle(ref _nativeHandle, _ownsHandle, false, Interop.native_taskbar_thumbnail_button_free); GC.SuppressFinalize(this); }

    /// <summary>Creates a new TaskbarThumbnailButton; returns null if the native side failed.</summary>
    public static TaskbarThumbnailButton? Create(Image? icon, string tooltip) => Interop.WrapOwned(Interop.native_taskbar_thumbnail_button_create(icon?.NativeHandle ?? 0, tooltip), static __h => new TaskbarThumbnailButton(__h));

    public uint Id => Interop.WithHandle(this, NativeHandle, __h => Interop.native_taskbar_thumbnail_button_get_id(__h));

    public void SetIcon(Image? icon) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_taskbar_thumbnail_button_set_icon(__h, icon?.NativeHandle ?? 0));

    public Image? Icon => Interop.WithHandle(this, NativeHandle, __h => Interop.WrapOwned(Interop.native_taskbar_thumbnail_button_get_icon(__h), static __h => new Image(__h)));

    public void SetTooltip(string tooltip) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_taskbar_thumbnail_button_set_tooltip(__h, tooltip));

    public string? Tooltip => Interop.WithHandle(this, NativeHandle, __h => Interop.ConsumeString(Interop.native_taskbar_thumbnail_button_get_tooltip(__h)));

    public void SetEnabled(bool isEnabled) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_taskbar_thumbnail_button_set_enabled(__h, isEnabled));

    public bool IsEnabled => Interop.WithHandle(this, NativeHandle, __h => Interop.native_taskbar_thumbnail_button_is_enabled(__h));

    public void SetVisible(bool isVisible) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_taskbar_thumbnail_button_set_visible(__h, isVisible));

    public bool IsVisible => Interop.WithHandle(this, NativeHandle, __h => Interop.native_taskbar_thumbnail_button_is_visible(__h));

    public void SetInteractive(bool isInteractive) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_taskbar_thumbnail_button_set_interactive(__h, isInteractive));

    public bool IsInteractive => Interop.WithHandle(this, NativeHandle, __h => Interop.native_taskbar_thumbnail_button_is_interactive(__h));

    public void SetHasBackground(bool hasBackground) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_taskbar_thumbnail_button_set_has_background(__h, hasBackground));

    public bool HasBackground => Interop.WithHandle(this, NativeHandle, __h => Interop.native_taskbar_thumbnail_button_has_background(__h));

    public void SetDismissOnClick(bool isDismissOnClick) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_taskbar_thumbnail_button_set_dismiss_on_click(__h, isDismissOnClick));

    public bool IsDismissOnClick => Interop.WithHandle(this, NativeHandle, __h => Interop.native_taskbar_thumbnail_button_is_dismiss_on_click(__h));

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
    public WindowTaskbar(ulong nativeHandle, bool ownsHandle = true) { _nativeHandle = nativeHandle; _ownsHandle = ownsHandle; if (!ownsHandle) GC.SuppressFinalize(this); }
    ~WindowTaskbar() => Interop.ReleaseHandle(ref _nativeHandle, _ownsHandle, true, Interop.native_window_taskbar_free);
    public void Dispose() { Interop.ReleaseHandle(ref _nativeHandle, _ownsHandle, false, Interop.native_window_taskbar_free); GC.SuppressFinalize(this); }

    public static bool IsSupported() => Interop.native_window_taskbar_is_supported();

    public static ulong GetMaxThumbnailButtonCount() => (ulong)Interop.native_window_taskbar_get_max_thumbnail_button_count().Value;

    public bool SetProgressState(TaskbarProgressState state) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_window_taskbar_set_progress_state(__h, (int)state));

    public TaskbarProgressState ProgressState => Interop.WithHandle(this, NativeHandle, __h => (TaskbarProgressState)Interop.native_window_taskbar_get_progress_state(__h));

    public bool SetProgressValue(double progress) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_window_taskbar_set_progress_value(__h, progress));

    public double ProgressValue => Interop.WithHandle(this, NativeHandle, __h => Interop.native_window_taskbar_get_progress_value(__h));

    public bool SetOverlayIcon(Image? icon, string description) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_window_taskbar_set_overlay_icon(__h, icon?.NativeHandle ?? 0, description));

    public Image? OverlayIcon => Interop.WithHandle(this, NativeHandle, __h => Interop.WrapOwned(Interop.native_window_taskbar_get_overlay_icon(__h), static __h => new Image(__h)));

    public string? OverlayIconDescription => Interop.WithHandle(this, NativeHandle, __h => Interop.ConsumeString(Interop.native_window_taskbar_get_overlay_icon_description(__h)));

    public bool SetThumbnail(Image? thumbnail) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_window_taskbar_set_thumbnail(__h, thumbnail?.NativeHandle ?? 0));

    public Image? Thumbnail => Interop.WithHandle(this, NativeHandle, __h => Interop.WrapOwned(Interop.native_window_taskbar_get_thumbnail(__h), static __h => new Image(__h)));

    public bool ResetThumbnail() => Interop.WithHandle(this, NativeHandle, __h => Interop.native_window_taskbar_reset_thumbnail(__h));

    public bool AddThumbnailButton(TaskbarThumbnailButton? button) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_window_taskbar_add_thumbnail_button(__h, button?.NativeHandle ?? 0));

    public bool InsertThumbnailButton(ulong index, TaskbarThumbnailButton? button) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_window_taskbar_insert_thumbnail_button(__h, new CULong(checked((nuint)index)), button?.NativeHandle ?? 0));

    public bool RemoveThumbnailButton(TaskbarThumbnailButton? button) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_window_taskbar_remove_thumbnail_button(__h, button?.NativeHandle ?? 0));

    public bool RemoveThumbnailButtonById(uint buttonId) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_window_taskbar_remove_thumbnail_button_by_id(__h, buttonId));

    public bool RemoveThumbnailButtonAt(ulong index) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_window_taskbar_remove_thumbnail_button_at(__h, new CULong(checked((nuint)index))));

    public void ClearThumbnailButtons() => Interop.WithHandle(this, NativeHandle, __h => Interop.native_window_taskbar_clear_thumbnail_buttons(__h));

    public ulong ThumbnailButtonCount => Interop.WithHandle(this, NativeHandle, __h => (ulong)Interop.native_window_taskbar_get_thumbnail_button_count(__h).Value);

    public TaskbarThumbnailButton? GetThumbnailButtonAt(ulong index) => Interop.WithHandle(this, NativeHandle, __h => Interop.WrapOwned(Interop.native_window_taskbar_get_thumbnail_button_at(__h, new CULong(checked((nuint)index))), static __h => new TaskbarThumbnailButton(__h)));

    public TaskbarThumbnailButton? GetThumbnailButtonById(uint buttonId) => Interop.WithHandle(this, NativeHandle, __h => Interop.WrapOwned(Interop.native_window_taskbar_get_thumbnail_button_by_id(__h, buttonId), static __h => new TaskbarThumbnailButton(__h)));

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

    public bool StopFlashing() => Interop.WithHandle(this, NativeHandle, __h => Interop.native_window_taskbar_stop_flashing(__h));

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

