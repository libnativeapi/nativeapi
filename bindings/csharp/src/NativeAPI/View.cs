// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#nullable enable

using System;
using System.Collections.Generic;
using System.Runtime.InteropServices;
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
    public ulong NativeHandle { get; private set; }
    private readonly bool _ownsHandle;

    public View(ulong nativeHandle, bool ownsHandle = true)
    {
        NativeHandle = nativeHandle;
        _ownsHandle = ownsHandle;
    }

    ~View() => ReleaseHandle();

    public void Dispose()
    {
        ReleaseHandle();
        GC.SuppressFinalize(this);
    }

    private void ReleaseHandle()
    {
        if (_ownsHandle && NativeHandle != 0)
        {
            Interop.native_view_free(NativeHandle);
            NativeHandle = 0;
        }
    }

    /// <summary>Creates a new View; returns null if the native side failed.</summary>
    public static View? Create()
    {
        var handle = Interop.native_view_create();
        return handle == 0 ? null : new View(handle);
    }

    /// <summary>Creates a new View; returns null if the native side failed.</summary>
    public static View? CreateWithNativeView(IntPtr nativeView)
    {
        var handle = Interop.native_view_create_with_native_view(nativeView);
        return handle == 0 ? null : new View(handle);
    }

    public static bool IsSupported()
    {
        var rawResult = Interop.native_view_is_supported();
        return rawResult;
    }

    public static bool IsBackendSupported(ViewBackend backend)
    {
        var rawResult = Interop.native_view_is_backend_supported((int)backend);
        return rawResult;
    }

    public static bool SetDefaultBackend(ViewBackend backend)
    {
        var rawResult = Interop.native_view_set_default_backend((int)backend);
        return rawResult;
    }

    public static ViewBackend GetDefaultBackend()
    {
        var rawResult = Interop.native_view_get_default_backend();
        return (ViewBackend)rawResult;
    }

    public static void BeginUpdates()
    {
        Interop.native_view_begin_updates();
    }

    public static void EndUpdates(bool redraw)
    {
        Interop.native_view_end_updates(redraw);
    }

    public static bool IsUpdating()
    {
        var rawResult = Interop.native_view_is_updating();
        return rawResult;
    }

    public static void SetFrames(IReadOnlyList<ViewFrameUpdate> updates)
    {
        var rawUpdatesItems = new native_view_frame_update_t[updates.Count];
        var ptrUpdates = IntPtr.Zero;
        if (updates.Count > 0)
        {
            var itemSizeUpdates = Marshal.SizeOf<native_view_frame_update_t>();
            ptrUpdates = Marshal.AllocHGlobal(itemSizeUpdates * updates.Count);
            for (var i = 0; i < updates.Count; ++i)
            {
                rawUpdatesItems[i] = updates[i].ToRaw();
                Marshal.StructureToPtr(rawUpdatesItems[i], IntPtr.Add(ptrUpdates, i * itemSizeUpdates), false);
            }
        }
        Interop.native_view_set_frames(ptrUpdates, (nuint)rawUpdatesItems.Length);
        if (ptrUpdates != IntPtr.Zero)
        {
            for (var i = 0; i < rawUpdatesItems.Length; ++i)
                ViewFrameUpdate.ReleaseRaw(ref rawUpdatesItems[i]);
            Marshal.FreeHGlobal(ptrUpdates);
        }
    }

    public static Size MeasureText(string text, TextMeasureOptions options)
    {
        var rawOptions = options.ToRaw();
        var rawResult = Interop.native_view_measure_text(text, rawOptions);
        TextMeasureOptions.ReleaseRaw(ref rawOptions);
        return Size.FromRaw(in rawResult);
    }

    public static FontMetrics MeasureFontMetrics(FontMetricsOptions options)
    {
        var rawOptions = options.ToRaw();
        var rawResult = Interop.native_view_measure_font_metrics(rawOptions);
        FontMetricsOptions.ReleaseRaw(ref rawOptions);
        var result = FontMetrics.FromRaw(in rawResult);
        Interop.native_font_metrics_free(ref rawResult);
        return result;
    }

    public bool RequestUpdate()
    {
        var rawResult = Interop.native_view_request_update(NativeHandle);
        return rawResult;
    }

    public void CancelUpdate()
    {
        Interop.native_view_cancel_update(NativeHandle);
    }

    public bool IsUpdatePending
    {
        get
        {
            var rawResult = Interop.native_view_is_update_pending(NativeHandle);
            return rawResult;
        }
    }

    public uint Id
    {
        get
        {
            var rawResult = Interop.native_view_get_id(NativeHandle);
            return rawResult;
        }
    }

    public ViewBackend Backend
    {
        get
        {
            var rawResult = Interop.native_view_get_backend(NativeHandle);
            return (ViewBackend)rawResult;
        }
    }

    public void AddSubview(View? subview)
    {
        Interop.native_view_add_subview(NativeHandle, subview?.NativeHandle ?? 0);
    }

    public void InsertSubview(ulong index, View? subview)
    {
        Interop.native_view_insert_subview(NativeHandle, new CULong(checked((nuint)index)), subview?.NativeHandle ?? 0);
    }

    public bool RemoveSubview(View? subview)
    {
        var rawResult = Interop.native_view_remove_subview(NativeHandle, subview?.NativeHandle ?? 0);
        return rawResult;
    }

    public bool RemoveSubviewAt(ulong index)
    {
        var rawResult = Interop.native_view_remove_subview_at(NativeHandle, new CULong(checked((nuint)index)));
        return rawResult;
    }

    public void ClearSubviews()
    {
        Interop.native_view_clear_subviews(NativeHandle);
    }

    public ulong SubviewCount
    {
        get
        {
            var rawResult = Interop.native_view_get_subview_count(NativeHandle);
            return (ulong)rawResult.Value;
        }
    }

    public View? GetSubviewAt(ulong index)
    {
        var rawResult = Interop.native_view_get_subview_at(NativeHandle, new CULong(checked((nuint)index)));
        return rawResult == 0 ? null : new View(rawResult);
    }

    public View[] Subviews
    {
        get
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
    }

    public View? Parent
    {
        get
        {
            var rawResult = Interop.native_view_get_parent(NativeHandle);
            return rawResult == 0 ? null : new View(rawResult);
        }
    }

    public Window? Window
    {
        get
        {
            var rawResult = Interop.native_view_get_window(NativeHandle);
            return rawResult == 0 ? null : new Window(rawResult);
        }
    }

    public void SetFrame(Rectangle frame)
    {
        var rawFrame = frame.ToRaw();
        Interop.native_view_set_frame(NativeHandle, rawFrame);
    }

    public Rectangle Frame
    {
        get
        {
            var rawResult = Interop.native_view_get_frame(NativeHandle);
            return Rectangle.FromRaw(in rawResult);
        }
    }

    public Rectangle BoundsInRoot
    {
        get
        {
            var rawResult = Interop.native_view_get_bounds_in_root(NativeHandle);
            return Rectangle.FromRaw(in rawResult);
        }
    }

    public void SetPreferredSize(Size size)
    {
        var rawSize = size.ToRaw();
        Interop.native_view_set_preferred_size(NativeHandle, rawSize);
    }

    public Size PreferredSize
    {
        get
        {
            var rawResult = Interop.native_view_get_preferred_size(NativeHandle);
            return Size.FromRaw(in rawResult);
        }
    }

    public Size IntrinsicSize
    {
        get
        {
            var rawResult = Interop.native_view_get_intrinsic_size(NativeHandle);
            return Size.FromRaw(in rawResult);
        }
    }

    public void SetFlex(double flex)
    {
        Interop.native_view_set_flex(NativeHandle, flex);
    }

    public double Flex
    {
        get
        {
            var rawResult = Interop.native_view_get_flex(NativeHandle);
            return rawResult;
        }
    }

    public void SetAlignment(ViewAlignment alignment)
    {
        Interop.native_view_set_alignment(NativeHandle, (int)alignment);
    }

    public ViewAlignment Alignment
    {
        get
        {
            var rawResult = Interop.native_view_get_alignment(NativeHandle);
            return (ViewAlignment)rawResult;
        }
    }

    public void SetLayout(ViewLayout layout)
    {
        Interop.native_view_set_layout(NativeHandle, (int)layout);
    }

    public ViewLayout Layout
    {
        get
        {
            var rawResult = Interop.native_view_get_layout(NativeHandle);
            return (ViewLayout)rawResult;
        }
    }

    public void SetSpacing(double spacing)
    {
        Interop.native_view_set_spacing(NativeHandle, spacing);
    }

    public double Spacing
    {
        get
        {
            var rawResult = Interop.native_view_get_spacing(NativeHandle);
            return rawResult;
        }
    }

    public void SetPadding(EdgeInsets padding)
    {
        var rawPadding = padding.ToRaw();
        Interop.native_view_set_padding(NativeHandle, rawPadding);
    }

    public EdgeInsets Padding
    {
        get
        {
            var rawResult = Interop.native_view_get_padding(NativeHandle);
            return EdgeInsets.FromRaw(in rawResult);
        }
    }

    public void SetVisible(bool isVisible)
    {
        Interop.native_view_set_visible(NativeHandle, isVisible);
    }

    public bool IsVisible
    {
        get
        {
            var rawResult = Interop.native_view_is_visible(NativeHandle);
            return rawResult;
        }
    }

    public void SetEnabled(bool isEnabled)
    {
        Interop.native_view_set_enabled(NativeHandle, isEnabled);
    }

    public bool IsEnabled
    {
        get
        {
            var rawResult = Interop.native_view_is_enabled(NativeHandle);
            return rawResult;
        }
    }

    public void SetBackgroundColor(Color color)
    {
        var rawColor = color.ToRaw();
        Interop.native_view_set_background_color(NativeHandle, rawColor);
    }

    public Color BackgroundColor
    {
        get
        {
            var rawResult = Interop.native_view_get_background_color(NativeHandle);
            return Color.FromRaw(in rawResult);
        }
    }

    public void SetBorder(Color color, double width)
    {
        var rawColor = color.ToRaw();
        Interop.native_view_set_border(NativeHandle, rawColor, width);
    }

    public Color BorderColor
    {
        get
        {
            var rawResult = Interop.native_view_get_border_color(NativeHandle);
            return Color.FromRaw(in rawResult);
        }
    }

    public double BorderWidth
    {
        get
        {
            var rawResult = Interop.native_view_get_border_width(NativeHandle);
            return rawResult;
        }
    }

    public void SetCornerRadius(double radius)
    {
        Interop.native_view_set_corner_radius(NativeHandle, radius);
    }

    public double CornerRadius
    {
        get
        {
            var rawResult = Interop.native_view_get_corner_radius(NativeHandle);
            return rawResult;
        }
    }

    public void SetOpacity(double opacity)
    {
        Interop.native_view_set_opacity(NativeHandle, opacity);
    }

    public double Opacity
    {
        get
        {
            var rawResult = Interop.native_view_get_opacity(NativeHandle);
            return rawResult;
        }
    }

    public void SetClipToBounds(bool isClipToBounds)
    {
        Interop.native_view_set_clip_to_bounds(NativeHandle, isClipToBounds);
    }

    public bool IsClipToBounds
    {
        get
        {
            var rawResult = Interop.native_view_is_clip_to_bounds(NativeHandle);
            return rawResult;
        }
    }

    public void SetHitTestVisible(bool isHitTestVisible)
    {
        Interop.native_view_set_hit_test_visible(NativeHandle, isHitTestVisible);
    }

    public bool IsHitTestVisible
    {
        get
        {
            var rawResult = Interop.native_view_is_hit_test_visible(NativeHandle);
            return rawResult;
        }
    }

    public void SetInactiveHoverEnabled(bool isInactiveHoverEnabled)
    {
        Interop.native_view_set_inactive_hover_enabled(NativeHandle, isInactiveHoverEnabled);
    }

    public bool IsInactiveHoverEnabled
    {
        get
        {
            var rawResult = Interop.native_view_is_inactive_hover_enabled(NativeHandle);
            return rawResult;
        }
    }

    public void SetShadow(Color color, double radius, double offsetX, double offsetY)
    {
        var rawColor = color.ToRaw();
        Interop.native_view_set_shadow(NativeHandle, rawColor, radius, offsetX, offsetY);
    }

    public void ClearShadow()
    {
        Interop.native_view_clear_shadow(NativeHandle);
    }

    public bool HasShadow
    {
        get
        {
            var rawResult = Interop.native_view_has_shadow(NativeHandle);
            return rawResult;
        }
    }

    public void SetTransform(double scaleX, double scaleY, double rotationDegrees)
    {
        Interop.native_view_set_transform(NativeHandle, scaleX, scaleY, rotationDegrees);
    }

    public void ResetTransform()
    {
        Interop.native_view_reset_transform(NativeHandle);
    }

    public void SetTooltip(string? tooltip)
    {
        Interop.native_view_set_tooltip(NativeHandle, tooltip);
    }

    public string? Tooltip
    {
        get
        {
            var rawResult = Interop.native_view_get_tooltip(NativeHandle);
            return Interop.ConsumeString(rawResult);
        }
    }

    public void SetCursor(ViewCursor cursor)
    {
        Interop.native_view_set_cursor(NativeHandle, (int)cursor);
    }

    public ViewCursor Cursor
    {
        get
        {
            var rawResult = Interop.native_view_get_cursor(NativeHandle);
            return (ViewCursor)rawResult;
        }
    }

    public void SetAccessibilityLabel(string? label)
    {
        Interop.native_view_set_accessibility_label(NativeHandle, label);
    }

    public string? AccessibilityLabel
    {
        get
        {
            var rawResult = Interop.native_view_get_accessibility_label(NativeHandle);
            return Interop.ConsumeString(rawResult);
        }
    }

    public void Focus()
    {
        Interop.native_view_focus(NativeHandle);
    }

    public void Blur()
    {
        Interop.native_view_blur(NativeHandle);
    }

    public bool IsFocused
    {
        get
        {
            var rawResult = Interop.native_view_is_focused(NativeHandle);
            return rawResult;
        }
    }

    /// <summary>Platform-specific native object behind this handle.</summary>
    public IntPtr NativeObject => Interop.native_view_get_native_object(NativeHandle);

    /// <summary>Registers <paramref name="callback"/> for every ViewEvent this View emits.</summary>
    /// <remarks>
    /// The delegate is kept alive until the listener is removed or its emitter
    /// destroyed; the core releases it then.
    /// </remarks>
    public ulong AddListener(Action<ViewEvent> callback)
    {
        ViewEventNativeCallback native = (evt, userData) =>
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
        };
        return Interop.native_view_add_listener(NativeHandle, native, CallbackKeeper.Hold(native), CallbackKeeper.Release);
    }

    /// <summary>Unregisters a listener. Returns false if unknown.</summary>
    public bool RemoveListener(ulong listenerId)
    {
        return Interop.native_view_remove_listener(NativeHandle, listenerId);
    }

}

/// <summary>Owned handle to a native Label.</summary>
public partial class Label : View
{
    public Label(ulong nativeHandle, bool ownsHandle = true) : base(nativeHandle, ownsHandle) { }

    /// <summary>Creates a new Label; returns null if the native side failed.</summary>
    public static Label? Create(string text)
    {
        var handle = Interop.native_label_create(text);
        return handle == 0 ? null : new Label(handle);
    }

    public void SetText(string text)
    {
        Interop.native_label_set_text(NativeHandle, text);
    }

    public string? Text
    {
        get
        {
            var rawResult = Interop.native_label_get_text(NativeHandle);
            return Interop.ConsumeString(rawResult);
        }
    }

    public void SetTextColor(Color color)
    {
        var rawColor = color.ToRaw();
        Interop.native_label_set_text_color(NativeHandle, rawColor);
    }

    public Color TextColor
    {
        get
        {
            var rawResult = Interop.native_label_get_text_color(NativeHandle);
            return Color.FromRaw(in rawResult);
        }
    }

    public void SetFontSize(double size)
    {
        Interop.native_label_set_font_size(NativeHandle, size);
    }

    public double FontSize
    {
        get
        {
            var rawResult = Interop.native_label_get_font_size(NativeHandle);
            return rawResult;
        }
    }

    public void SetFontFamily(string? family)
    {
        Interop.native_label_set_font_family(NativeHandle, family);
    }

    public string? FontFamily
    {
        get
        {
            var rawResult = Interop.native_label_get_font_family(NativeHandle);
            return Interop.ConsumeString(rawResult);
        }
    }

    public void SetFontWeight(int weight)
    {
        Interop.native_label_set_font_weight(NativeHandle, weight);
    }

    public int FontWeight
    {
        get
        {
            var rawResult = Interop.native_label_get_font_weight(NativeHandle);
            return rawResult;
        }
    }

    public void SetTextAlignment(TextAlignment alignment)
    {
        Interop.native_label_set_text_alignment(NativeHandle, (int)alignment);
    }

    public TextAlignment TextAlignment
    {
        get
        {
            var rawResult = Interop.native_label_get_text_alignment(NativeHandle);
            return (TextAlignment)rawResult;
        }
    }

    public void SetLineLimit(int limit)
    {
        Interop.native_label_set_line_limit(NativeHandle, limit);
    }

    public int LineLimit
    {
        get
        {
            var rawResult = Interop.native_label_get_line_limit(NativeHandle);
            return rawResult;
        }
    }

    public void SetLineHeight(double height)
    {
        Interop.native_label_set_line_height(NativeHandle, height);
    }

    public double LineHeight
    {
        get
        {
            var rawResult = Interop.native_label_get_line_height(NativeHandle);
            return rawResult;
        }
    }

    public void SetLineSpacing(double spacing)
    {
        Interop.native_label_set_line_spacing(NativeHandle, spacing);
    }

    public double LineSpacing
    {
        get
        {
            var rawResult = Interop.native_label_get_line_spacing(NativeHandle);
            return rawResult;
        }
    }

    public void SetTracking(double tracking)
    {
        Interop.native_label_set_tracking(NativeHandle, tracking);
    }

    public double Tracking
    {
        get
        {
            var rawResult = Interop.native_label_get_tracking(NativeHandle);
            return rawResult;
        }
    }

    public void SetTextRuns(IReadOnlyList<TextRun> runs)
    {
        var rawRunsItems = new native_text_run_t[runs.Count];
        var ptrRuns = IntPtr.Zero;
        if (runs.Count > 0)
        {
            var itemSizeRuns = Marshal.SizeOf<native_text_run_t>();
            ptrRuns = Marshal.AllocHGlobal(itemSizeRuns * runs.Count);
            for (var i = 0; i < runs.Count; ++i)
            {
                rawRunsItems[i] = runs[i].ToRaw();
                Marshal.StructureToPtr(rawRunsItems[i], IntPtr.Add(ptrRuns, i * itemSizeRuns), false);
            }
        }
        Interop.native_label_set_text_runs(NativeHandle, ptrRuns, (nuint)rawRunsItems.Length);
        if (ptrRuns != IntPtr.Zero)
        {
            for (var i = 0; i < rawRunsItems.Length; ++i)
                TextRun.ReleaseRaw(ref rawRunsItems[i]);
            Marshal.FreeHGlobal(ptrRuns);
        }
    }

    public void ClearTextRuns()
    {
        Interop.native_label_clear_text_runs(NativeHandle);
    }

}

/// <summary>Owned handle to a native Button.</summary>
public partial class Button : View
{
    public Button(ulong nativeHandle, bool ownsHandle = true) : base(nativeHandle, ownsHandle) { }

    /// <summary>Creates a new Button; returns null if the native side failed.</summary>
    public static Button? Create(string text)
    {
        var handle = Interop.native_button_create(text);
        return handle == 0 ? null : new Button(handle);
    }

    public void SetText(string text)
    {
        Interop.native_button_set_text(NativeHandle, text);
    }

    public string? Text
    {
        get
        {
            var rawResult = Interop.native_button_get_text(NativeHandle);
            return Interop.ConsumeString(rawResult);
        }
    }

    public void SetFontSize(double size)
    {
        Interop.native_button_set_font_size(NativeHandle, size);
    }

    public double FontSize
    {
        get
        {
            var rawResult = Interop.native_button_get_font_size(NativeHandle);
            return rawResult;
        }
    }

    public void SetFontFamily(string? family)
    {
        Interop.native_button_set_font_family(NativeHandle, family);
    }

    public string? FontFamily
    {
        get
        {
            var rawResult = Interop.native_button_get_font_family(NativeHandle);
            return Interop.ConsumeString(rawResult);
        }
    }

    public void SetFontWeight(int weight)
    {
        Interop.native_button_set_font_weight(NativeHandle, weight);
    }

    public int FontWeight
    {
        get
        {
            var rawResult = Interop.native_button_get_font_weight(NativeHandle);
            return rawResult;
        }
    }

}

/// <summary>Owned handle to a native TextField.</summary>
public partial class TextField : View
{
    public TextField(ulong nativeHandle, bool ownsHandle = true) : base(nativeHandle, ownsHandle) { }

    /// <summary>Creates a new TextField; returns null if the native side failed.</summary>
    public static TextField? Create(string text)
    {
        var handle = Interop.native_text_field_create(text);
        return handle == 0 ? null : new TextField(handle);
    }

    public void SetText(string text)
    {
        Interop.native_text_field_set_text(NativeHandle, text);
    }

    public string? Text
    {
        get
        {
            var rawResult = Interop.native_text_field_get_text(NativeHandle);
            return Interop.ConsumeString(rawResult);
        }
    }

    public void SetTextColor(Color color)
    {
        var rawColor = color.ToRaw();
        Interop.native_text_field_set_text_color(NativeHandle, rawColor);
    }

    public Color TextColor
    {
        get
        {
            var rawResult = Interop.native_text_field_get_text_color(NativeHandle);
            return Color.FromRaw(in rawResult);
        }
    }

    public void SetFontSize(double size)
    {
        Interop.native_text_field_set_font_size(NativeHandle, size);
    }

    public double FontSize
    {
        get
        {
            var rawResult = Interop.native_text_field_get_font_size(NativeHandle);
            return rawResult;
        }
    }

    public void SetFontFamily(string? family)
    {
        Interop.native_text_field_set_font_family(NativeHandle, family);
    }

    public string? FontFamily
    {
        get
        {
            var rawResult = Interop.native_text_field_get_font_family(NativeHandle);
            return Interop.ConsumeString(rawResult);
        }
    }

    public void SetFontWeight(int weight)
    {
        Interop.native_text_field_set_font_weight(NativeHandle, weight);
    }

    public int FontWeight
    {
        get
        {
            var rawResult = Interop.native_text_field_get_font_weight(NativeHandle);
            return rawResult;
        }
    }

    public void SetTextAlignment(TextAlignment alignment)
    {
        Interop.native_text_field_set_text_alignment(NativeHandle, (int)alignment);
    }

    public TextAlignment TextAlignment
    {
        get
        {
            var rawResult = Interop.native_text_field_get_text_alignment(NativeHandle);
            return (TextAlignment)rawResult;
        }
    }

    public void SetPlaceholder(string? placeholder)
    {
        Interop.native_text_field_set_placeholder(NativeHandle, placeholder);
    }

    public string? Placeholder
    {
        get
        {
            var rawResult = Interop.native_text_field_get_placeholder(NativeHandle);
            return Interop.ConsumeString(rawResult);
        }
    }

    public void SetEditable(bool isEditable)
    {
        Interop.native_text_field_set_editable(NativeHandle, isEditable);
    }

    public bool IsEditable
    {
        get
        {
            var rawResult = Interop.native_text_field_is_editable(NativeHandle);
            return rawResult;
        }
    }

    public void SetSecure(bool isSecure)
    {
        Interop.native_text_field_set_secure(NativeHandle, isSecure);
    }

    public bool IsSecure
    {
        get
        {
            var rawResult = Interop.native_text_field_is_secure(NativeHandle);
            return rawResult;
        }
    }

    public void SetMultiline(bool isMultiline)
    {
        Interop.native_text_field_set_multiline(NativeHandle, isMultiline);
    }

    public bool IsMultiline
    {
        get
        {
            var rawResult = Interop.native_text_field_is_multiline(NativeHandle);
            return rawResult;
        }
    }

    public void SetBordered(bool isBordered)
    {
        Interop.native_text_field_set_bordered(NativeHandle, isBordered);
    }

    public bool IsBordered
    {
        get
        {
            var rawResult = Interop.native_text_field_is_bordered(NativeHandle);
            return rawResult;
        }
    }

    public void SetSelection(TextRange range)
    {
        var rawRange = range.ToRaw();
        Interop.native_text_field_set_selection(NativeHandle, rawRange);
    }

    public TextRange Selection
    {
        get
        {
            var rawResult = Interop.native_text_field_get_selection(NativeHandle);
            return TextRange.FromRaw(in rawResult);
        }
    }

    public bool IsComposing
    {
        get
        {
            var rawResult = Interop.native_text_field_is_composing(NativeHandle);
            return rawResult;
        }
    }

}

/// <summary>Owned handle to a native TextView.</summary>
public partial class TextView : View
{
    public TextView(ulong nativeHandle, bool ownsHandle = true) : base(nativeHandle, ownsHandle) { }

    /// <summary>Creates a new TextView; returns null if the native side failed.</summary>
    public static TextView? Create(string text)
    {
        var handle = Interop.native_text_view_create(text);
        return handle == 0 ? null : new TextView(handle);
    }

    public void SetText(string text)
    {
        Interop.native_text_view_set_text(NativeHandle, text);
    }

    public string? Text
    {
        get
        {
            var rawResult = Interop.native_text_view_get_text(NativeHandle);
            return Interop.ConsumeString(rawResult);
        }
    }

    public void SetEditable(bool isEditable)
    {
        Interop.native_text_view_set_editable(NativeHandle, isEditable);
    }

    public bool IsEditable
    {
        get
        {
            var rawResult = Interop.native_text_view_is_editable(NativeHandle);
            return rawResult;
        }
    }

    public void SetSelectable(bool isSelectable)
    {
        Interop.native_text_view_set_selectable(NativeHandle, isSelectable);
    }

    public bool IsSelectable
    {
        get
        {
            var rawResult = Interop.native_text_view_is_selectable(NativeHandle);
            return rawResult;
        }
    }

    public void SetFontSize(double fontSize)
    {
        Interop.native_text_view_set_font_size(NativeHandle, fontSize);
    }

    public double FontSize
    {
        get
        {
            var rawResult = Interop.native_text_view_get_font_size(NativeHandle);
            return rawResult;
        }
    }

    public void SetLineHeight(double lineHeight)
    {
        Interop.native_text_view_set_line_height(NativeHandle, lineHeight);
    }

    public double LineHeight
    {
        get
        {
            var rawResult = Interop.native_text_view_get_line_height(NativeHandle);
            return rawResult;
        }
    }

    public void SetSelectionColor(Color selectionColor)
    {
        var rawSelectionColor = selectionColor.ToRaw();
        Interop.native_text_view_set_selection_color(NativeHandle, rawSelectionColor);
    }

    public Color SelectionColor
    {
        get
        {
            var rawResult = Interop.native_text_view_get_selection_color(NativeHandle);
            return Color.FromRaw(in rawResult);
        }
    }

    public void SetPlaceholder(string? placeholder)
    {
        Interop.native_text_view_set_placeholder(NativeHandle, placeholder);
    }

    public string? Placeholder
    {
        get
        {
            var rawResult = Interop.native_text_view_get_placeholder(NativeHandle);
            return Interop.ConsumeString(rawResult);
        }
    }

    public void SetPlaceholderColor(Color placeholderColor)
    {
        var rawPlaceholderColor = placeholderColor.ToRaw();
        Interop.native_text_view_set_placeholder_color(NativeHandle, rawPlaceholderColor);
    }

    public Color PlaceholderColor
    {
        get
        {
            var rawResult = Interop.native_text_view_get_placeholder_color(NativeHandle);
            return Color.FromRaw(in rawResult);
        }
    }

    public void SetPlaceholderWrapped(bool isPlaceholderWrapped)
    {
        Interop.native_text_view_set_placeholder_wrapped(NativeHandle, isPlaceholderWrapped);
    }

    public bool IsPlaceholderWrapped
    {
        get
        {
            var rawResult = Interop.native_text_view_is_placeholder_wrapped(NativeHandle);
            return rawResult;
        }
    }

    public void SetSubmitMode(TextViewSubmitMode submitMode)
    {
        Interop.native_text_view_set_submit_mode(NativeHandle, (int)submitMode);
    }

    public TextViewSubmitMode SubmitMode
    {
        get
        {
            var rawResult = Interop.native_text_view_get_submit_mode(NativeHandle);
            return (TextViewSubmitMode)rawResult;
        }
    }

    public void SetAccessibilityIdentifier(string? accessibilityIdentifier)
    {
        Interop.native_text_view_set_accessibility_identifier(NativeHandle, accessibilityIdentifier);
    }

    public string? AccessibilityIdentifier
    {
        get
        {
            var rawResult = Interop.native_text_view_get_accessibility_identifier(NativeHandle);
            return Interop.ConsumeString(rawResult);
        }
    }

    public bool IsComposing
    {
        get
        {
            var rawResult = Interop.native_text_view_is_composing(NativeHandle);
            return rawResult;
        }
    }

    public void SelectAll()
    {
        Interop.native_text_view_select_all(NativeHandle);
    }

    public double ContentHeight
    {
        get
        {
            var rawResult = Interop.native_text_view_get_content_height(NativeHandle);
            return rawResult;
        }
    }

}

/// <summary>Owned handle to a native ImageView.</summary>
public partial class ImageView : View
{
    public ImageView(ulong nativeHandle, bool ownsHandle = true) : base(nativeHandle, ownsHandle) { }

    /// <summary>Creates a new ImageView; returns null if the native side failed.</summary>
    public new static ImageView? Create()
    {
        var handle = Interop.native_image_view_create();
        return handle == 0 ? null : new ImageView(handle);
    }

    public void SetImage(Image? image)
    {
        Interop.native_image_view_set_image(NativeHandle, image?.NativeHandle ?? 0);
    }

    public Image? Image
    {
        get
        {
            var rawResult = Interop.native_image_view_get_image(NativeHandle);
            return rawResult == 0 ? null : new Image(rawResult);
        }
    }

}

