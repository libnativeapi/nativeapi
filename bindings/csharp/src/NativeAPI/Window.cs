// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#nullable enable

using System;
using System.Collections.Generic;
using System.Runtime.InteropServices;
using System.Threading;
using CNativeAPI;

namespace NativeAPI;

public enum Brightness
{
    System = 0,
    Light = 1,
    Dark = 2,
}

public enum TitleBarStyle
{
    Normal = 0,
    Hidden = 1,
}

public enum WindowDockSide
{
    None = 0,
    Left = 1,
    Right = 2,
}

public enum WindowCornerPreference
{
    Default = 0,
    DoNotRound = 1,
    Round = 2,
    RoundSmall = 3,
}

public enum WindowLevel
{
    Normal = 0,
    Floating = 1,
    Status = 2,
    ScreenSaver = 3,
}

public enum WindowProperty
{
    Title = 0,
    Resizable = 1,
    Movable = 2,
    Minimizable = 3,
    Maximizable = 4,
    FullScreenable = 5,
    Closable = 6,
    WindowControlButtonsVisible = 7,
    AlwaysOnTop = 8,
    AlwaysOnBottom = 9,
    TitleBarStyle = 10,
    Frameless = 11,
}

public enum WindowOcclusionState
{
    Unknown = 0,
    Visible = 1,
    Occluded = 2,
}

public enum VisualEffect
{
    None = 0,
    Blur = 1,
    Acrylic = 2,
    Mica = 3,
    MicaAlt = 4,
    Hud = 5,
    Popover = 6,
    Menu = 7,
}

public enum ResizeEdge
{
    Top = 0,
    Left = 1,
    Right = 2,
    Bottom = 3,
    TopLeft = 4,
    TopRight = 5,
    BottomLeft = 6,
    BottomRight = 7,
}

/// <summary>One WindowEvent, in its concrete form.</summary>
public abstract record WindowEvent
{
    private WindowEvent() { }

    public sealed record Focused(uint WindowId) : WindowEvent;
    public sealed record Blurred(uint WindowId) : WindowEvent;
    public sealed record Minimized(uint WindowId) : WindowEvent;
    public sealed record Maximized(uint WindowId) : WindowEvent;
    public sealed record Restored(uint WindowId) : WindowEvent;
    public sealed record Moved(uint WindowId, Point NewPosition) : WindowEvent;
    public sealed record Resized(uint WindowId, Size NewSize) : WindowEvent;
    public sealed record Created(uint WindowId) : WindowEvent;
    public sealed record Closed(uint WindowId) : WindowEvent;
    public sealed record EnteredFullScreen(uint WindowId) : WindowEvent;
    public sealed record ExitedFullScreen(uint WindowId) : WindowEvent;
    public sealed record CloseRequested(uint WindowId, EventRequest Request) : WindowEvent;
    public sealed record PropertyChanged(uint WindowId, WindowProperty Property) : WindowEvent;
    public sealed record OcclusionChanged(uint WindowId, WindowOcclusionState OcclusionState) : WindowEvent;
    public sealed record Docked(uint WindowId, WindowDockSide Side) : WindowEvent;
    public sealed record Undocked(uint WindowId) : WindowEvent;
    public sealed record ScaleFactorChanged(uint WindowId, double ScaleFactor) : WindowEvent;
    public sealed record DismissRequested(uint WindowId) : WindowEvent;
    public sealed record ModifiersChanged(uint WindowId, uint Modifiers) : WindowEvent;

    internal static WindowEvent? FromRaw(in native_window_event_t raw)
    {
        switch (raw.type)
        {
            case 0: return new Focused(raw.window_id);
            case 1: return new Blurred(raw.window_id);
            case 2: return new Minimized(raw.window_id);
            case 3: return new Maximized(raw.window_id);
            case 4: return new Restored(raw.window_id);
            case 5: return new Moved(raw.window_id, Point.FromRaw(in raw.data.moved.new_position));
            case 6: return new Resized(raw.window_id, Size.FromRaw(in raw.data.resized.new_size));
            case 7: return new Created(raw.window_id);
            case 8: return new Closed(raw.window_id);
            case 9: return new EnteredFullScreen(raw.window_id);
            case 10: return new ExitedFullScreen(raw.window_id);
            case 11: return new CloseRequested(raw.window_id, new EventRequest(raw.data.close_requested.request, ownsHandle: false));
            case 12: return new PropertyChanged(raw.window_id, (WindowProperty)raw.data.property_changed.property);
            case 13: return new OcclusionChanged(raw.window_id, (WindowOcclusionState)raw.data.occlusion_changed.occlusion_state);
            case 14: return new Docked(raw.window_id, (WindowDockSide)raw.data.docked.side);
            case 15: return new Undocked(raw.window_id);
            case 16: return new ScaleFactorChanged(raw.window_id, raw.data.scale_factor_changed.scale_factor);
            case 17: return new DismissRequested(raw.window_id);
            case 18: return new ModifiersChanged(raw.window_id, raw.data.modifiers_changed.modifiers);
            default: return null;
        }
    }
}

/// <summary>Owned handle to a native Window.</summary>
public sealed partial class Window : IDisposable
{
    private ulong _nativeHandle;
    public ulong NativeHandle => Volatile.Read(ref _nativeHandle);
    private readonly bool _ownsHandle;

    public Window(ulong nativeHandle, bool ownsHandle = true)
    {
        _nativeHandle = nativeHandle;
        _ownsHandle = ownsHandle;
        if (!ownsHandle)
        {
            GC.SuppressFinalize(this);
        }
    }

    ~Window() => ReleaseHandle(finalizing: true);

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
                Interop.native_window_free(handle);
            }
        }
    }

    /// <summary>Creates a new Window; returns null if the native side failed.</summary>
    public static Window? Create()
    {
        var handle = Interop.native_window_create();
        return handle == 0 ? null : new Window(handle);
    }

    /// <summary>Creates a new Window; returns null if the native side failed.</summary>
    public static Window? CreateWithNativeWindow(IntPtr nativeWindow)
    {
        var handle = Interop.native_window_create_with_native_window(nativeWindow);
        return handle == 0 ? null : new Window(handle);
    }

    public static bool IsCloseSupported()
    {
        var rawResult = Interop.native_window_is_close_supported();
        return rawResult;
    }

    public bool Close()
    {
        try
        {
            var rawResult = Interop.native_window_close(NativeHandle);
            return rawResult;
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public uint Id
    {
        get
        {
            try
            {
                var rawResult = Interop.native_window_get_id(NativeHandle);
                return rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public long NativeNumber
    {
        get
        {
            try
            {
                var rawResult = Interop.native_window_get_native_number(NativeHandle);
                return rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public View? ContentView
    {
        get
        {
            try
            {
                var rawResult = Interop.native_window_get_content_view(NativeHandle);
                return rawResult == 0 ? null : new View(rawResult);
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public void Focus()
    {
        try
        {
            Interop.native_window_focus(NativeHandle);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public void Blur()
    {
        try
        {
            Interop.native_window_blur(NativeHandle);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public bool IsFocused
    {
        get
        {
            try
            {
                var rawResult = Interop.native_window_is_focused(NativeHandle);
                return rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public uint CurrentModifiers
    {
        get
        {
            try
            {
                var rawResult = Interop.native_window_get_current_modifiers(NativeHandle);
                return rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public bool IsCapsLockOn
    {
        get
        {
            try
            {
                var rawResult = Interop.native_window_is_caps_lock_on(NativeHandle);
                return rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public uint SaveFocus()
    {
        try
        {
            var rawResult = Interop.native_window_save_focus(NativeHandle);
            return rawResult;
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public void ClearFocus()
    {
        try
        {
            Interop.native_window_clear_focus(NativeHandle);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public bool RestoreFocus(uint focusId)
    {
        try
        {
            var rawResult = Interop.native_window_restore_focus(NativeHandle, focusId);
            return rawResult;
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public bool DiscardSavedFocus(uint focusId)
    {
        try
        {
            var rawResult = Interop.native_window_discard_saved_focus(NativeHandle, focusId);
            return rawResult;
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public bool IsTextComposing
    {
        get
        {
            try
            {
                var rawResult = Interop.native_window_is_text_composing(NativeHandle);
                return rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public void Show()
    {
        try
        {
            Interop.native_window_show(NativeHandle);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public void ShowInactive()
    {
        try
        {
            Interop.native_window_show_inactive(NativeHandle);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public void Hide()
    {
        try
        {
            Interop.native_window_hide(NativeHandle);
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
                var rawResult = Interop.native_window_is_visible(NativeHandle);
                return rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public WindowOcclusionState OcclusionState
    {
        get
        {
            try
            {
                var rawResult = Interop.native_window_get_occlusion_state(NativeHandle);
                return (WindowOcclusionState)rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public static bool IsOcclusionStateSupported()
    {
        var rawResult = Interop.native_window_is_occlusion_state_supported();
        return rawResult;
    }

    public void Maximize()
    {
        try
        {
            Interop.native_window_maximize(NativeHandle);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public bool SetMaximizedVertically(bool isMaximizedVertically)
    {
        try
        {
            var rawResult = Interop.native_window_set_maximized_vertically(NativeHandle, isMaximizedVertically);
            return rawResult;
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public bool IsMaximizedVertically
    {
        get
        {
            try
            {
                var rawResult = Interop.native_window_is_maximized_vertically(NativeHandle);
                return rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public static bool IsVerticalMaximizeSupported()
    {
        var rawResult = Interop.native_window_is_vertical_maximize_supported();
        return rawResult;
    }

    public bool Dock(WindowDockSide side, double width)
    {
        try
        {
            var rawResult = Interop.native_window_dock(NativeHandle, (int)side, width);
            return rawResult;
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public bool Undock()
    {
        try
        {
            var rawResult = Interop.native_window_undock(NativeHandle);
            return rawResult;
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public WindowDockSide DockSide
    {
        get
        {
            try
            {
                var rawResult = Interop.native_window_get_dock_side(NativeHandle);
                return (WindowDockSide)rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public static bool IsDockingSupported()
    {
        var rawResult = Interop.native_window_is_docking_supported();
        return rawResult;
    }

    public void Unmaximize()
    {
        try
        {
            Interop.native_window_unmaximize(NativeHandle);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public bool IsMaximized
    {
        get
        {
            try
            {
                var rawResult = Interop.native_window_is_maximized(NativeHandle);
                return rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public void Minimize()
    {
        try
        {
            Interop.native_window_minimize(NativeHandle);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public void Restore()
    {
        try
        {
            Interop.native_window_restore(NativeHandle);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public bool IsMinimized
    {
        get
        {
            try
            {
                var rawResult = Interop.native_window_is_minimized(NativeHandle);
                return rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public void SetFullScreen(bool isFullScreen)
    {
        try
        {
            Interop.native_window_set_full_screen(NativeHandle, isFullScreen);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public bool IsFullScreen
    {
        get
        {
            try
            {
                var rawResult = Interop.native_window_is_full_screen(NativeHandle);
                return rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public void SetBounds(Rectangle bounds)
    {
        try
        {
            var rawBounds = bounds.ToRaw();
            Interop.native_window_set_bounds(NativeHandle, rawBounds);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public bool AnimateBounds(Rectangle bounds)
    {
        try
        {
            var rawBounds = bounds.ToRaw();
            var rawResult = Interop.native_window_animate_bounds(NativeHandle, rawBounds);
            return rawResult;
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public static bool IsBoundsAnimationSupported()
    {
        var rawResult = Interop.native_window_is_bounds_animation_supported();
        return rawResult;
    }

    public Rectangle Bounds
    {
        get
        {
            try
            {
                var rawResult = Interop.native_window_get_bounds(NativeHandle);
                return Rectangle.FromRaw(in rawResult);
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public void SetContentBounds(Rectangle bounds)
    {
        try
        {
            var rawBounds = bounds.ToRaw();
            Interop.native_window_set_content_bounds(NativeHandle, rawBounds);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public Rectangle ContentBounds
    {
        get
        {
            try
            {
                var rawResult = Interop.native_window_get_content_bounds(NativeHandle);
                return Rectangle.FromRaw(in rawResult);
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public Point ClientToScreen(Point clientPoint)
    {
        try
        {
            var rawClientPoint = clientPoint.ToRaw();
            var rawResult = Interop.native_window_client_to_screen(NativeHandle, rawClientPoint);
            return Point.FromRaw(in rawResult);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public Point ScreenToClient(Point screenPoint)
    {
        try
        {
            var rawScreenPoint = screenPoint.ToRaw();
            var rawResult = Interop.native_window_screen_to_client(NativeHandle, rawScreenPoint);
            return Point.FromRaw(in rawResult);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public EdgeInsets FrameInsets
    {
        get
        {
            try
            {
                var rawResult = Interop.native_window_get_frame_insets(NativeHandle);
                return EdgeInsets.FromRaw(in rawResult);
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public void SetSize(Size size, bool animate)
    {
        try
        {
            var rawSize = size.ToRaw();
            Interop.native_window_set_size(NativeHandle, rawSize, animate);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public Size Size
    {
        get
        {
            try
            {
                var rawResult = Interop.native_window_get_size(NativeHandle);
                return Size.FromRaw(in rawResult);
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public void SetContentSize(Size size)
    {
        try
        {
            var rawSize = size.ToRaw();
            Interop.native_window_set_content_size(NativeHandle, rawSize);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public Size ContentSize
    {
        get
        {
            try
            {
                var rawResult = Interop.native_window_get_content_size(NativeHandle);
                return Size.FromRaw(in rawResult);
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public void SetMinimumSize(Size size)
    {
        try
        {
            var rawSize = size.ToRaw();
            Interop.native_window_set_minimum_size(NativeHandle, rawSize);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public Size MinimumSize
    {
        get
        {
            try
            {
                var rawResult = Interop.native_window_get_minimum_size(NativeHandle);
                return Size.FromRaw(in rawResult);
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public void SetMaximumSize(Size size)
    {
        try
        {
            var rawSize = size.ToRaw();
            Interop.native_window_set_maximum_size(NativeHandle, rawSize);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public Size MaximumSize
    {
        get
        {
            try
            {
                var rawResult = Interop.native_window_get_maximum_size(NativeHandle);
                return Size.FromRaw(in rawResult);
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public void SetAspectRatio(double aspectRatio)
    {
        try
        {
            Interop.native_window_set_aspect_ratio(NativeHandle, aspectRatio);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public double AspectRatio
    {
        get
        {
            try
            {
                var rawResult = Interop.native_window_get_aspect_ratio(NativeHandle);
                return rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public void SetResizable(bool isResizable)
    {
        try
        {
            Interop.native_window_set_resizable(NativeHandle, isResizable);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public bool IsResizable
    {
        get
        {
            try
            {
                var rawResult = Interop.native_window_is_resizable(NativeHandle);
                return rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public void SetMovable(bool isMovable)
    {
        try
        {
            Interop.native_window_set_movable(NativeHandle, isMovable);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public bool IsMovable
    {
        get
        {
            try
            {
                var rawResult = Interop.native_window_is_movable(NativeHandle);
                return rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public void SetMinimizable(bool isMinimizable)
    {
        try
        {
            Interop.native_window_set_minimizable(NativeHandle, isMinimizable);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public bool IsMinimizable
    {
        get
        {
            try
            {
                var rawResult = Interop.native_window_is_minimizable(NativeHandle);
                return rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public void SetMaximizable(bool isMaximizable)
    {
        try
        {
            Interop.native_window_set_maximizable(NativeHandle, isMaximizable);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public bool IsMaximizable
    {
        get
        {
            try
            {
                var rawResult = Interop.native_window_is_maximizable(NativeHandle);
                return rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public void SetFullScreenable(bool isFullScreenable)
    {
        try
        {
            Interop.native_window_set_full_screenable(NativeHandle, isFullScreenable);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public bool IsFullScreenable
    {
        get
        {
            try
            {
                var rawResult = Interop.native_window_is_full_screenable(NativeHandle);
                return rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public void SetClosable(bool isClosable)
    {
        try
        {
            Interop.native_window_set_closable(NativeHandle, isClosable);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public bool IsClosable
    {
        get
        {
            try
            {
                var rawResult = Interop.native_window_is_closable(NativeHandle);
                return rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public void SetWindowControlButtonsVisible(bool isVisible)
    {
        try
        {
            Interop.native_window_set_window_control_buttons_visible(NativeHandle, isVisible);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public bool IsWindowControlButtonsVisible
    {
        get
        {
            try
            {
                var rawResult = Interop.native_window_is_window_control_buttons_visible(NativeHandle);
                return rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public void SetAlwaysOnTop(bool isAlwaysOnTop)
    {
        try
        {
            Interop.native_window_set_always_on_top(NativeHandle, isAlwaysOnTop);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public bool IsAlwaysOnTop
    {
        get
        {
            try
            {
                var rawResult = Interop.native_window_is_always_on_top(NativeHandle);
                return rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public bool SetLevel(WindowLevel level)
    {
        try
        {
            var rawResult = Interop.native_window_set_level(NativeHandle, (int)level);
            return rawResult;
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public WindowLevel Level
    {
        get
        {
            try
            {
                var rawResult = Interop.native_window_get_level(NativeHandle);
                return (WindowLevel)rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public void SetAlwaysOnBottom(bool isAlwaysOnBottom)
    {
        try
        {
            Interop.native_window_set_always_on_bottom(NativeHandle, isAlwaysOnBottom);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public bool IsAlwaysOnBottom
    {
        get
        {
            try
            {
                var rawResult = Interop.native_window_is_always_on_bottom(NativeHandle);
                return rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public bool SetParentWindow(Window? parent)
    {
        try
        {
            var rawResult = Interop.native_window_set_parent_window(NativeHandle, parent?.NativeHandle ?? 0);
            return rawResult;
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public Window? ParentWindow
    {
        get
        {
            try
            {
                var rawResult = Interop.native_window_get_parent_window(NativeHandle);
                return rawResult == 0 ? null : new Window(rawResult);
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public void SetNonActivating(bool isNonActivating)
    {
        try
        {
            Interop.native_window_set_non_activating(NativeHandle, isNonActivating);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public bool IsNonActivating
    {
        get
        {
            try
            {
                var rawResult = Interop.native_window_is_non_activating(NativeHandle);
                return rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public bool SetLightDismiss(bool isLightDismiss)
    {
        try
        {
            var rawResult = Interop.native_window_set_light_dismiss(NativeHandle, isLightDismiss);
            return rawResult;
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public bool IsLightDismiss
    {
        get
        {
            try
            {
                var rawResult = Interop.native_window_is_light_dismiss(NativeHandle);
                return rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public void SetPosition(Point point)
    {
        try
        {
            var rawPoint = point.ToRaw();
            Interop.native_window_set_position(NativeHandle, rawPoint);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public Point Position
    {
        get
        {
            try
            {
                var rawResult = Interop.native_window_get_position(NativeHandle);
                return Point.FromRaw(in rawResult);
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public void Center()
    {
        try
        {
            Interop.native_window_center(NativeHandle);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public void SetTitle(string title)
    {
        try
        {
            Interop.native_window_set_title(NativeHandle, title);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public string? Title
    {
        get
        {
            try
            {
                var rawResult = Interop.native_window_get_title(NativeHandle);
                return Interop.ConsumeString(rawResult);
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public bool SetTitleBarColors(Color background, Color foreground)
    {
        try
        {
            var rawBackground = background.ToRaw();
            var rawForeground = foreground.ToRaw();
            var rawResult = Interop.native_window_set_title_bar_colors(NativeHandle, rawBackground, rawForeground);
            return rawResult;
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public bool ResetTitleBarColors()
    {
        try
        {
            var rawResult = Interop.native_window_reset_title_bar_colors(NativeHandle);
            return rawResult;
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public bool SetFrameless(bool isFrameless)
    {
        try
        {
            var rawResult = Interop.native_window_set_frameless(NativeHandle, isFrameless);
            return rawResult;
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public bool IsFrameless
    {
        get
        {
            try
            {
                var rawResult = Interop.native_window_is_frameless(NativeHandle);
                return rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public void SetTitleBarStyle(TitleBarStyle style)
    {
        try
        {
            Interop.native_window_set_title_bar_style(NativeHandle, (int)style);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public TitleBarStyle TitleBarStyle
    {
        get
        {
            try
            {
                var rawResult = Interop.native_window_get_title_bar_style(NativeHandle);
                return (TitleBarStyle)rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public bool SetCornerPreference(WindowCornerPreference preference)
    {
        try
        {
            var rawResult = Interop.native_window_set_corner_preference(NativeHandle, (int)preference);
            return rawResult;
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public WindowCornerPreference CornerPreference
    {
        get
        {
            try
            {
                var rawResult = Interop.native_window_get_corner_preference(NativeHandle);
                return (WindowCornerPreference)rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public static bool IsCornerPreferenceSupported()
    {
        var rawResult = Interop.native_window_is_corner_preference_supported();
        return rawResult;
    }

    public bool SetContentUnderTitleBar(bool isContentUnderTitleBar)
    {
        try
        {
            var rawResult = Interop.native_window_set_content_under_title_bar(NativeHandle, isContentUnderTitleBar);
            return rawResult;
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public bool IsContentUnderTitleBar
    {
        get
        {
            try
            {
                var rawResult = Interop.native_window_is_content_under_title_bar(NativeHandle);
                return rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public static bool IsContentUnderTitleBarSupported()
    {
        var rawResult = Interop.native_window_is_content_under_title_bar_supported();
        return rawResult;
    }

    public bool SetContentProtection(bool isContentProtected)
    {
        try
        {
            var rawResult = Interop.native_window_set_content_protection(NativeHandle, isContentProtected);
            return rawResult;
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public bool IsContentProtected
    {
        get
        {
            try
            {
                var rawResult = Interop.native_window_is_content_protected(NativeHandle);
                return rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public static bool IsContentProtectionSupported()
    {
        var rawResult = Interop.native_window_is_content_protection_supported();
        return rawResult;
    }

    public void SetHasShadow(bool hasShadow)
    {
        try
        {
            Interop.native_window_set_has_shadow(NativeHandle, hasShadow);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public bool HasShadow
    {
        get
        {
            try
            {
                var rawResult = Interop.native_window_has_shadow(NativeHandle);
                return rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public bool SetCustomShadow(WindowShadow? shadow)
    {
        try
        {
            var rawResult = Interop.native_window_set_custom_shadow(NativeHandle, shadow?.NativeHandle ?? 0);
            return rawResult;
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public WindowShadow? CustomShadow
    {
        get
        {
            try
            {
                var rawResult = Interop.native_window_get_custom_shadow(NativeHandle);
                return rawResult == 0 ? null : new WindowShadow(rawResult);
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public void SetOpacity(float opacity)
    {
        try
        {
            Interop.native_window_set_opacity(NativeHandle, opacity);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public float Opacity
    {
        get
        {
            try
            {
                var rawResult = Interop.native_window_get_opacity(NativeHandle);
                return rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public bool SetVisualEffect(VisualEffect effect)
    {
        try
        {
            var rawResult = Interop.native_window_set_visual_effect(NativeHandle, (int)effect);
            return rawResult;
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public VisualEffect VisualEffect
    {
        get
        {
            try
            {
                var rawResult = Interop.native_window_get_visual_effect(NativeHandle);
                return (VisualEffect)rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public static bool IsVisualEffectSupported(VisualEffect effect)
    {
        var rawResult = Interop.native_window_is_visual_effect_supported((int)effect);
        return rawResult;
    }

    public bool SetBrightness(Brightness brightness)
    {
        try
        {
            var rawResult = Interop.native_window_set_brightness(NativeHandle, (int)brightness);
            return rawResult;
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public Brightness Brightness
    {
        get
        {
            try
            {
                var rawResult = Interop.native_window_get_brightness(NativeHandle);
                return (Brightness)rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public static bool IsBrightnessSupported()
    {
        var rawResult = Interop.native_window_is_brightness_supported();
        return rawResult;
    }

    public bool IsStatusBarWindow
    {
        get
        {
            try
            {
                var rawResult = Interop.native_window_is_status_bar_window(NativeHandle);
                return rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public bool SetShape(WindowShape? shape)
    {
        try
        {
            var rawResult = Interop.native_window_set_shape(NativeHandle, shape?.NativeHandle ?? 0);
            return rawResult;
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public bool IsShaped
    {
        get
        {
            try
            {
                var rawResult = Interop.native_window_is_shaped(NativeHandle);
                return rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public static bool IsShapeSupported()
    {
        var rawResult = Interop.native_window_is_shape_supported();
        return rawResult;
    }

    public bool SetInputShape(WindowShape? shape)
    {
        try
        {
            var rawResult = Interop.native_window_set_input_shape(NativeHandle, shape?.NativeHandle ?? 0);
            return rawResult;
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public bool IsInputShaped
    {
        get
        {
            try
            {
                var rawResult = Interop.native_window_is_input_shaped(NativeHandle);
                return rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public static bool IsInputShapeSupported()
    {
        var rawResult = Interop.native_window_is_input_shape_supported();
        return rawResult;
    }

    public void SetBackgroundColor(Color color)
    {
        try
        {
            var rawColor = color.ToRaw();
            Interop.native_window_set_background_color(NativeHandle, rawColor);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public Color BackgroundColor
    {
        get
        {
            try
            {
                var rawResult = Interop.native_window_get_background_color(NativeHandle);
                return Color.FromRaw(in rawResult);
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public void SetVisibleOnAllWorkspaces(bool isVisibleOnAllWorkspaces)
    {
        try
        {
            Interop.native_window_set_visible_on_all_workspaces(NativeHandle, isVisibleOnAllWorkspaces);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public bool IsVisibleOnAllWorkspaces
    {
        get
        {
            try
            {
                var rawResult = Interop.native_window_is_visible_on_all_workspaces(NativeHandle);
                return rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public bool SetVisibleOnFullScreen(bool isVisibleOnFullScreen)
    {
        try
        {
            var rawResult = Interop.native_window_set_visible_on_full_screen(NativeHandle, isVisibleOnFullScreen);
            return rawResult;
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public bool IsVisibleOnFullScreen
    {
        get
        {
            try
            {
                var rawResult = Interop.native_window_is_visible_on_full_screen(NativeHandle);
                return rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public static bool IsVisibleOnFullScreenSupported()
    {
        var rawResult = Interop.native_window_is_visible_on_full_screen_supported();
        return rawResult;
    }

    public bool GrabKeyboard()
    {
        try
        {
            var rawResult = Interop.native_window_grab_keyboard(NativeHandle);
            return rawResult;
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public bool UngrabKeyboard()
    {
        try
        {
            var rawResult = Interop.native_window_ungrab_keyboard(NativeHandle);
            return rawResult;
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public bool IsKeyboardGrabbed
    {
        get
        {
            try
            {
                var rawResult = Interop.native_window_is_keyboard_grabbed(NativeHandle);
                return rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public static bool IsKeyboardGrabSupported()
    {
        var rawResult = Interop.native_window_is_keyboard_grab_supported();
        return rawResult;
    }

    public void SetVisibleInTaskbar(bool isVisibleInTaskbar)
    {
        try
        {
            Interop.native_window_set_visible_in_taskbar(NativeHandle, isVisibleInTaskbar);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public bool IsVisibleInTaskbar
    {
        get
        {
            try
            {
                var rawResult = Interop.native_window_is_visible_in_taskbar(NativeHandle);
                return rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public WindowTaskbar? Taskbar
    {
        get
        {
            try
            {
                var rawResult = Interop.native_window_get_taskbar(NativeHandle);
                return rawResult == 0 ? null : new WindowTaskbar(rawResult);
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public bool SetIgnoreMouseEvents(bool isIgnoreMouseEvents, bool forward)
    {
        try
        {
            var rawResult = Interop.native_window_set_ignore_mouse_events(NativeHandle, isIgnoreMouseEvents, forward);
            return rawResult;
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public bool IsIgnoreMouseEvents
    {
        get
        {
            try
            {
                var rawResult = Interop.native_window_is_ignore_mouse_events(NativeHandle);
                return rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public bool IsMouseMoveForwardingEnabled
    {
        get
        {
            try
            {
                var rawResult = Interop.native_window_is_mouse_move_forwarding_enabled(NativeHandle);
                return rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public static bool IsMouseMoveForwardingSupported()
    {
        var rawResult = Interop.native_window_is_mouse_move_forwarding_supported();
        return rawResult;
    }

    public void SetFocusable(bool isFocusable)
    {
        try
        {
            Interop.native_window_set_focusable(NativeHandle, isFocusable);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public bool IsFocusable
    {
        get
        {
            try
            {
                var rawResult = Interop.native_window_is_focusable(NativeHandle);
                return rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public bool ShowSystemMenu(Point position)
    {
        try
        {
            var rawPosition = position.ToRaw();
            var rawResult = Interop.native_window_show_system_menu(NativeHandle, rawPosition);
            return rawResult;
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public static bool IsSystemMenuSupported()
    {
        var rawResult = Interop.native_window_is_system_menu_supported();
        return rawResult;
    }

    public bool SetMaximizeButtonBounds(Rectangle bounds)
    {
        try
        {
            var rawBounds = bounds.ToRaw();
            var rawResult = Interop.native_window_set_maximize_button_bounds(NativeHandle, rawBounds);
            return rawResult;
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public Rectangle MaximizeButtonBounds
    {
        get
        {
            try
            {
                var rawResult = Interop.native_window_get_maximize_button_bounds(NativeHandle);
                return Rectangle.FromRaw(in rawResult);
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public static bool IsMaximizeButtonBoundsSupported()
    {
        var rawResult = Interop.native_window_is_maximize_button_bounds_supported();
        return rawResult;
    }

    public bool PerformTitleBarDoubleClick()
    {
        try
        {
            var rawResult = Interop.native_window_perform_title_bar_double_click(NativeHandle);
            return rawResult;
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public void StartDragging()
    {
        try
        {
            Interop.native_window_start_dragging(NativeHandle);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public void StartResizing(ResizeEdge edge)
    {
        try
        {
            Interop.native_window_start_resizing(NativeHandle, (int)edge);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    /// <summary>Platform-specific native object behind this handle.</summary>
    public IntPtr NativeObject
    {
        get
        {
            try
            {
                return Interop.native_window_get_native_object(NativeHandle);
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    /// <summary>Registers <paramref name="callback"/> for every WindowEvent this Window emits.</summary>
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
        try
        {
            return Interop.native_window_add_listener(NativeHandle, native, CallbackKeeper.Hold(native), CallbackKeeper.Release);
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
            return Interop.native_window_remove_listener(NativeHandle, listenerId);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

}

