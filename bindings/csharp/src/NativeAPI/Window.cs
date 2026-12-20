// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#nullable enable

using System;
using System.Collections.Generic;
using System.Runtime.InteropServices;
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
    public ulong NativeHandle { get; private set; }
    private readonly bool _ownsHandle;

    public Window(ulong nativeHandle, bool ownsHandle = true)
    {
        NativeHandle = nativeHandle;
        _ownsHandle = ownsHandle;
    }

    ~Window() => ReleaseHandle();

    public void Dispose()
    {
        ReleaseHandle();
        GC.SuppressFinalize(this);
    }

    private void ReleaseHandle()
    {
        if (_ownsHandle && NativeHandle != 0)
        {
            Interop.native_window_free(NativeHandle);
            NativeHandle = 0;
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
        var rawResult = Interop.native_window_close(NativeHandle);
        return rawResult;
    }

    public uint Id
    {
        get
        {
            var rawResult = Interop.native_window_get_id(NativeHandle);
            return rawResult;
        }
    }

    public long NativeNumber
    {
        get
        {
            var rawResult = Interop.native_window_get_native_number(NativeHandle);
            return rawResult;
        }
    }

    public View? ContentView
    {
        get
        {
            var rawResult = Interop.native_window_get_content_view(NativeHandle);
            return rawResult == 0 ? null : new View(rawResult);
        }
    }

    public void Focus()
    {
        Interop.native_window_focus(NativeHandle);
    }

    public void Blur()
    {
        Interop.native_window_blur(NativeHandle);
    }

    public bool IsFocused
    {
        get
        {
            var rawResult = Interop.native_window_is_focused(NativeHandle);
            return rawResult;
        }
    }

    public uint CurrentModifiers
    {
        get
        {
            var rawResult = Interop.native_window_get_current_modifiers(NativeHandle);
            return rawResult;
        }
    }

    public bool IsCapsLockOn
    {
        get
        {
            var rawResult = Interop.native_window_is_caps_lock_on(NativeHandle);
            return rawResult;
        }
    }

    public uint SaveFocus()
    {
        var rawResult = Interop.native_window_save_focus(NativeHandle);
        return rawResult;
    }

    public void ClearFocus()
    {
        Interop.native_window_clear_focus(NativeHandle);
    }

    public bool RestoreFocus(uint focusId)
    {
        var rawResult = Interop.native_window_restore_focus(NativeHandle, focusId);
        return rawResult;
    }

    public bool DiscardSavedFocus(uint focusId)
    {
        var rawResult = Interop.native_window_discard_saved_focus(NativeHandle, focusId);
        return rawResult;
    }

    public bool IsTextComposing
    {
        get
        {
            var rawResult = Interop.native_window_is_text_composing(NativeHandle);
            return rawResult;
        }
    }

    public void Show()
    {
        Interop.native_window_show(NativeHandle);
    }

    public void ShowInactive()
    {
        Interop.native_window_show_inactive(NativeHandle);
    }

    public void Hide()
    {
        Interop.native_window_hide(NativeHandle);
    }

    public bool IsVisible
    {
        get
        {
            var rawResult = Interop.native_window_is_visible(NativeHandle);
            return rawResult;
        }
    }

    public WindowOcclusionState OcclusionState
    {
        get
        {
            var rawResult = Interop.native_window_get_occlusion_state(NativeHandle);
            return (WindowOcclusionState)rawResult;
        }
    }

    public static bool IsOcclusionStateSupported()
    {
        var rawResult = Interop.native_window_is_occlusion_state_supported();
        return rawResult;
    }

    public void Maximize()
    {
        Interop.native_window_maximize(NativeHandle);
    }

    public bool SetMaximizedVertically(bool isMaximizedVertically)
    {
        var rawResult = Interop.native_window_set_maximized_vertically(NativeHandle, isMaximizedVertically);
        return rawResult;
    }

    public bool IsMaximizedVertically
    {
        get
        {
            var rawResult = Interop.native_window_is_maximized_vertically(NativeHandle);
            return rawResult;
        }
    }

    public static bool IsVerticalMaximizeSupported()
    {
        var rawResult = Interop.native_window_is_vertical_maximize_supported();
        return rawResult;
    }

    public bool Dock(WindowDockSide side, double width)
    {
        var rawResult = Interop.native_window_dock(NativeHandle, (int)side, width);
        return rawResult;
    }

    public bool Undock()
    {
        var rawResult = Interop.native_window_undock(NativeHandle);
        return rawResult;
    }

    public WindowDockSide DockSide
    {
        get
        {
            var rawResult = Interop.native_window_get_dock_side(NativeHandle);
            return (WindowDockSide)rawResult;
        }
    }

    public static bool IsDockingSupported()
    {
        var rawResult = Interop.native_window_is_docking_supported();
        return rawResult;
    }

    public void Unmaximize()
    {
        Interop.native_window_unmaximize(NativeHandle);
    }

    public bool IsMaximized
    {
        get
        {
            var rawResult = Interop.native_window_is_maximized(NativeHandle);
            return rawResult;
        }
    }

    public void Minimize()
    {
        Interop.native_window_minimize(NativeHandle);
    }

    public void Restore()
    {
        Interop.native_window_restore(NativeHandle);
    }

    public bool IsMinimized
    {
        get
        {
            var rawResult = Interop.native_window_is_minimized(NativeHandle);
            return rawResult;
        }
    }

    public void SetFullScreen(bool isFullScreen)
    {
        Interop.native_window_set_full_screen(NativeHandle, isFullScreen);
    }

    public bool IsFullScreen
    {
        get
        {
            var rawResult = Interop.native_window_is_full_screen(NativeHandle);
            return rawResult;
        }
    }

    public void SetBounds(Rectangle bounds)
    {
        var rawBounds = bounds.ToRaw();
        Interop.native_window_set_bounds(NativeHandle, rawBounds);
    }

    public bool AnimateBounds(Rectangle bounds)
    {
        var rawBounds = bounds.ToRaw();
        var rawResult = Interop.native_window_animate_bounds(NativeHandle, rawBounds);
        return rawResult;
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
            var rawResult = Interop.native_window_get_bounds(NativeHandle);
            return Rectangle.FromRaw(in rawResult);
        }
    }

    public void SetContentBounds(Rectangle bounds)
    {
        var rawBounds = bounds.ToRaw();
        Interop.native_window_set_content_bounds(NativeHandle, rawBounds);
    }

    public Rectangle ContentBounds
    {
        get
        {
            var rawResult = Interop.native_window_get_content_bounds(NativeHandle);
            return Rectangle.FromRaw(in rawResult);
        }
    }

    public Point ClientToScreen(Point clientPoint)
    {
        var rawClientPoint = clientPoint.ToRaw();
        var rawResult = Interop.native_window_client_to_screen(NativeHandle, rawClientPoint);
        return Point.FromRaw(in rawResult);
    }

    public Point ScreenToClient(Point screenPoint)
    {
        var rawScreenPoint = screenPoint.ToRaw();
        var rawResult = Interop.native_window_screen_to_client(NativeHandle, rawScreenPoint);
        return Point.FromRaw(in rawResult);
    }

    public EdgeInsets FrameInsets
    {
        get
        {
            var rawResult = Interop.native_window_get_frame_insets(NativeHandle);
            return EdgeInsets.FromRaw(in rawResult);
        }
    }

    public void SetSize(Size size, bool animate)
    {
        var rawSize = size.ToRaw();
        Interop.native_window_set_size(NativeHandle, rawSize, animate);
    }

    public Size Size
    {
        get
        {
            var rawResult = Interop.native_window_get_size(NativeHandle);
            return Size.FromRaw(in rawResult);
        }
    }

    public void SetContentSize(Size size)
    {
        var rawSize = size.ToRaw();
        Interop.native_window_set_content_size(NativeHandle, rawSize);
    }

    public Size ContentSize
    {
        get
        {
            var rawResult = Interop.native_window_get_content_size(NativeHandle);
            return Size.FromRaw(in rawResult);
        }
    }

    public void SetMinimumSize(Size size)
    {
        var rawSize = size.ToRaw();
        Interop.native_window_set_minimum_size(NativeHandle, rawSize);
    }

    public Size MinimumSize
    {
        get
        {
            var rawResult = Interop.native_window_get_minimum_size(NativeHandle);
            return Size.FromRaw(in rawResult);
        }
    }

    public void SetMaximumSize(Size size)
    {
        var rawSize = size.ToRaw();
        Interop.native_window_set_maximum_size(NativeHandle, rawSize);
    }

    public Size MaximumSize
    {
        get
        {
            var rawResult = Interop.native_window_get_maximum_size(NativeHandle);
            return Size.FromRaw(in rawResult);
        }
    }

    public void SetAspectRatio(double aspectRatio)
    {
        Interop.native_window_set_aspect_ratio(NativeHandle, aspectRatio);
    }

    public double AspectRatio
    {
        get
        {
            var rawResult = Interop.native_window_get_aspect_ratio(NativeHandle);
            return rawResult;
        }
    }

    public void SetResizable(bool isResizable)
    {
        Interop.native_window_set_resizable(NativeHandle, isResizable);
    }

    public bool IsResizable
    {
        get
        {
            var rawResult = Interop.native_window_is_resizable(NativeHandle);
            return rawResult;
        }
    }

    public void SetMovable(bool isMovable)
    {
        Interop.native_window_set_movable(NativeHandle, isMovable);
    }

    public bool IsMovable
    {
        get
        {
            var rawResult = Interop.native_window_is_movable(NativeHandle);
            return rawResult;
        }
    }

    public void SetMinimizable(bool isMinimizable)
    {
        Interop.native_window_set_minimizable(NativeHandle, isMinimizable);
    }

    public bool IsMinimizable
    {
        get
        {
            var rawResult = Interop.native_window_is_minimizable(NativeHandle);
            return rawResult;
        }
    }

    public void SetMaximizable(bool isMaximizable)
    {
        Interop.native_window_set_maximizable(NativeHandle, isMaximizable);
    }

    public bool IsMaximizable
    {
        get
        {
            var rawResult = Interop.native_window_is_maximizable(NativeHandle);
            return rawResult;
        }
    }

    public void SetFullScreenable(bool isFullScreenable)
    {
        Interop.native_window_set_full_screenable(NativeHandle, isFullScreenable);
    }

    public bool IsFullScreenable
    {
        get
        {
            var rawResult = Interop.native_window_is_full_screenable(NativeHandle);
            return rawResult;
        }
    }

    public void SetClosable(bool isClosable)
    {
        Interop.native_window_set_closable(NativeHandle, isClosable);
    }

    public bool IsClosable
    {
        get
        {
            var rawResult = Interop.native_window_is_closable(NativeHandle);
            return rawResult;
        }
    }

    public void SetWindowControlButtonsVisible(bool isVisible)
    {
        Interop.native_window_set_window_control_buttons_visible(NativeHandle, isVisible);
    }

    public bool IsWindowControlButtonsVisible
    {
        get
        {
            var rawResult = Interop.native_window_is_window_control_buttons_visible(NativeHandle);
            return rawResult;
        }
    }

    public void SetAlwaysOnTop(bool isAlwaysOnTop)
    {
        Interop.native_window_set_always_on_top(NativeHandle, isAlwaysOnTop);
    }

    public bool IsAlwaysOnTop
    {
        get
        {
            var rawResult = Interop.native_window_is_always_on_top(NativeHandle);
            return rawResult;
        }
    }

    public bool SetLevel(WindowLevel level)
    {
        var rawResult = Interop.native_window_set_level(NativeHandle, (int)level);
        return rawResult;
    }

    public WindowLevel Level
    {
        get
        {
            var rawResult = Interop.native_window_get_level(NativeHandle);
            return (WindowLevel)rawResult;
        }
    }

    public void SetAlwaysOnBottom(bool isAlwaysOnBottom)
    {
        Interop.native_window_set_always_on_bottom(NativeHandle, isAlwaysOnBottom);
    }

    public bool IsAlwaysOnBottom
    {
        get
        {
            var rawResult = Interop.native_window_is_always_on_bottom(NativeHandle);
            return rawResult;
        }
    }

    public bool SetParentWindow(Window? parent)
    {
        var rawResult = Interop.native_window_set_parent_window(NativeHandle, parent?.NativeHandle ?? 0);
        return rawResult;
    }

    public Window? ParentWindow
    {
        get
        {
            var rawResult = Interop.native_window_get_parent_window(NativeHandle);
            return rawResult == 0 ? null : new Window(rawResult);
        }
    }

    public void SetNonActivating(bool isNonActivating)
    {
        Interop.native_window_set_non_activating(NativeHandle, isNonActivating);
    }

    public bool IsNonActivating
    {
        get
        {
            var rawResult = Interop.native_window_is_non_activating(NativeHandle);
            return rawResult;
        }
    }

    public bool SetLightDismiss(bool isLightDismiss)
    {
        var rawResult = Interop.native_window_set_light_dismiss(NativeHandle, isLightDismiss);
        return rawResult;
    }

    public bool IsLightDismiss
    {
        get
        {
            var rawResult = Interop.native_window_is_light_dismiss(NativeHandle);
            return rawResult;
        }
    }

    public void SetPosition(Point point)
    {
        var rawPoint = point.ToRaw();
        Interop.native_window_set_position(NativeHandle, rawPoint);
    }

    public Point Position
    {
        get
        {
            var rawResult = Interop.native_window_get_position(NativeHandle);
            return Point.FromRaw(in rawResult);
        }
    }

    public void Center()
    {
        Interop.native_window_center(NativeHandle);
    }

    public void SetTitle(string title)
    {
        Interop.native_window_set_title(NativeHandle, title);
    }

    public string? Title
    {
        get
        {
            var rawResult = Interop.native_window_get_title(NativeHandle);
            return Interop.ConsumeString(rawResult);
        }
    }

    public bool SetTitleBarColors(Color background, Color foreground)
    {
        var rawBackground = background.ToRaw();
        var rawForeground = foreground.ToRaw();
        var rawResult = Interop.native_window_set_title_bar_colors(NativeHandle, rawBackground, rawForeground);
        return rawResult;
    }

    public bool ResetTitleBarColors()
    {
        var rawResult = Interop.native_window_reset_title_bar_colors(NativeHandle);
        return rawResult;
    }

    public bool SetFrameless(bool isFrameless)
    {
        var rawResult = Interop.native_window_set_frameless(NativeHandle, isFrameless);
        return rawResult;
    }

    public bool IsFrameless
    {
        get
        {
            var rawResult = Interop.native_window_is_frameless(NativeHandle);
            return rawResult;
        }
    }

    public void SetTitleBarStyle(TitleBarStyle style)
    {
        Interop.native_window_set_title_bar_style(NativeHandle, (int)style);
    }

    public TitleBarStyle TitleBarStyle
    {
        get
        {
            var rawResult = Interop.native_window_get_title_bar_style(NativeHandle);
            return (TitleBarStyle)rawResult;
        }
    }

    public bool SetCornerPreference(WindowCornerPreference preference)
    {
        var rawResult = Interop.native_window_set_corner_preference(NativeHandle, (int)preference);
        return rawResult;
    }

    public WindowCornerPreference CornerPreference
    {
        get
        {
            var rawResult = Interop.native_window_get_corner_preference(NativeHandle);
            return (WindowCornerPreference)rawResult;
        }
    }

    public static bool IsCornerPreferenceSupported()
    {
        var rawResult = Interop.native_window_is_corner_preference_supported();
        return rawResult;
    }

    public bool SetContentUnderTitleBar(bool isContentUnderTitleBar)
    {
        var rawResult = Interop.native_window_set_content_under_title_bar(NativeHandle, isContentUnderTitleBar);
        return rawResult;
    }

    public bool IsContentUnderTitleBar
    {
        get
        {
            var rawResult = Interop.native_window_is_content_under_title_bar(NativeHandle);
            return rawResult;
        }
    }

    public static bool IsContentUnderTitleBarSupported()
    {
        var rawResult = Interop.native_window_is_content_under_title_bar_supported();
        return rawResult;
    }

    public bool SetContentProtection(bool isContentProtected)
    {
        var rawResult = Interop.native_window_set_content_protection(NativeHandle, isContentProtected);
        return rawResult;
    }

    public bool IsContentProtected
    {
        get
        {
            var rawResult = Interop.native_window_is_content_protected(NativeHandle);
            return rawResult;
        }
    }

    public static bool IsContentProtectionSupported()
    {
        var rawResult = Interop.native_window_is_content_protection_supported();
        return rawResult;
    }

    public void SetHasShadow(bool hasShadow)
    {
        Interop.native_window_set_has_shadow(NativeHandle, hasShadow);
    }

    public bool HasShadow
    {
        get
        {
            var rawResult = Interop.native_window_has_shadow(NativeHandle);
            return rawResult;
        }
    }

    public bool SetCustomShadow(WindowShadow? shadow)
    {
        var rawResult = Interop.native_window_set_custom_shadow(NativeHandle, shadow?.NativeHandle ?? 0);
        return rawResult;
    }

    public WindowShadow? CustomShadow
    {
        get
        {
            var rawResult = Interop.native_window_get_custom_shadow(NativeHandle);
            return rawResult == 0 ? null : new WindowShadow(rawResult);
        }
    }

    public void SetOpacity(float opacity)
    {
        Interop.native_window_set_opacity(NativeHandle, opacity);
    }

    public float Opacity
    {
        get
        {
            var rawResult = Interop.native_window_get_opacity(NativeHandle);
            return rawResult;
        }
    }

    public bool SetVisualEffect(VisualEffect effect)
    {
        var rawResult = Interop.native_window_set_visual_effect(NativeHandle, (int)effect);
        return rawResult;
    }

    public VisualEffect VisualEffect
    {
        get
        {
            var rawResult = Interop.native_window_get_visual_effect(NativeHandle);
            return (VisualEffect)rawResult;
        }
    }

    public static bool IsVisualEffectSupported(VisualEffect effect)
    {
        var rawResult = Interop.native_window_is_visual_effect_supported((int)effect);
        return rawResult;
    }

    public bool SetBrightness(Brightness brightness)
    {
        var rawResult = Interop.native_window_set_brightness(NativeHandle, (int)brightness);
        return rawResult;
    }

    public Brightness Brightness
    {
        get
        {
            var rawResult = Interop.native_window_get_brightness(NativeHandle);
            return (Brightness)rawResult;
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
            var rawResult = Interop.native_window_is_status_bar_window(NativeHandle);
            return rawResult;
        }
    }

    public bool SetShape(WindowShape? shape)
    {
        var rawResult = Interop.native_window_set_shape(NativeHandle, shape?.NativeHandle ?? 0);
        return rawResult;
    }

    public bool IsShaped
    {
        get
        {
            var rawResult = Interop.native_window_is_shaped(NativeHandle);
            return rawResult;
        }
    }

    public static bool IsShapeSupported()
    {
        var rawResult = Interop.native_window_is_shape_supported();
        return rawResult;
    }

    public bool SetInputShape(WindowShape? shape)
    {
        var rawResult = Interop.native_window_set_input_shape(NativeHandle, shape?.NativeHandle ?? 0);
        return rawResult;
    }

    public bool IsInputShaped
    {
        get
        {
            var rawResult = Interop.native_window_is_input_shaped(NativeHandle);
            return rawResult;
        }
    }

    public static bool IsInputShapeSupported()
    {
        var rawResult = Interop.native_window_is_input_shape_supported();
        return rawResult;
    }

    public void SetBackgroundColor(Color color)
    {
        var rawColor = color.ToRaw();
        Interop.native_window_set_background_color(NativeHandle, rawColor);
    }

    public Color BackgroundColor
    {
        get
        {
            var rawResult = Interop.native_window_get_background_color(NativeHandle);
            return Color.FromRaw(in rawResult);
        }
    }

    public void SetVisibleOnAllWorkspaces(bool isVisibleOnAllWorkspaces)
    {
        Interop.native_window_set_visible_on_all_workspaces(NativeHandle, isVisibleOnAllWorkspaces);
    }

    public bool IsVisibleOnAllWorkspaces
    {
        get
        {
            var rawResult = Interop.native_window_is_visible_on_all_workspaces(NativeHandle);
            return rawResult;
        }
    }

    public bool SetVisibleOnFullScreen(bool isVisibleOnFullScreen)
    {
        var rawResult = Interop.native_window_set_visible_on_full_screen(NativeHandle, isVisibleOnFullScreen);
        return rawResult;
    }

    public bool IsVisibleOnFullScreen
    {
        get
        {
            var rawResult = Interop.native_window_is_visible_on_full_screen(NativeHandle);
            return rawResult;
        }
    }

    public static bool IsVisibleOnFullScreenSupported()
    {
        var rawResult = Interop.native_window_is_visible_on_full_screen_supported();
        return rawResult;
    }

    public bool GrabKeyboard()
    {
        var rawResult = Interop.native_window_grab_keyboard(NativeHandle);
        return rawResult;
    }

    public bool UngrabKeyboard()
    {
        var rawResult = Interop.native_window_ungrab_keyboard(NativeHandle);
        return rawResult;
    }

    public bool IsKeyboardGrabbed
    {
        get
        {
            var rawResult = Interop.native_window_is_keyboard_grabbed(NativeHandle);
            return rawResult;
        }
    }

    public static bool IsKeyboardGrabSupported()
    {
        var rawResult = Interop.native_window_is_keyboard_grab_supported();
        return rawResult;
    }

    public void SetVisibleInTaskbar(bool isVisibleInTaskbar)
    {
        Interop.native_window_set_visible_in_taskbar(NativeHandle, isVisibleInTaskbar);
    }

    public bool IsVisibleInTaskbar
    {
        get
        {
            var rawResult = Interop.native_window_is_visible_in_taskbar(NativeHandle);
            return rawResult;
        }
    }

    public WindowTaskbar? Taskbar
    {
        get
        {
            var rawResult = Interop.native_window_get_taskbar(NativeHandle);
            return rawResult == 0 ? null : new WindowTaskbar(rawResult);
        }
    }

    public bool SetIgnoreMouseEvents(bool isIgnoreMouseEvents, bool forward)
    {
        var rawResult = Interop.native_window_set_ignore_mouse_events(NativeHandle, isIgnoreMouseEvents, forward);
        return rawResult;
    }

    public bool IsIgnoreMouseEvents
    {
        get
        {
            var rawResult = Interop.native_window_is_ignore_mouse_events(NativeHandle);
            return rawResult;
        }
    }

    public bool IsMouseMoveForwardingEnabled
    {
        get
        {
            var rawResult = Interop.native_window_is_mouse_move_forwarding_enabled(NativeHandle);
            return rawResult;
        }
    }

    public static bool IsMouseMoveForwardingSupported()
    {
        var rawResult = Interop.native_window_is_mouse_move_forwarding_supported();
        return rawResult;
    }

    public void SetFocusable(bool isFocusable)
    {
        Interop.native_window_set_focusable(NativeHandle, isFocusable);
    }

    public bool IsFocusable
    {
        get
        {
            var rawResult = Interop.native_window_is_focusable(NativeHandle);
            return rawResult;
        }
    }

    public bool ShowSystemMenu(Point position)
    {
        var rawPosition = position.ToRaw();
        var rawResult = Interop.native_window_show_system_menu(NativeHandle, rawPosition);
        return rawResult;
    }

    public static bool IsSystemMenuSupported()
    {
        var rawResult = Interop.native_window_is_system_menu_supported();
        return rawResult;
    }

    public bool SetMaximizeButtonBounds(Rectangle bounds)
    {
        var rawBounds = bounds.ToRaw();
        var rawResult = Interop.native_window_set_maximize_button_bounds(NativeHandle, rawBounds);
        return rawResult;
    }

    public Rectangle MaximizeButtonBounds
    {
        get
        {
            var rawResult = Interop.native_window_get_maximize_button_bounds(NativeHandle);
            return Rectangle.FromRaw(in rawResult);
        }
    }

    public static bool IsMaximizeButtonBoundsSupported()
    {
        var rawResult = Interop.native_window_is_maximize_button_bounds_supported();
        return rawResult;
    }

    public bool PerformTitleBarDoubleClick()
    {
        var rawResult = Interop.native_window_perform_title_bar_double_click(NativeHandle);
        return rawResult;
    }

    public void StartDragging()
    {
        Interop.native_window_start_dragging(NativeHandle);
    }

    public void StartResizing(ResizeEdge edge)
    {
        Interop.native_window_start_resizing(NativeHandle, (int)edge);
    }

    /// <summary>Platform-specific native object behind this handle.</summary>
    public IntPtr NativeObject => Interop.native_window_get_native_object(NativeHandle);

    /// <summary>Registers <paramref name="callback"/> for every WindowEvent this Window emits.</summary>
    /// <remarks>
    /// The delegate is kept alive until the listener is removed or its emitter
    /// destroyed; the core releases it then.
    /// </remarks>
    public ulong AddListener(Action<WindowEvent> callback)
    {
        WindowEventNativeCallback native = (evt, userData) =>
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
        };
        return Interop.native_window_add_listener(NativeHandle, native, CallbackKeeper.Hold(native), CallbackKeeper.Release);
    }

    /// <summary>Unregisters a listener. Returns false if unknown.</summary>
    public bool RemoveListener(ulong listenerId)
    {
        return Interop.native_window_remove_listener(NativeHandle, listenerId);
    }

}

