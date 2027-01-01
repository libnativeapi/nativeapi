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
    Compact = 2,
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

public enum WindowOrientation
{
    Unspecified = 0,
    Portrait = 1,
    Landscape = 2,
    PortraitInverted = 3,
    LandscapeInverted = 4,
    Sensor = 5,
    SensorLandscape = 6,
    UserLocked = 7,
}

public struct PopupWindowOptions
{
    public bool NonActivating;
    public bool Frameless;
    public bool VisibleInTaskbar;
    public bool LightDismiss;
    public bool HasShadow;
    public WindowLevel Level;

    public PopupWindowOptions(bool nonActivating, bool frameless, bool visibleInTaskbar, bool lightDismiss, bool hasShadow, WindowLevel level)
    {
        NonActivating = nonActivating;
        Frameless = frameless;
        VisibleInTaskbar = visibleInTaskbar;
        LightDismiss = lightDismiss;
        HasShadow = hasShadow;
        Level = level;
    }

    internal static PopupWindowOptions FromRaw(in native_popup_window_options_t raw)
    {
        return new PopupWindowOptions(raw.non_activating != 0, raw.frameless != 0, raw.visible_in_taskbar != 0, raw.light_dismiss != 0, raw.has_shadow != 0, (WindowLevel)raw.level);
    }

    internal native_popup_window_options_t ToRaw()
    {
        var raw = new native_popup_window_options_t();
        raw.non_activating = (byte)(NonActivating ? 1 : 0);
        raw.frameless = (byte)(Frameless ? 1 : 0);
        raw.visible_in_taskbar = (byte)(VisibleInTaskbar ? 1 : 0);
        raw.light_dismiss = (byte)(LightDismiss ? 1 : 0);
        raw.has_shadow = (byte)(HasShadow ? 1 : 0);
        raw.level = (int)Level;
        return raw;
    }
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
    public sealed record SafeAreaInsetsChanged(uint WindowId, EdgeInsets SafeAreaInsets, EdgeInsets KeyboardInsets) : WindowEvent;
    public sealed record BecameKey(uint WindowId) : WindowEvent;
    public sealed record ResignedKey(uint WindowId) : WindowEvent;
    public sealed record BecameMain(uint WindowId) : WindowEvent;
    public sealed record ResignedMain(uint WindowId) : WindowEvent;
    public sealed record PasteRequested(uint WindowId) : WindowEvent;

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
            case 19: return new SafeAreaInsetsChanged(raw.window_id, EdgeInsets.FromRaw(in raw.data.safe_area_insets_changed.safe_area_insets), EdgeInsets.FromRaw(in raw.data.safe_area_insets_changed.keyboard_insets));
            case 20: return new BecameKey(raw.window_id);
            case 21: return new ResignedKey(raw.window_id);
            case 22: return new BecameMain(raw.window_id);
            case 23: return new ResignedMain(raw.window_id);
            case 24: return new PasteRequested(raw.window_id);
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
    public Window(ulong nativeHandle, bool ownsHandle = true) { _nativeHandle = nativeHandle; _ownsHandle = ownsHandle; if (!ownsHandle) GC.SuppressFinalize(this); }
    ~Window() => Interop.ReleaseHandle(ref _nativeHandle, _ownsHandle, true, Interop.native_window_free);
    public void Dispose() { Interop.ReleaseHandle(ref _nativeHandle, _ownsHandle, false, Interop.native_window_free); GC.SuppressFinalize(this); }

    /// <summary>Creates a new Window; returns null if the native side failed.</summary>
    public static Window? Create() => Interop.WrapOwned(Interop.native_window_create(), static __h => new Window(__h));

    /// <summary>Creates a new Window; returns null if the native side failed.</summary>
    public static Window? CreateWithNativeWindow(IntPtr nativeWindow) => Interop.WrapOwned(Interop.native_window_create_with_native_window(nativeWindow), static __h => new Window(__h));

    public static bool IsCloseSupported() => Interop.native_window_is_close_supported();

    public bool Close() => Interop.WithHandle(this, NativeHandle, __h => Interop.native_window_close(__h));

    public uint Id => Interop.WithHandle(this, NativeHandle, __h => Interop.native_window_get_id(__h));

    public long NativeNumber => Interop.WithHandle(this, NativeHandle, __h => Interop.native_window_get_native_number(__h));

    public View? ContentView => Interop.WithHandle(this, NativeHandle, __h => Interop.WrapOwned(Interop.native_window_get_content_view(__h), static __h => new View(__h)));

    public Image? CaptureContentImage() => Interop.WithHandle(this, NativeHandle, __h => Interop.WrapOwned(Interop.native_window_capture_content_image(__h), static __h => new Image(__h)));

    public void Focus() => Interop.WithHandle(this, NativeHandle, __h => Interop.native_window_focus(__h));

    public void Blur() => Interop.WithHandle(this, NativeHandle, __h => Interop.native_window_blur(__h));

    public bool IsFocused => Interop.WithHandle(this, NativeHandle, __h => Interop.native_window_is_focused(__h));

    public bool IsKeyWindow => Interop.WithHandle(this, NativeHandle, __h => Interop.native_window_is_key_window(__h));

    public static bool IsKeyWindowSupported() => Interop.native_window_is_key_window_supported();

    public bool IsMainWindow => Interop.WithHandle(this, NativeHandle, __h => Interop.native_window_is_main_window(__h));

    public static bool IsMainWindowSupported() => Interop.native_window_is_main_window_supported();

    public uint CurrentModifiers => Interop.WithHandle(this, NativeHandle, __h => Interop.native_window_get_current_modifiers(__h));

    public bool IsCapsLockOn => Interop.WithHandle(this, NativeHandle, __h => Interop.native_window_is_caps_lock_on(__h));

    public uint SaveFocus() => Interop.WithHandle(this, NativeHandle, __h => Interop.native_window_save_focus(__h));

    public void ClearFocus() => Interop.WithHandle(this, NativeHandle, __h => Interop.native_window_clear_focus(__h));

    public bool RestoreFocus(uint focusId) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_window_restore_focus(__h, focusId));

    public bool DiscardSavedFocus(uint focusId) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_window_discard_saved_focus(__h, focusId));

    public bool IsTextComposing => Interop.WithHandle(this, NativeHandle, __h => Interop.native_window_is_text_composing(__h));

    public void Show() => Interop.WithHandle(this, NativeHandle, __h => Interop.native_window_show(__h));

    public void ShowInactive() => Interop.WithHandle(this, NativeHandle, __h => Interop.native_window_show_inactive(__h));

    public void Hide() => Interop.WithHandle(this, NativeHandle, __h => Interop.native_window_hide(__h));

    public bool IsVisible => Interop.WithHandle(this, NativeHandle, __h => Interop.native_window_is_visible(__h));

    public WindowOcclusionState OcclusionState => Interop.WithHandle(this, NativeHandle, __h => (WindowOcclusionState)Interop.native_window_get_occlusion_state(__h));

    public static bool IsOcclusionStateSupported() => Interop.native_window_is_occlusion_state_supported();

    public void Maximize() => Interop.WithHandle(this, NativeHandle, __h => Interop.native_window_maximize(__h));

    public bool SetMaximizedVertically(bool isMaximizedVertically) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_window_set_maximized_vertically(__h, isMaximizedVertically));

    public bool IsMaximizedVertically => Interop.WithHandle(this, NativeHandle, __h => Interop.native_window_is_maximized_vertically(__h));

    public static bool IsVerticalMaximizeSupported() => Interop.native_window_is_vertical_maximize_supported();

    public bool Dock(WindowDockSide side, double width) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_window_dock(__h, (int)side, width));

    public bool Undock() => Interop.WithHandle(this, NativeHandle, __h => Interop.native_window_undock(__h));

    public WindowDockSide DockSide => Interop.WithHandle(this, NativeHandle, __h => (WindowDockSide)Interop.native_window_get_dock_side(__h));

    public static bool IsDockingSupported() => Interop.native_window_is_docking_supported();

    public void Unmaximize() => Interop.WithHandle(this, NativeHandle, __h => Interop.native_window_unmaximize(__h));

    public bool IsMaximized => Interop.WithHandle(this, NativeHandle, __h => Interop.native_window_is_maximized(__h));

    public void Minimize() => Interop.WithHandle(this, NativeHandle, __h => Interop.native_window_minimize(__h));

    public void Restore() => Interop.WithHandle(this, NativeHandle, __h => Interop.native_window_restore(__h));

    public bool IsMinimized => Interop.WithHandle(this, NativeHandle, __h => Interop.native_window_is_minimized(__h));

    public void SetFullScreen(bool isFullScreen) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_window_set_full_screen(__h, isFullScreen));

    public bool IsFullScreen => Interop.WithHandle(this, NativeHandle, __h => Interop.native_window_is_full_screen(__h));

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

    public static bool IsBoundsAnimationSupported() => Interop.native_window_is_bounds_animation_supported();

    public Rectangle Bounds => Interop.WithHandle(this, NativeHandle, __h => Rectangle.FromRaw(Interop.native_window_get_bounds(__h)));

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

    public Rectangle ContentBounds => Interop.WithHandle(this, NativeHandle, __h => Rectangle.FromRaw(Interop.native_window_get_content_bounds(__h)));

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

    public Rectangle ClientRectToScreen(Rectangle clientRect)
    {
        try
        {
            var rawClientRect = clientRect.ToRaw();
            var rawResult = Interop.native_window_client_rect_to_screen(NativeHandle, rawClientRect);
            return Rectangle.FromRaw(in rawResult);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public Rectangle ScreenRectToClient(Rectangle screenRect)
    {
        try
        {
            var rawScreenRect = screenRect.ToRaw();
            var rawResult = Interop.native_window_screen_rect_to_client(NativeHandle, rawScreenRect);
            return Rectangle.FromRaw(in rawResult);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public EdgeInsets FrameInsets => Interop.WithHandle(this, NativeHandle, __h => EdgeInsets.FromRaw(Interop.native_window_get_frame_insets(__h)));

    public double ScaleFactor => Interop.WithHandle(this, NativeHandle, __h => Interop.native_window_get_scale_factor(__h));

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

    public Size Size => Interop.WithHandle(this, NativeHandle, __h => Size.FromRaw(Interop.native_window_get_size(__h)));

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

    public Size ContentSize => Interop.WithHandle(this, NativeHandle, __h => Size.FromRaw(Interop.native_window_get_content_size(__h)));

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

    public Size MinimumSize => Interop.WithHandle(this, NativeHandle, __h => Size.FromRaw(Interop.native_window_get_minimum_size(__h)));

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

    public Size MaximumSize => Interop.WithHandle(this, NativeHandle, __h => Size.FromRaw(Interop.native_window_get_maximum_size(__h)));

    public void SetAspectRatio(double aspectRatio) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_window_set_aspect_ratio(__h, aspectRatio));

    public double AspectRatio => Interop.WithHandle(this, NativeHandle, __h => Interop.native_window_get_aspect_ratio(__h));

    public void SetResizable(bool isResizable) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_window_set_resizable(__h, isResizable));

    public bool IsResizable => Interop.WithHandle(this, NativeHandle, __h => Interop.native_window_is_resizable(__h));

    public void SetMovable(bool isMovable) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_window_set_movable(__h, isMovable));

    public bool IsMovable => Interop.WithHandle(this, NativeHandle, __h => Interop.native_window_is_movable(__h));

    public void SetMinimizable(bool isMinimizable) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_window_set_minimizable(__h, isMinimizable));

    public bool IsMinimizable => Interop.WithHandle(this, NativeHandle, __h => Interop.native_window_is_minimizable(__h));

    public void SetMaximizable(bool isMaximizable) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_window_set_maximizable(__h, isMaximizable));

    public bool IsMaximizable => Interop.WithHandle(this, NativeHandle, __h => Interop.native_window_is_maximizable(__h));

    public void SetFullScreenable(bool isFullScreenable) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_window_set_full_screenable(__h, isFullScreenable));

    public bool IsFullScreenable => Interop.WithHandle(this, NativeHandle, __h => Interop.native_window_is_full_screenable(__h));

    public void SetClosable(bool isClosable) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_window_set_closable(__h, isClosable));

    public bool IsClosable => Interop.WithHandle(this, NativeHandle, __h => Interop.native_window_is_closable(__h));

    public void SetWindowControlButtonsVisible(bool isVisible) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_window_set_window_control_buttons_visible(__h, isVisible));

    public bool IsWindowControlButtonsVisible => Interop.WithHandle(this, NativeHandle, __h => Interop.native_window_is_window_control_buttons_visible(__h));

    public void SetAlwaysOnTop(bool isAlwaysOnTop) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_window_set_always_on_top(__h, isAlwaysOnTop));

    public bool IsAlwaysOnTop => Interop.WithHandle(this, NativeHandle, __h => Interop.native_window_is_always_on_top(__h));

    public bool SetLevel(WindowLevel level) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_window_set_level(__h, (int)level));

    public WindowLevel Level => Interop.WithHandle(this, NativeHandle, __h => (WindowLevel)Interop.native_window_get_level(__h));

    public void SetAlwaysOnBottom(bool isAlwaysOnBottom) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_window_set_always_on_bottom(__h, isAlwaysOnBottom));

    public bool IsAlwaysOnBottom => Interop.WithHandle(this, NativeHandle, __h => Interop.native_window_is_always_on_bottom(__h));

    public bool SetParentWindow(Window? parent) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_window_set_parent_window(__h, parent?.NativeHandle ?? 0));

    public Window? ParentWindow => Interop.WithHandle(this, NativeHandle, __h => Interop.WrapOwned(Interop.native_window_get_parent_window(__h), static __h => new Window(__h)));

    public void SetNonActivating(bool isNonActivating) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_window_set_non_activating(__h, isNonActivating));

    public bool IsNonActivating => Interop.WithHandle(this, NativeHandle, __h => Interop.native_window_is_non_activating(__h));

    public bool SetLightDismiss(bool isLightDismiss) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_window_set_light_dismiss(__h, isLightDismiss));

    public bool IsLightDismiss => Interop.WithHandle(this, NativeHandle, __h => Interop.native_window_is_light_dismiss(__h));

    public bool SetPopupWindow(Window? parent, PopupWindowOptions options)
    {
        try
        {
            var rawOptions = options.ToRaw();
            var rawResult = Interop.native_window_set_popup_window(NativeHandle, parent?.NativeHandle ?? 0, rawOptions);
            return rawResult;
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public bool IsPopupWindow => Interop.WithHandle(this, NativeHandle, __h => Interop.native_window_is_popup_window(__h));

    public PopupWindowOptions PopupWindowOptions => Interop.WithHandle(this, NativeHandle, __h => PopupWindowOptions.FromRaw(Interop.native_window_get_popup_window_options(__h)));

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

    public Point Position => Interop.WithHandle(this, NativeHandle, __h => Point.FromRaw(Interop.native_window_get_position(__h)));

    public static bool IsPositioningSupported() => Interop.native_window_is_positioning_supported();

    public void Center() => Interop.WithHandle(this, NativeHandle, __h => Interop.native_window_center(__h));

    public void CenterOnActiveDisplay() => Interop.WithHandle(this, NativeHandle, __h => Interop.native_window_center_on_active_display(__h));

    public void SetTitle(string title) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_window_set_title(__h, title));

    public string? Title => Interop.WithHandle(this, NativeHandle, __h => Interop.ConsumeString(Interop.native_window_get_title(__h)));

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

    public bool ResetTitleBarColors() => Interop.WithHandle(this, NativeHandle, __h => Interop.native_window_reset_title_bar_colors(__h));

    public bool SetFrameless(bool isFrameless) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_window_set_frameless(__h, isFrameless));

    public bool IsFrameless => Interop.WithHandle(this, NativeHandle, __h => Interop.native_window_is_frameless(__h));

    public void SetTitleBarStyle(TitleBarStyle style) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_window_set_title_bar_style(__h, (int)style));

    public TitleBarStyle TitleBarStyle => Interop.WithHandle(this, NativeHandle, __h => (TitleBarStyle)Interop.native_window_get_title_bar_style(__h));

    public bool SetCornerPreference(WindowCornerPreference preference) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_window_set_corner_preference(__h, (int)preference));

    public WindowCornerPreference CornerPreference => Interop.WithHandle(this, NativeHandle, __h => (WindowCornerPreference)Interop.native_window_get_corner_preference(__h));

    public static bool IsCornerPreferenceSupported() => Interop.native_window_is_corner_preference_supported();

    public bool SetCornerRadius(double radius) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_window_set_corner_radius(__h, radius));

    public double CornerRadius => Interop.WithHandle(this, NativeHandle, __h => Interop.native_window_get_corner_radius(__h));

    public bool HasAttachedSheet => Interop.WithHandle(this, NativeHandle, __h => Interop.native_window_has_attached_sheet(__h));

    public void SetAccessibilityTitle(string title) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_window_set_accessibility_title(__h, title));

    public string? AccessibilityTitle => Interop.WithHandle(this, NativeHandle, __h => Interop.ConsumeString(Interop.native_window_get_accessibility_title(__h)));

    public void SetCloseButtonAccessibilityIdentifier(string identifier) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_window_set_close_button_accessibility_identifier(__h, identifier));

    public string? CloseButtonAccessibilityIdentifier => Interop.WithHandle(this, NativeHandle, __h => Interop.ConsumeString(Interop.native_window_get_close_button_accessibility_identifier(__h)));

    public bool SetContentUnderTitleBar(bool isContentUnderTitleBar) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_window_set_content_under_title_bar(__h, isContentUnderTitleBar));

    public bool IsContentUnderTitleBar => Interop.WithHandle(this, NativeHandle, __h => Interop.native_window_is_content_under_title_bar(__h));

    public static bool IsContentUnderTitleBarSupported() => Interop.native_window_is_content_under_title_bar_supported();

    public bool SetContentProtection(bool isContentProtected) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_window_set_content_protection(__h, isContentProtected));

    public bool IsContentProtected => Interop.WithHandle(this, NativeHandle, __h => Interop.native_window_is_content_protected(__h));

    public static bool IsContentProtectionSupported() => Interop.native_window_is_content_protection_supported();

    public void SetHasShadow(bool hasShadow) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_window_set_has_shadow(__h, hasShadow));

    public bool HasShadow => Interop.WithHandle(this, NativeHandle, __h => Interop.native_window_has_shadow(__h));

    public bool SetCustomShadow(WindowShadow? shadow) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_window_set_custom_shadow(__h, shadow?.NativeHandle ?? 0));

    public WindowShadow? CustomShadow => Interop.WithHandle(this, NativeHandle, __h => Interop.WrapOwned(Interop.native_window_get_custom_shadow(__h), static __h => new WindowShadow(__h)));

    public void SetOpacity(float opacity) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_window_set_opacity(__h, opacity));

    public float Opacity => Interop.WithHandle(this, NativeHandle, __h => Interop.native_window_get_opacity(__h));

    public bool SetVisualEffect(VisualEffect effect) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_window_set_visual_effect(__h, (int)effect));

    public VisualEffect VisualEffect => Interop.WithHandle(this, NativeHandle, __h => (VisualEffect)Interop.native_window_get_visual_effect(__h));

    public static bool IsVisualEffectSupported(VisualEffect effect) => Interop.native_window_is_visual_effect_supported((int)effect);

    public bool SetBrightness(Brightness brightness) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_window_set_brightness(__h, (int)brightness));

    public Brightness Brightness => Interop.WithHandle(this, NativeHandle, __h => (Brightness)Interop.native_window_get_brightness(__h));

    public static bool IsBrightnessSupported() => Interop.native_window_is_brightness_supported();

    public bool IsStatusBarWindow => Interop.WithHandle(this, NativeHandle, __h => Interop.native_window_is_status_bar_window(__h));

    public bool SetShape(WindowShape? shape) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_window_set_shape(__h, shape?.NativeHandle ?? 0));

    public bool IsShaped => Interop.WithHandle(this, NativeHandle, __h => Interop.native_window_is_shaped(__h));

    public static bool IsShapeSupported() => Interop.native_window_is_shape_supported();

    public bool SetInputShape(WindowShape? shape) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_window_set_input_shape(__h, shape?.NativeHandle ?? 0));

    public bool IsInputShaped => Interop.WithHandle(this, NativeHandle, __h => Interop.native_window_is_input_shaped(__h));

    public static bool IsInputShapeSupported() => Interop.native_window_is_input_shape_supported();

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

    public Color BackgroundColor => Interop.WithHandle(this, NativeHandle, __h => Color.FromRaw(Interop.native_window_get_background_color(__h)));

    public void SetVisibleOnAllWorkspaces(bool isVisibleOnAllWorkspaces) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_window_set_visible_on_all_workspaces(__h, isVisibleOnAllWorkspaces));

    public bool IsVisibleOnAllWorkspaces => Interop.WithHandle(this, NativeHandle, __h => Interop.native_window_is_visible_on_all_workspaces(__h));

    public bool SetVisibleOnFullScreen(bool isVisibleOnFullScreen) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_window_set_visible_on_full_screen(__h, isVisibleOnFullScreen));

    public bool IsVisibleOnFullScreen => Interop.WithHandle(this, NativeHandle, __h => Interop.native_window_is_visible_on_full_screen(__h));

    public static bool IsVisibleOnFullScreenSupported() => Interop.native_window_is_visible_on_full_screen_supported();

    public bool GrabKeyboard() => Interop.WithHandle(this, NativeHandle, __h => Interop.native_window_grab_keyboard(__h));

    public bool UngrabKeyboard() => Interop.WithHandle(this, NativeHandle, __h => Interop.native_window_ungrab_keyboard(__h));

    public bool IsKeyboardGrabbed => Interop.WithHandle(this, NativeHandle, __h => Interop.native_window_is_keyboard_grabbed(__h));

    public static bool IsKeyboardGrabSupported() => Interop.native_window_is_keyboard_grab_supported();

    public void SetVisibleInTaskbar(bool isVisibleInTaskbar) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_window_set_visible_in_taskbar(__h, isVisibleInTaskbar));

    public bool IsVisibleInTaskbar => Interop.WithHandle(this, NativeHandle, __h => Interop.native_window_is_visible_in_taskbar(__h));

    public WindowTaskbar? Taskbar => Interop.WithHandle(this, NativeHandle, __h => Interop.WrapOwned(Interop.native_window_get_taskbar(__h), static __h => new WindowTaskbar(__h)));

    public bool SetIgnoreMouseEvents(bool isIgnoreMouseEvents, bool forward) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_window_set_ignore_mouse_events(__h, isIgnoreMouseEvents, forward));

    public bool IsIgnoreMouseEvents => Interop.WithHandle(this, NativeHandle, __h => Interop.native_window_is_ignore_mouse_events(__h));

    public bool IsMouseMoveForwardingEnabled => Interop.WithHandle(this, NativeHandle, __h => Interop.native_window_is_mouse_move_forwarding_enabled(__h));

    public static bool IsMouseMoveForwardingSupported() => Interop.native_window_is_mouse_move_forwarding_supported();

    public void SetFocusable(bool isFocusable) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_window_set_focusable(__h, isFocusable));

    public bool IsFocusable => Interop.WithHandle(this, NativeHandle, __h => Interop.native_window_is_focusable(__h));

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

    public static bool IsSystemMenuSupported() => Interop.native_window_is_system_menu_supported();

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

    public Rectangle MaximizeButtonBounds => Interop.WithHandle(this, NativeHandle, __h => Rectangle.FromRaw(Interop.native_window_get_maximize_button_bounds(__h)));

    public static bool IsMaximizeButtonBoundsSupported() => Interop.native_window_is_maximize_button_bounds_supported();

    public bool PerformTitleBarDoubleClick() => Interop.WithHandle(this, NativeHandle, __h => Interop.native_window_perform_title_bar_double_click(__h));

    public void StartDragging() => Interop.WithHandle(this, NativeHandle, __h => Interop.native_window_start_dragging(__h));

    public void StartResizing(ResizeEdge edge) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_window_start_resizing(__h, (int)edge));

    public EdgeInsets SafeAreaInsets => Interop.WithHandle(this, NativeHandle, __h => EdgeInsets.FromRaw(Interop.native_window_get_safe_area_insets(__h)));

    public EdgeInsets KeyboardInsets => Interop.WithHandle(this, NativeHandle, __h => EdgeInsets.FromRaw(Interop.native_window_get_keyboard_insets(__h)));

    public bool SetEdgeToEdge(bool isEdgeToEdge) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_window_set_edge_to_edge(__h, isEdgeToEdge));

    public bool IsEdgeToEdge => Interop.WithHandle(this, NativeHandle, __h => Interop.native_window_is_edge_to_edge(__h));

    public bool SetSystemBarContentBrightness(Brightness brightness) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_window_set_system_bar_content_brightness(__h, (int)brightness));

    public Brightness SystemBarContentBrightness => Interop.WithHandle(this, NativeHandle, __h => (Brightness)Interop.native_window_get_system_bar_content_brightness(__h));

    public bool SetKeepScreenOn(bool isKeepScreenOn) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_window_set_keep_screen_on(__h, isKeepScreenOn));

    public bool IsKeepScreenOn => Interop.WithHandle(this, NativeHandle, __h => Interop.native_window_is_keep_screen_on(__h));

    public bool SetPreferredOrientation(WindowOrientation orientation) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_window_set_preferred_orientation(__h, (int)orientation));

    public WindowOrientation PreferredOrientation => Interop.WithHandle(this, NativeHandle, __h => (WindowOrientation)Interop.native_window_get_preferred_orientation(__h));

    public bool SetScreenLuminance(double luminance) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_window_set_screen_luminance(__h, luminance));

    public double ScreenLuminance => Interop.WithHandle(this, NativeHandle, __h => Interop.native_window_get_screen_luminance(__h));

    /// <summary>Platform-specific native object behind this handle.</summary>
    public IntPtr NativeObject => Interop.WithHandle(this, NativeHandle, Interop.native_window_get_native_object);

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

