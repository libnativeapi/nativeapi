// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#nullable enable

using System;
using System.Collections.Generic;
using System.Runtime.InteropServices;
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
    public ulong NativeHandle { get; private set; }
    private readonly bool _ownsHandle;

    public TaskbarThumbnailButton(ulong nativeHandle, bool ownsHandle = true)
    {
        NativeHandle = nativeHandle;
        _ownsHandle = ownsHandle;
    }

    ~TaskbarThumbnailButton() => ReleaseHandle();

    public void Dispose()
    {
        ReleaseHandle();
        GC.SuppressFinalize(this);
    }

    private void ReleaseHandle()
    {
        if (_ownsHandle && NativeHandle != 0)
        {
            Interop.native_taskbar_thumbnail_button_free(NativeHandle);
            NativeHandle = 0;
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
            var rawResult = Interop.native_taskbar_thumbnail_button_get_id(NativeHandle);
            return rawResult;
        }
    }

    public void SetIcon(Image? icon)
    {
        Interop.native_taskbar_thumbnail_button_set_icon(NativeHandle, icon?.NativeHandle ?? 0);
    }

    public Image? Icon
    {
        get
        {
            var rawResult = Interop.native_taskbar_thumbnail_button_get_icon(NativeHandle);
            return rawResult == 0 ? null : new Image(rawResult);
        }
    }

    public void SetTooltip(string tooltip)
    {
        Interop.native_taskbar_thumbnail_button_set_tooltip(NativeHandle, tooltip);
    }

    public string? Tooltip
    {
        get
        {
            var rawResult = Interop.native_taskbar_thumbnail_button_get_tooltip(NativeHandle);
            return Interop.ConsumeString(rawResult);
        }
    }

    public void SetEnabled(bool isEnabled)
    {
        Interop.native_taskbar_thumbnail_button_set_enabled(NativeHandle, isEnabled);
    }

    public bool IsEnabled
    {
        get
        {
            var rawResult = Interop.native_taskbar_thumbnail_button_is_enabled(NativeHandle);
            return rawResult;
        }
    }

    public void SetVisible(bool isVisible)
    {
        Interop.native_taskbar_thumbnail_button_set_visible(NativeHandle, isVisible);
    }

    public bool IsVisible
    {
        get
        {
            var rawResult = Interop.native_taskbar_thumbnail_button_is_visible(NativeHandle);
            return rawResult;
        }
    }

    public void SetInteractive(bool isInteractive)
    {
        Interop.native_taskbar_thumbnail_button_set_interactive(NativeHandle, isInteractive);
    }

    public bool IsInteractive
    {
        get
        {
            var rawResult = Interop.native_taskbar_thumbnail_button_is_interactive(NativeHandle);
            return rawResult;
        }
    }

    public void SetHasBackground(bool hasBackground)
    {
        Interop.native_taskbar_thumbnail_button_set_has_background(NativeHandle, hasBackground);
    }

    public bool HasBackground
    {
        get
        {
            var rawResult = Interop.native_taskbar_thumbnail_button_has_background(NativeHandle);
            return rawResult;
        }
    }

    public void SetDismissOnClick(bool isDismissOnClick)
    {
        Interop.native_taskbar_thumbnail_button_set_dismiss_on_click(NativeHandle, isDismissOnClick);
    }

    public bool IsDismissOnClick
    {
        get
        {
            var rawResult = Interop.native_taskbar_thumbnail_button_is_dismiss_on_click(NativeHandle);
            return rawResult;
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
            if (evt == IntPtr.Zero)
            {
                return;
            }
            var value = TaskbarEvent.FromRaw(Marshal.PtrToStructure<native_taskbar_event_t>(evt));
            if (value is not null)
            {
                callback(value);
            }
        };
        return Interop.native_taskbar_thumbnail_button_add_listener(NativeHandle, native, CallbackKeeper.Hold(native), CallbackKeeper.Release);
    }

    /// <summary>Unregisters a listener. Returns false if unknown.</summary>
    public bool RemoveListener(ulong listenerId)
    {
        return Interop.native_taskbar_thumbnail_button_remove_listener(NativeHandle, listenerId);
    }

}

/// <summary>Owned handle to a native WindowTaskbar.</summary>
public sealed partial class WindowTaskbar : IDisposable
{
    public ulong NativeHandle { get; private set; }
    private readonly bool _ownsHandle;

    public WindowTaskbar(ulong nativeHandle, bool ownsHandle = true)
    {
        NativeHandle = nativeHandle;
        _ownsHandle = ownsHandle;
    }

    ~WindowTaskbar() => ReleaseHandle();

    public void Dispose()
    {
        ReleaseHandle();
        GC.SuppressFinalize(this);
    }

    private void ReleaseHandle()
    {
        if (_ownsHandle && NativeHandle != 0)
        {
            Interop.native_window_taskbar_free(NativeHandle);
            NativeHandle = 0;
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
        var rawResult = Interop.native_window_taskbar_set_progress_state(NativeHandle, (int)state);
        return rawResult;
    }

    public TaskbarProgressState ProgressState
    {
        get
        {
            var rawResult = Interop.native_window_taskbar_get_progress_state(NativeHandle);
            return (TaskbarProgressState)rawResult;
        }
    }

    public bool SetProgressValue(double progress)
    {
        var rawResult = Interop.native_window_taskbar_set_progress_value(NativeHandle, progress);
        return rawResult;
    }

    public double ProgressValue
    {
        get
        {
            var rawResult = Interop.native_window_taskbar_get_progress_value(NativeHandle);
            return rawResult;
        }
    }

    public bool SetOverlayIcon(Image? icon, string description)
    {
        var rawResult = Interop.native_window_taskbar_set_overlay_icon(NativeHandle, icon?.NativeHandle ?? 0, description);
        return rawResult;
    }

    public Image? OverlayIcon
    {
        get
        {
            var rawResult = Interop.native_window_taskbar_get_overlay_icon(NativeHandle);
            return rawResult == 0 ? null : new Image(rawResult);
        }
    }

    public string? OverlayIconDescription
    {
        get
        {
            var rawResult = Interop.native_window_taskbar_get_overlay_icon_description(NativeHandle);
            return Interop.ConsumeString(rawResult);
        }
    }

    public bool SetThumbnail(Image? thumbnail)
    {
        var rawResult = Interop.native_window_taskbar_set_thumbnail(NativeHandle, thumbnail?.NativeHandle ?? 0);
        return rawResult;
    }

    public Image? Thumbnail
    {
        get
        {
            var rawResult = Interop.native_window_taskbar_get_thumbnail(NativeHandle);
            return rawResult == 0 ? null : new Image(rawResult);
        }
    }

    public bool ResetThumbnail()
    {
        var rawResult = Interop.native_window_taskbar_reset_thumbnail(NativeHandle);
        return rawResult;
    }

    public bool AddThumbnailButton(TaskbarThumbnailButton? button)
    {
        var rawResult = Interop.native_window_taskbar_add_thumbnail_button(NativeHandle, button?.NativeHandle ?? 0);
        return rawResult;
    }

    public bool InsertThumbnailButton(ulong index, TaskbarThumbnailButton? button)
    {
        var rawResult = Interop.native_window_taskbar_insert_thumbnail_button(NativeHandle, new CULong(checked((nuint)index)), button?.NativeHandle ?? 0);
        return rawResult;
    }

    public bool RemoveThumbnailButton(TaskbarThumbnailButton? button)
    {
        var rawResult = Interop.native_window_taskbar_remove_thumbnail_button(NativeHandle, button?.NativeHandle ?? 0);
        return rawResult;
    }

    public bool RemoveThumbnailButtonById(uint buttonId)
    {
        var rawResult = Interop.native_window_taskbar_remove_thumbnail_button_by_id(NativeHandle, buttonId);
        return rawResult;
    }

    public bool RemoveThumbnailButtonAt(ulong index)
    {
        var rawResult = Interop.native_window_taskbar_remove_thumbnail_button_at(NativeHandle, new CULong(checked((nuint)index)));
        return rawResult;
    }

    public void ClearThumbnailButtons()
    {
        Interop.native_window_taskbar_clear_thumbnail_buttons(NativeHandle);
    }

    public ulong ThumbnailButtonCount
    {
        get
        {
            var rawResult = Interop.native_window_taskbar_get_thumbnail_button_count(NativeHandle);
            return (ulong)rawResult.Value;
        }
    }

    public TaskbarThumbnailButton? GetThumbnailButtonAt(ulong index)
    {
        var rawResult = Interop.native_window_taskbar_get_thumbnail_button_at(NativeHandle, new CULong(checked((nuint)index)));
        return rawResult == 0 ? null : new TaskbarThumbnailButton(rawResult);
    }

    public TaskbarThumbnailButton? GetThumbnailButtonById(uint buttonId)
    {
        var rawResult = Interop.native_window_taskbar_get_thumbnail_button_by_id(NativeHandle, buttonId);
        return rawResult == 0 ? null : new TaskbarThumbnailButton(rawResult);
    }

    public TaskbarThumbnailButton[] AllThumbnailButtons
    {
        get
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
    }

    public bool StartFlashing(TaskbarFlashOptions options)
    {
        var rawOptions = options.ToRaw();
        var rawResult = Interop.native_window_taskbar_start_flashing(NativeHandle, rawOptions);
        return rawResult;
    }

    public bool StopFlashing()
    {
        var rawResult = Interop.native_window_taskbar_stop_flashing(NativeHandle);
        return rawResult;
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
            if (evt == IntPtr.Zero)
            {
                return;
            }
            var value = TaskbarEvent.FromRaw(Marshal.PtrToStructure<native_taskbar_event_t>(evt));
            if (value is not null)
            {
                callback(value);
            }
        };
        return Interop.native_window_taskbar_add_listener(NativeHandle, native, CallbackKeeper.Hold(native), CallbackKeeper.Release);
    }

    /// <summary>Unregisters a listener. Returns false if unknown.</summary>
    public bool RemoveListener(ulong listenerId)
    {
        return Interop.native_window_taskbar_remove_listener(NativeHandle, listenerId);
    }

}

