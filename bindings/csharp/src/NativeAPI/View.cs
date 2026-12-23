// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#nullable enable

using System;
using System.Collections.Generic;
using System.Runtime.InteropServices;
using System.Threading;
using CNativeAPI;

namespace NativeAPI;

public enum ViewLayout
{
    Absolute = 0,
    Row = 1,
    Column = 2,
}

public enum ViewAlignment
{
    Stretch = 0,
    Start = 1,
    Center = 2,
    End = 3,
}

public enum TextAlignment
{
    Start = 0,
    Center = 1,
    End = 2,
}

public enum ViewCursor
{
    Inherit = 0,
    Default = 1,
    Pointer = 2,
    Text = 3,
    Crosshair = 4,
    Grab = 5,
    Grabbing = 6,
    ResizeHorizontal = 7,
    ResizeVertical = 8,
    NotAllowed = 9,
}

public enum ViewBackend
{
    Native = 0,
    WinUi3 = 1,
}

public enum ViewPointerEventKind
{
    Down = 0,
    Move = 1,
    Up = 2,
    Cancel = 3,
    Enter = 4,
    Leave = 5,
    SecondaryDown = 6,
}

public enum TextViewSubmitMode
{
    Newline = 0,
    Return = 1,
    CommandReturn = 2,
}

public struct TextRange
{
    public ulong Start;
    public ulong Length;

    public TextRange(ulong start, ulong length)
    {
        Start = start;
        Length = length;
    }

    internal static TextRange FromRaw(in native_text_range_t raw)
    {
        return new TextRange((ulong)raw.start.Value, (ulong)raw.length.Value);
    }

    internal native_text_range_t ToRaw()
    {
        var raw = new native_text_range_t();
        raw.start = new CULong(checked((nuint)Start));
        raw.length = new CULong(checked((nuint)Length));
        return raw;
    }
}

public struct TextMeasureOptions
{
    public string? FontFamily;
    public double FontSize;
    public int FontWeight;
    public bool Italic;
    public double MaxWidth;
    public int LineLimit;
    public double LineSpacing;
    public double Tracking;

    public TextMeasureOptions(string? fontFamily, double fontSize, int fontWeight, bool italic, double maxWidth, int lineLimit, double lineSpacing, double tracking)
    {
        FontFamily = fontFamily;
        FontSize = fontSize;
        FontWeight = fontWeight;
        Italic = italic;
        MaxWidth = maxWidth;
        LineLimit = lineLimit;
        LineSpacing = lineSpacing;
        Tracking = tracking;
    }

    internal static TextMeasureOptions FromRaw(in native_text_measure_options_t raw)
    {
        return new TextMeasureOptions(Marshal.PtrToStringUTF8(raw.font_family), raw.font_size, raw.font_weight, raw.italic != 0, raw.max_width, raw.line_limit, raw.line_spacing, raw.tracking);
    }

    internal native_text_measure_options_t ToRaw()
    {
        var raw = new native_text_measure_options_t();
        raw.font_family = Marshal.StringToCoTaskMemUTF8(FontFamily);
        raw.font_size = FontSize;
        raw.font_weight = FontWeight;
        raw.italic = (byte)(Italic ? 1 : 0);
        raw.max_width = MaxWidth;
        raw.line_limit = LineLimit;
        raw.line_spacing = LineSpacing;
        raw.tracking = Tracking;
        return raw;
    }

    internal static void ReleaseRaw(ref native_text_measure_options_t raw)
    {
        Marshal.FreeCoTaskMem(raw.font_family);
        raw.font_family = IntPtr.Zero;
    }
}

public struct FontMetricsOptions
{
    public string? FontFamily;
    public double FontSize;
    public int FontWeight;
    public bool Italic;

    public FontMetricsOptions(string? fontFamily, double fontSize, int fontWeight, bool italic)
    {
        FontFamily = fontFamily;
        FontSize = fontSize;
        FontWeight = fontWeight;
        Italic = italic;
    }

    internal static FontMetricsOptions FromRaw(in native_font_metrics_options_t raw)
    {
        return new FontMetricsOptions(Marshal.PtrToStringUTF8(raw.font_family), raw.font_size, raw.font_weight, raw.italic != 0);
    }

    internal native_font_metrics_options_t ToRaw()
    {
        var raw = new native_font_metrics_options_t();
        raw.font_family = Marshal.StringToCoTaskMemUTF8(FontFamily);
        raw.font_size = FontSize;
        raw.font_weight = FontWeight;
        raw.italic = (byte)(Italic ? 1 : 0);
        return raw;
    }

    internal static void ReleaseRaw(ref native_font_metrics_options_t raw)
    {
        Marshal.FreeCoTaskMem(raw.font_family);
        raw.font_family = IntPtr.Zero;
    }
}

public struct FontMetrics
{
    public bool Valid;
    public bool IsFallback;
    public string? ResolvedFamily;
    public double FontSize;
    public double Ascent;
    public double Descent;
    public double Leading;
    public double LineHeight;
    public double CapHeight;
    public double XHeight;

    public FontMetrics(bool valid, bool isFallback, string? resolvedFamily, double fontSize, double ascent, double descent, double leading, double lineHeight, double capHeight, double xHeight)
    {
        Valid = valid;
        IsFallback = isFallback;
        ResolvedFamily = resolvedFamily;
        FontSize = fontSize;
        Ascent = ascent;
        Descent = descent;
        Leading = leading;
        LineHeight = lineHeight;
        CapHeight = capHeight;
        XHeight = xHeight;
    }

    internal static FontMetrics FromRaw(in native_font_metrics_t raw)
    {
        return new FontMetrics(raw.valid != 0, raw.is_fallback != 0, Marshal.PtrToStringUTF8(raw.resolved_family), raw.font_size, raw.ascent, raw.descent, raw.leading, raw.line_height, raw.cap_height, raw.x_height);
    }

    internal native_font_metrics_t ToRaw()
    {
        var raw = new native_font_metrics_t();
        raw.valid = (byte)(Valid ? 1 : 0);
        raw.is_fallback = (byte)(IsFallback ? 1 : 0);
        raw.resolved_family = Marshal.StringToCoTaskMemUTF8(ResolvedFamily);
        raw.font_size = FontSize;
        raw.ascent = Ascent;
        raw.descent = Descent;
        raw.leading = Leading;
        raw.line_height = LineHeight;
        raw.cap_height = CapHeight;
        raw.x_height = XHeight;
        return raw;
    }

    internal static void ReleaseRaw(ref native_font_metrics_t raw)
    {
        Marshal.FreeCoTaskMem(raw.resolved_family);
        raw.resolved_family = IntPtr.Zero;
    }
}

public struct ViewFrameUpdate
{
    public uint ViewId;
    public Rectangle Frame;

    public ViewFrameUpdate(uint viewId, Rectangle frame)
    {
        ViewId = viewId;
        Frame = frame;
    }

    internal static ViewFrameUpdate FromRaw(in native_view_frame_update_t raw)
    {
        return new ViewFrameUpdate(raw.view_id, Rectangle.FromRaw(in raw.frame));
    }

    internal native_view_frame_update_t ToRaw()
    {
        var raw = new native_view_frame_update_t();
        raw.view_id = ViewId;
        raw.frame = Frame.ToRaw();
        return raw;
    }

    internal static void ReleaseRaw(ref native_view_frame_update_t raw)
    {
    }
}

public struct TextRun
{
    public string? Text;
    public string? FontFamily;
    public double FontSize;
    public int FontWeight;
    public bool Italic;
    public bool Underline;
    public bool Strikethrough;
    public bool HasForeground;
    public Color Foreground;
    public double Tracking;
    public int LinkIndex;

    public TextRun(string? text, string? fontFamily, double fontSize, int fontWeight, bool italic, bool underline, bool strikethrough, bool hasForeground, Color foreground, double tracking, int linkIndex)
    {
        Text = text;
        FontFamily = fontFamily;
        FontSize = fontSize;
        FontWeight = fontWeight;
        Italic = italic;
        Underline = underline;
        Strikethrough = strikethrough;
        HasForeground = hasForeground;
        Foreground = foreground;
        Tracking = tracking;
        LinkIndex = linkIndex;
    }

    internal static TextRun FromRaw(in native_text_run_t raw)
    {
        return new TextRun(Marshal.PtrToStringUTF8(raw.text), Marshal.PtrToStringUTF8(raw.font_family), raw.font_size, raw.font_weight, raw.italic != 0, raw.underline != 0, raw.strikethrough != 0, raw.has_foreground != 0, Color.FromRaw(in raw.foreground), raw.tracking, raw.link_index);
    }

    internal native_text_run_t ToRaw()
    {
        var raw = new native_text_run_t();
        raw.text = Marshal.StringToCoTaskMemUTF8(Text);
        raw.font_family = Marshal.StringToCoTaskMemUTF8(FontFamily);
        raw.font_size = FontSize;
        raw.font_weight = FontWeight;
        raw.italic = (byte)(Italic ? 1 : 0);
        raw.underline = (byte)(Underline ? 1 : 0);
        raw.strikethrough = (byte)(Strikethrough ? 1 : 0);
        raw.has_foreground = (byte)(HasForeground ? 1 : 0);
        raw.foreground = Foreground.ToRaw();
        raw.tracking = Tracking;
        raw.link_index = LinkIndex;
        return raw;
    }

    internal static void ReleaseRaw(ref native_text_run_t raw)
    {
        Marshal.FreeCoTaskMem(raw.text);
        raw.text = IntPtr.Zero;
        Marshal.FreeCoTaskMem(raw.font_family);
        raw.font_family = IntPtr.Zero;
    }
}

/// <summary>One ViewEvent, in its concrete form.</summary>
public abstract record ViewEvent
{
    private ViewEvent() { }

    public sealed record Focused(uint ViewId) : ViewEvent;
    public sealed record Blurred(uint ViewId) : ViewEvent;
    public sealed record ButtonClicked(uint ViewId) : ViewEvent;
    public sealed record TextFieldChanged(uint ViewId, string? Text) : ViewEvent;
    public sealed record TextFieldSubmitted(uint ViewId) : ViewEvent;
    public sealed record Updating(uint ViewId) : ViewEvent;
    public sealed record Resized(uint ViewId, Size NewSize) : ViewEvent;
    public sealed record Pointer(uint ViewId, ViewPointerEventKind Kind, double RootX, double RootY, int Modifiers, int ClickCount) : ViewEvent;
    public sealed record Scroll(uint ViewId, double RootX, double RootY, double DeltaX, double DeltaY, int Modifiers) : ViewEvent;
    public sealed record Key(uint ViewId, int KeyCode, bool KeyDown, int Modifiers, string? Characters, EventRequest Request) : ViewEvent;
    public sealed record TextViewChanged(uint ViewId, string? Text) : ViewEvent;
    public sealed record TextViewSubmitted(uint ViewId) : ViewEvent;
    public sealed record TextViewContentHeightChanged(uint ViewId, double ContentHeight) : ViewEvent;
    public sealed record TextViewPasteRequested(uint ViewId, EventRequest Request) : ViewEvent;

    internal static ViewEvent? FromRaw(in native_view_event_t raw)
    {
        switch (raw.type)
        {
            case 0: return new Focused(raw.view_id);
            case 1: return new Blurred(raw.view_id);
            case 2: return new ButtonClicked(raw.view_id);
            case 3: return new TextFieldChanged(raw.view_id, Marshal.PtrToStringUTF8(raw.data.text_field_changed.text));
            case 4: return new TextFieldSubmitted(raw.view_id);
            case 5: return new Updating(raw.view_id);
            case 6: return new Resized(raw.view_id, Size.FromRaw(in raw.data.resized.new_size));
            case 7: return new Pointer(raw.view_id, (ViewPointerEventKind)raw.data.pointer.kind, raw.data.pointer.root_x, raw.data.pointer.root_y, raw.data.pointer.modifiers, raw.data.pointer.click_count);
            case 8: return new Scroll(raw.view_id, raw.data.scroll.root_x, raw.data.scroll.root_y, raw.data.scroll.delta_x, raw.data.scroll.delta_y, raw.data.scroll.modifiers);
            case 9: return new Key(raw.view_id, raw.data.key.key_code, raw.data.key.key_down != 0, raw.data.key.modifiers, Marshal.PtrToStringUTF8(raw.data.key.characters), new EventRequest(raw.data.key.request, ownsHandle: false));
            case 10: return new TextViewChanged(raw.view_id, Marshal.PtrToStringUTF8(raw.data.text_view_changed.text));
            case 11: return new TextViewSubmitted(raw.view_id);
            case 12: return new TextViewContentHeightChanged(raw.view_id, raw.data.text_view_content_height_changed.content_height);
            case 13: return new TextViewPasteRequested(raw.view_id, new EventRequest(raw.data.text_view_paste_requested.request, ownsHandle: false));
            default: return null;
        }
    }
}

/// <summary>Owned handle to a native View.</summary>
public partial class View : IDisposable
{
    private ulong _nativeHandle;
    public ulong NativeHandle => Volatile.Read(ref _nativeHandle);
    private readonly bool _ownsHandle;
    public View(ulong nativeHandle, bool ownsHandle = true) { _nativeHandle = nativeHandle; _ownsHandle = ownsHandle; if (!ownsHandle) GC.SuppressFinalize(this); }
    ~View() => Interop.ReleaseHandle(ref _nativeHandle, _ownsHandle, true, Interop.native_view_free);
    public void Dispose() { Interop.ReleaseHandle(ref _nativeHandle, _ownsHandle, false, Interop.native_view_free); GC.SuppressFinalize(this); }

    /// <summary>Creates a new View; returns null if the native side failed.</summary>
    public static View? Create() => Interop.WrapOwned(Interop.native_view_create(), static __h => new View(__h));

    /// <summary>Creates a new View; returns null if the native side failed.</summary>
    public static View? CreateWithNativeView(IntPtr nativeView) => Interop.WrapOwned(Interop.native_view_create_with_native_view(nativeView), static __h => new View(__h));

    public static bool IsSupported() => Interop.native_view_is_supported();

    public static bool IsBackendSupported(ViewBackend backend) => Interop.native_view_is_backend_supported((int)backend);

    public static bool SetDefaultBackend(ViewBackend backend) => Interop.native_view_set_default_backend((int)backend);

    public static ViewBackend GetDefaultBackend() => (ViewBackend)Interop.native_view_get_default_backend();

    public static void BeginUpdates() => Interop.native_view_begin_updates();

    public static void EndUpdates(bool redraw) => Interop.native_view_end_updates(redraw);

    public static bool IsUpdating() => Interop.native_view_is_updating();

    public static void SetFrames(IReadOnlyList<ViewFrameUpdate> updates)
    {
        native_view_frame_update_t[]? rawUpdatesItems = null;
        var builtUpdatesCount = 0;
        var ptrUpdates = IntPtr.Zero;
        try
        {
            rawUpdatesItems = new native_view_frame_update_t[updates.Count];
            if (updates.Count > 0)
            {
                var itemSizeUpdates = Marshal.SizeOf<native_view_frame_update_t>();
                ptrUpdates = Marshal.AllocHGlobal(itemSizeUpdates * updates.Count);
                for (var i = 0; i < updates.Count; ++i)
                {
                    rawUpdatesItems[i] = updates[i].ToRaw();
                    builtUpdatesCount = i + 1;
                    Marshal.StructureToPtr(rawUpdatesItems[i], IntPtr.Add(ptrUpdates, i * itemSizeUpdates), false);
                }
            }
            Interop.native_view_set_frames(ptrUpdates, (nuint)rawUpdatesItems.Length);
        }
        finally
        {
            if (rawUpdatesItems is not null)
            {
                for (var i = 0; i < builtUpdatesCount; ++i)
                    ViewFrameUpdate.ReleaseRaw(ref rawUpdatesItems[i]);
            }
            if (ptrUpdates != IntPtr.Zero)
            {
                Marshal.FreeHGlobal(ptrUpdates);
            }
        }
    }

    public static Size MeasureText(string text, TextMeasureOptions options)
    {
        native_text_measure_options_t rawOptions = default;
        var hasRawOptions = false;
        try
        {
            rawOptions = options.ToRaw();
            hasRawOptions = true;
            var rawResult = Interop.native_view_measure_text(text, rawOptions);
            return Size.FromRaw(in rawResult);
        }
        finally
        {
            if (hasRawOptions) TextMeasureOptions.ReleaseRaw(ref rawOptions);
        }
    }

    public static FontMetrics MeasureFontMetrics(FontMetricsOptions options)
    {
        native_font_metrics_options_t rawOptions = default;
        var hasRawOptions = false;
        try
        {
            rawOptions = options.ToRaw();
            hasRawOptions = true;
            var rawResult = Interop.native_view_measure_font_metrics(rawOptions);
            var result = FontMetrics.FromRaw(in rawResult);
            Interop.native_font_metrics_free(ref rawResult);
            return result;
        }
        finally
        {
            if (hasRawOptions) FontMetricsOptions.ReleaseRaw(ref rawOptions);
        }
    }

    public bool RequestUpdate() => Interop.WithHandle(this, NativeHandle, __h => Interop.native_view_request_update(__h));

    public void CancelUpdate() => Interop.WithHandle(this, NativeHandle, __h => Interop.native_view_cancel_update(__h));

    public bool IsUpdatePending => Interop.WithHandle(this, NativeHandle, __h => Interop.native_view_is_update_pending(__h));

    public uint Id => Interop.WithHandle(this, NativeHandle, __h => Interop.native_view_get_id(__h));

    public ViewBackend Backend => Interop.WithHandle(this, NativeHandle, __h => (ViewBackend)Interop.native_view_get_backend(__h));

    public void AddSubview(View? subview) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_view_add_subview(__h, subview?.NativeHandle ?? 0));

    public void InsertSubview(ulong index, View? subview) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_view_insert_subview(__h, new CULong(checked((nuint)index)), subview?.NativeHandle ?? 0));

    public bool RemoveSubview(View? subview) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_view_remove_subview(__h, subview?.NativeHandle ?? 0));

    public bool RemoveSubviewAt(ulong index) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_view_remove_subview_at(__h, new CULong(checked((nuint)index))));

    public void ClearSubviews() => Interop.WithHandle(this, NativeHandle, __h => Interop.native_view_clear_subviews(__h));

    public ulong SubviewCount => Interop.WithHandle(this, NativeHandle, __h => (ulong)Interop.native_view_get_subview_count(__h).Value);

    public View? GetSubviewAt(ulong index) => Interop.WithHandle(this, NativeHandle, __h => Interop.WrapOwned(Interop.native_view_get_subview_at(__h, new CULong(checked((nuint)index))), static __h => new View(__h)));

    public View[] Subviews
    {
        get
        {
            try
            {
                var rawResult = Interop.native_view_get_subviews(NativeHandle);
                var count = rawResult.views == IntPtr.Zero ? 0 : checked((int)rawResult.count.Value);
                var items = new View[count];
                for (var i = 0; i < count; i++)
                {
                    items[i] = new View((ulong)Marshal.ReadInt64(rawResult.views, i * 8));
                }
                // The handles now belong to `items`; free just the array.
                Interop.native_view_list_release(ref rawResult);
                return items;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public View? Parent => Interop.WithHandle(this, NativeHandle, __h => Interop.WrapOwned(Interop.native_view_get_parent(__h), static __h => new View(__h)));

    public Window? Window => Interop.WithHandle(this, NativeHandle, __h => Interop.WrapOwned(Interop.native_view_get_window(__h), static __h => new Window(__h)));

    public void SetFrame(Rectangle frame)
    {
        try
        {
            var rawFrame = frame.ToRaw();
            Interop.native_view_set_frame(NativeHandle, rawFrame);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public Rectangle Frame => Interop.WithHandle(this, NativeHandle, __h => Rectangle.FromRaw(Interop.native_view_get_frame(__h)));

    public Rectangle BoundsInRoot => Interop.WithHandle(this, NativeHandle, __h => Rectangle.FromRaw(Interop.native_view_get_bounds_in_root(__h)));

    public void SetPreferredSize(Size size)
    {
        try
        {
            var rawSize = size.ToRaw();
            Interop.native_view_set_preferred_size(NativeHandle, rawSize);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public Size PreferredSize => Interop.WithHandle(this, NativeHandle, __h => Size.FromRaw(Interop.native_view_get_preferred_size(__h)));

    public Size IntrinsicSize => Interop.WithHandle(this, NativeHandle, __h => Size.FromRaw(Interop.native_view_get_intrinsic_size(__h)));

    public void SetFlex(double flex) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_view_set_flex(__h, flex));

    public double Flex => Interop.WithHandle(this, NativeHandle, __h => Interop.native_view_get_flex(__h));

    public void SetAlignment(ViewAlignment alignment) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_view_set_alignment(__h, (int)alignment));

    public ViewAlignment Alignment => Interop.WithHandle(this, NativeHandle, __h => (ViewAlignment)Interop.native_view_get_alignment(__h));

    public void SetLayout(ViewLayout layout) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_view_set_layout(__h, (int)layout));

    public ViewLayout Layout => Interop.WithHandle(this, NativeHandle, __h => (ViewLayout)Interop.native_view_get_layout(__h));

    public void SetSpacing(double spacing) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_view_set_spacing(__h, spacing));

    public double Spacing => Interop.WithHandle(this, NativeHandle, __h => Interop.native_view_get_spacing(__h));

    public void SetPadding(EdgeInsets padding)
    {
        try
        {
            var rawPadding = padding.ToRaw();
            Interop.native_view_set_padding(NativeHandle, rawPadding);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public EdgeInsets Padding => Interop.WithHandle(this, NativeHandle, __h => EdgeInsets.FromRaw(Interop.native_view_get_padding(__h)));

    public void SetVisible(bool isVisible) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_view_set_visible(__h, isVisible));

    public bool IsVisible => Interop.WithHandle(this, NativeHandle, __h => Interop.native_view_is_visible(__h));

    public void SetEnabled(bool isEnabled) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_view_set_enabled(__h, isEnabled));

    public bool IsEnabled => Interop.WithHandle(this, NativeHandle, __h => Interop.native_view_is_enabled(__h));

    public void SetBackgroundColor(Color color)
    {
        try
        {
            var rawColor = color.ToRaw();
            Interop.native_view_set_background_color(NativeHandle, rawColor);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public Color BackgroundColor => Interop.WithHandle(this, NativeHandle, __h => Color.FromRaw(Interop.native_view_get_background_color(__h)));

    public void SetBorder(Color color, double width)
    {
        try
        {
            var rawColor = color.ToRaw();
            Interop.native_view_set_border(NativeHandle, rawColor, width);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public Color BorderColor => Interop.WithHandle(this, NativeHandle, __h => Color.FromRaw(Interop.native_view_get_border_color(__h)));

    public double BorderWidth => Interop.WithHandle(this, NativeHandle, __h => Interop.native_view_get_border_width(__h));

    public void SetCornerRadius(double radius) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_view_set_corner_radius(__h, radius));

    public double CornerRadius => Interop.WithHandle(this, NativeHandle, __h => Interop.native_view_get_corner_radius(__h));

    public void SetOpacity(double opacity) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_view_set_opacity(__h, opacity));

    public double Opacity => Interop.WithHandle(this, NativeHandle, __h => Interop.native_view_get_opacity(__h));

    public void SetClipToBounds(bool isClipToBounds) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_view_set_clip_to_bounds(__h, isClipToBounds));

    public bool IsClipToBounds => Interop.WithHandle(this, NativeHandle, __h => Interop.native_view_is_clip_to_bounds(__h));

    public void SetHitTestVisible(bool isHitTestVisible) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_view_set_hit_test_visible(__h, isHitTestVisible));

    public bool IsHitTestVisible => Interop.WithHandle(this, NativeHandle, __h => Interop.native_view_is_hit_test_visible(__h));

    public void SetInactiveHoverEnabled(bool isInactiveHoverEnabled) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_view_set_inactive_hover_enabled(__h, isInactiveHoverEnabled));

    public bool IsInactiveHoverEnabled => Interop.WithHandle(this, NativeHandle, __h => Interop.native_view_is_inactive_hover_enabled(__h));

    public void SetShadow(Color color, double radius, double offsetX, double offsetY)
    {
        try
        {
            var rawColor = color.ToRaw();
            Interop.native_view_set_shadow(NativeHandle, rawColor, radius, offsetX, offsetY);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public void ClearShadow() => Interop.WithHandle(this, NativeHandle, __h => Interop.native_view_clear_shadow(__h));

    public bool HasShadow => Interop.WithHandle(this, NativeHandle, __h => Interop.native_view_has_shadow(__h));

    public void SetTransform(double scaleX, double scaleY, double rotationDegrees) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_view_set_transform(__h, scaleX, scaleY, rotationDegrees));

    public void ResetTransform() => Interop.WithHandle(this, NativeHandle, __h => Interop.native_view_reset_transform(__h));

    public void SetTooltip(string? tooltip) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_view_set_tooltip(__h, tooltip));

    public string? Tooltip => Interop.WithHandle(this, NativeHandle, __h => Interop.ConsumeString(Interop.native_view_get_tooltip(__h)));

    public void SetCursor(ViewCursor cursor) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_view_set_cursor(__h, (int)cursor));

    public ViewCursor Cursor => Interop.WithHandle(this, NativeHandle, __h => (ViewCursor)Interop.native_view_get_cursor(__h));

    public void SetAccessibilityLabel(string? label) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_view_set_accessibility_label(__h, label));

    public string? AccessibilityLabel => Interop.WithHandle(this, NativeHandle, __h => Interop.ConsumeString(Interop.native_view_get_accessibility_label(__h)));

    public void Focus() => Interop.WithHandle(this, NativeHandle, __h => Interop.native_view_focus(__h));

    public void Blur() => Interop.WithHandle(this, NativeHandle, __h => Interop.native_view_blur(__h));

    public bool IsFocused => Interop.WithHandle(this, NativeHandle, __h => Interop.native_view_is_focused(__h));

    /// <summary>Platform-specific native object behind this handle.</summary>
    public IntPtr NativeObject => Interop.WithHandle(this, NativeHandle, Interop.native_view_get_native_object);

    /// <summary>Registers <paramref name="callback"/> for every ViewEvent this View emits.</summary>
    /// <remarks>
    /// The delegate is kept alive until the listener is removed or its emitter
    /// destroyed; the core releases it then.
    /// </remarks>
    public ulong AddListener(Action<ViewEvent> callback)
    {
        ViewEventNativeCallback native = (evt, userData) =>
        {
            try
            {
                if (evt == IntPtr.Zero)
                {
                    return;
                }
                var value = ViewEvent.FromRaw(Marshal.PtrToStructure<native_view_event_t>(evt));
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
            return Interop.native_view_add_listener(NativeHandle, native, CallbackKeeper.Hold(native), CallbackKeeper.Release);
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
            return Interop.native_view_remove_listener(NativeHandle, listenerId);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

}

/// <summary>Owned handle to a native Label.</summary>
public partial class Label : View
{
    public Label(ulong nativeHandle, bool ownsHandle = true) : base(nativeHandle, ownsHandle) { }

    /// <summary>Creates a new Label; returns null if the native side failed.</summary>
    public static Label? Create(string text) => Interop.WrapOwned(Interop.native_label_create(text), static __h => new Label(__h));

    public void SetText(string text) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_label_set_text(__h, text));

    public string? Text => Interop.WithHandle(this, NativeHandle, __h => Interop.ConsumeString(Interop.native_label_get_text(__h)));

    public void SetTextColor(Color color)
    {
        try
        {
            var rawColor = color.ToRaw();
            Interop.native_label_set_text_color(NativeHandle, rawColor);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public Color TextColor => Interop.WithHandle(this, NativeHandle, __h => Color.FromRaw(Interop.native_label_get_text_color(__h)));

    public void SetFontSize(double size) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_label_set_font_size(__h, size));

    public double FontSize => Interop.WithHandle(this, NativeHandle, __h => Interop.native_label_get_font_size(__h));

    public void SetFontFamily(string? family) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_label_set_font_family(__h, family));

    public string? FontFamily => Interop.WithHandle(this, NativeHandle, __h => Interop.ConsumeString(Interop.native_label_get_font_family(__h)));

    public void SetFontWeight(int weight) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_label_set_font_weight(__h, weight));

    public int FontWeight => Interop.WithHandle(this, NativeHandle, __h => Interop.native_label_get_font_weight(__h));

    public void SetTextAlignment(TextAlignment alignment) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_label_set_text_alignment(__h, (int)alignment));

    public TextAlignment TextAlignment => Interop.WithHandle(this, NativeHandle, __h => (TextAlignment)Interop.native_label_get_text_alignment(__h));

    public void SetLineLimit(int limit) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_label_set_line_limit(__h, limit));

    public int LineLimit => Interop.WithHandle(this, NativeHandle, __h => Interop.native_label_get_line_limit(__h));

    public void SetLineHeight(double height) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_label_set_line_height(__h, height));

    public double LineHeight => Interop.WithHandle(this, NativeHandle, __h => Interop.native_label_get_line_height(__h));

    public void SetLineSpacing(double spacing) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_label_set_line_spacing(__h, spacing));

    public double LineSpacing => Interop.WithHandle(this, NativeHandle, __h => Interop.native_label_get_line_spacing(__h));

    public void SetTracking(double tracking) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_label_set_tracking(__h, tracking));

    public double Tracking => Interop.WithHandle(this, NativeHandle, __h => Interop.native_label_get_tracking(__h));

    public void SetTextRuns(IReadOnlyList<TextRun> runs)
    {
        native_text_run_t[]? rawRunsItems = null;
        var builtRunsCount = 0;
        var ptrRuns = IntPtr.Zero;
        try
        {
            rawRunsItems = new native_text_run_t[runs.Count];
            if (runs.Count > 0)
            {
                var itemSizeRuns = Marshal.SizeOf<native_text_run_t>();
                ptrRuns = Marshal.AllocHGlobal(itemSizeRuns * runs.Count);
                for (var i = 0; i < runs.Count; ++i)
                {
                    rawRunsItems[i] = runs[i].ToRaw();
                    builtRunsCount = i + 1;
                    Marshal.StructureToPtr(rawRunsItems[i], IntPtr.Add(ptrRuns, i * itemSizeRuns), false);
                }
            }
            Interop.native_label_set_text_runs(NativeHandle, ptrRuns, (nuint)rawRunsItems.Length);
        }
        finally
        {
            if (rawRunsItems is not null)
            {
                for (var i = 0; i < builtRunsCount; ++i)
                    TextRun.ReleaseRaw(ref rawRunsItems[i]);
            }
            if (ptrRuns != IntPtr.Zero)
            {
                Marshal.FreeHGlobal(ptrRuns);
            }
            GC.KeepAlive(this);
        }
    }

    public void ClearTextRuns() => Interop.WithHandle(this, NativeHandle, __h => Interop.native_label_clear_text_runs(__h));

}

/// <summary>Owned handle to a native Button.</summary>
public partial class Button : View
{
    public Button(ulong nativeHandle, bool ownsHandle = true) : base(nativeHandle, ownsHandle) { }

    /// <summary>Creates a new Button; returns null if the native side failed.</summary>
    public static Button? Create(string text) => Interop.WrapOwned(Interop.native_button_create(text), static __h => new Button(__h));

    public void SetText(string text) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_button_set_text(__h, text));

    public string? Text => Interop.WithHandle(this, NativeHandle, __h => Interop.ConsumeString(Interop.native_button_get_text(__h)));

    public void SetFontSize(double size) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_button_set_font_size(__h, size));

    public double FontSize => Interop.WithHandle(this, NativeHandle, __h => Interop.native_button_get_font_size(__h));

    public void SetFontFamily(string? family) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_button_set_font_family(__h, family));

    public string? FontFamily => Interop.WithHandle(this, NativeHandle, __h => Interop.ConsumeString(Interop.native_button_get_font_family(__h)));

    public void SetFontWeight(int weight) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_button_set_font_weight(__h, weight));

    public int FontWeight => Interop.WithHandle(this, NativeHandle, __h => Interop.native_button_get_font_weight(__h));

}

/// <summary>Owned handle to a native TextField.</summary>
public partial class TextField : View
{
    public TextField(ulong nativeHandle, bool ownsHandle = true) : base(nativeHandle, ownsHandle) { }

    /// <summary>Creates a new TextField; returns null if the native side failed.</summary>
    public static TextField? Create(string text) => Interop.WrapOwned(Interop.native_text_field_create(text), static __h => new TextField(__h));

    public void SetText(string text) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_text_field_set_text(__h, text));

    public string? Text => Interop.WithHandle(this, NativeHandle, __h => Interop.ConsumeString(Interop.native_text_field_get_text(__h)));

    public void SetTextColor(Color color)
    {
        try
        {
            var rawColor = color.ToRaw();
            Interop.native_text_field_set_text_color(NativeHandle, rawColor);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public Color TextColor => Interop.WithHandle(this, NativeHandle, __h => Color.FromRaw(Interop.native_text_field_get_text_color(__h)));

    public void SetFontSize(double size) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_text_field_set_font_size(__h, size));

    public double FontSize => Interop.WithHandle(this, NativeHandle, __h => Interop.native_text_field_get_font_size(__h));

    public void SetFontFamily(string? family) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_text_field_set_font_family(__h, family));

    public string? FontFamily => Interop.WithHandle(this, NativeHandle, __h => Interop.ConsumeString(Interop.native_text_field_get_font_family(__h)));

    public void SetFontWeight(int weight) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_text_field_set_font_weight(__h, weight));

    public int FontWeight => Interop.WithHandle(this, NativeHandle, __h => Interop.native_text_field_get_font_weight(__h));

    public void SetTextAlignment(TextAlignment alignment) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_text_field_set_text_alignment(__h, (int)alignment));

    public TextAlignment TextAlignment => Interop.WithHandle(this, NativeHandle, __h => (TextAlignment)Interop.native_text_field_get_text_alignment(__h));

    public void SetPlaceholder(string? placeholder) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_text_field_set_placeholder(__h, placeholder));

    public string? Placeholder => Interop.WithHandle(this, NativeHandle, __h => Interop.ConsumeString(Interop.native_text_field_get_placeholder(__h)));

    public void SetEditable(bool isEditable) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_text_field_set_editable(__h, isEditable));

    public bool IsEditable => Interop.WithHandle(this, NativeHandle, __h => Interop.native_text_field_is_editable(__h));

    public void SetSecure(bool isSecure) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_text_field_set_secure(__h, isSecure));

    public bool IsSecure => Interop.WithHandle(this, NativeHandle, __h => Interop.native_text_field_is_secure(__h));

    public void SetMultiline(bool isMultiline) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_text_field_set_multiline(__h, isMultiline));

    public bool IsMultiline => Interop.WithHandle(this, NativeHandle, __h => Interop.native_text_field_is_multiline(__h));

    public void SetBordered(bool isBordered) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_text_field_set_bordered(__h, isBordered));

    public bool IsBordered => Interop.WithHandle(this, NativeHandle, __h => Interop.native_text_field_is_bordered(__h));

    public void SetSelection(TextRange range)
    {
        try
        {
            var rawRange = range.ToRaw();
            Interop.native_text_field_set_selection(NativeHandle, rawRange);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public TextRange Selection => Interop.WithHandle(this, NativeHandle, __h => TextRange.FromRaw(Interop.native_text_field_get_selection(__h)));

    public bool IsComposing => Interop.WithHandle(this, NativeHandle, __h => Interop.native_text_field_is_composing(__h));

}

/// <summary>Owned handle to a native TextView.</summary>
public partial class TextView : View
{
    public TextView(ulong nativeHandle, bool ownsHandle = true) : base(nativeHandle, ownsHandle) { }

    /// <summary>Creates a new TextView; returns null if the native side failed.</summary>
    public static TextView? Create(string text) => Interop.WrapOwned(Interop.native_text_view_create(text), static __h => new TextView(__h));

    public void SetText(string text) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_text_view_set_text(__h, text));

    public string? Text => Interop.WithHandle(this, NativeHandle, __h => Interop.ConsumeString(Interop.native_text_view_get_text(__h)));

    public void SetEditable(bool isEditable) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_text_view_set_editable(__h, isEditable));

    public bool IsEditable => Interop.WithHandle(this, NativeHandle, __h => Interop.native_text_view_is_editable(__h));

    public void SetSelectable(bool isSelectable) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_text_view_set_selectable(__h, isSelectable));

    public bool IsSelectable => Interop.WithHandle(this, NativeHandle, __h => Interop.native_text_view_is_selectable(__h));

    public void SetFontSize(double fontSize) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_text_view_set_font_size(__h, fontSize));

    public double FontSize => Interop.WithHandle(this, NativeHandle, __h => Interop.native_text_view_get_font_size(__h));

    public void SetLineHeight(double lineHeight) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_text_view_set_line_height(__h, lineHeight));

    public double LineHeight => Interop.WithHandle(this, NativeHandle, __h => Interop.native_text_view_get_line_height(__h));

    public void SetSelectionColor(Color selectionColor)
    {
        try
        {
            var rawSelectionColor = selectionColor.ToRaw();
            Interop.native_text_view_set_selection_color(NativeHandle, rawSelectionColor);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public Color SelectionColor => Interop.WithHandle(this, NativeHandle, __h => Color.FromRaw(Interop.native_text_view_get_selection_color(__h)));

    public void SetPlaceholder(string? placeholder) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_text_view_set_placeholder(__h, placeholder));

    public string? Placeholder => Interop.WithHandle(this, NativeHandle, __h => Interop.ConsumeString(Interop.native_text_view_get_placeholder(__h)));

    public void SetPlaceholderColor(Color placeholderColor)
    {
        try
        {
            var rawPlaceholderColor = placeholderColor.ToRaw();
            Interop.native_text_view_set_placeholder_color(NativeHandle, rawPlaceholderColor);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public Color PlaceholderColor => Interop.WithHandle(this, NativeHandle, __h => Color.FromRaw(Interop.native_text_view_get_placeholder_color(__h)));

    public void SetPlaceholderWrapped(bool isPlaceholderWrapped) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_text_view_set_placeholder_wrapped(__h, isPlaceholderWrapped));

    public bool IsPlaceholderWrapped => Interop.WithHandle(this, NativeHandle, __h => Interop.native_text_view_is_placeholder_wrapped(__h));

    public void SetSubmitMode(TextViewSubmitMode submitMode) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_text_view_set_submit_mode(__h, (int)submitMode));

    public TextViewSubmitMode SubmitMode => Interop.WithHandle(this, NativeHandle, __h => (TextViewSubmitMode)Interop.native_text_view_get_submit_mode(__h));

    public void SetAccessibilityIdentifier(string? accessibilityIdentifier) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_text_view_set_accessibility_identifier(__h, accessibilityIdentifier));

    public string? AccessibilityIdentifier => Interop.WithHandle(this, NativeHandle, __h => Interop.ConsumeString(Interop.native_text_view_get_accessibility_identifier(__h)));

    public bool IsComposing => Interop.WithHandle(this, NativeHandle, __h => Interop.native_text_view_is_composing(__h));

    public void SelectAll() => Interop.WithHandle(this, NativeHandle, __h => Interop.native_text_view_select_all(__h));

    public double ContentHeight => Interop.WithHandle(this, NativeHandle, __h => Interop.native_text_view_get_content_height(__h));

}

/// <summary>Owned handle to a native ImageView.</summary>
public partial class ImageView : View
{
    public ImageView(ulong nativeHandle, bool ownsHandle = true) : base(nativeHandle, ownsHandle) { }

    /// <summary>Creates a new ImageView; returns null if the native side failed.</summary>
    public new static ImageView? Create() => Interop.WrapOwned(Interop.native_image_view_create(), static __h => new ImageView(__h));

    public void SetImage(Image? image) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_image_view_set_image(__h, image?.NativeHandle ?? 0));

    public Image? Image => Interop.WithHandle(this, NativeHandle, __h => Interop.WrapOwned(Interop.native_image_view_get_image(__h), static __h => new Image(__h)));

}

