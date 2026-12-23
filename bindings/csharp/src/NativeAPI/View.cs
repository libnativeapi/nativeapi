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

    public View(ulong nativeHandle, bool ownsHandle = true)
    {
        _nativeHandle = nativeHandle;
        _ownsHandle = ownsHandle;
        if (!ownsHandle)
        {
            GC.SuppressFinalize(this);
        }
    }

    ~View() => ReleaseHandle(finalizing: true);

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
                Interop.native_view_free(handle);
            }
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

    public bool RequestUpdate()
    {
        try
        {
            var rawResult = Interop.native_view_request_update(NativeHandle);
            return rawResult;
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public void CancelUpdate()
    {
        try
        {
            Interop.native_view_cancel_update(NativeHandle);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public bool IsUpdatePending
    {
        get
        {
            try
            {
                var rawResult = Interop.native_view_is_update_pending(NativeHandle);
                return rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public uint Id
    {
        get
        {
            try
            {
                var rawResult = Interop.native_view_get_id(NativeHandle);
                return rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public ViewBackend Backend
    {
        get
        {
            try
            {
                var rawResult = Interop.native_view_get_backend(NativeHandle);
                return (ViewBackend)rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public void AddSubview(View? subview)
    {
        try
        {
            Interop.native_view_add_subview(NativeHandle, subview?.NativeHandle ?? 0);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public void InsertSubview(ulong index, View? subview)
    {
        try
        {
            Interop.native_view_insert_subview(NativeHandle, new CULong(checked((nuint)index)), subview?.NativeHandle ?? 0);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public bool RemoveSubview(View? subview)
    {
        try
        {
            var rawResult = Interop.native_view_remove_subview(NativeHandle, subview?.NativeHandle ?? 0);
            return rawResult;
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public bool RemoveSubviewAt(ulong index)
    {
        try
        {
            var rawResult = Interop.native_view_remove_subview_at(NativeHandle, new CULong(checked((nuint)index)));
            return rawResult;
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public void ClearSubviews()
    {
        try
        {
            Interop.native_view_clear_subviews(NativeHandle);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public ulong SubviewCount
    {
        get
        {
            try
            {
                var rawResult = Interop.native_view_get_subview_count(NativeHandle);
                return (ulong)rawResult.Value;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public View? GetSubviewAt(ulong index)
    {
        try
        {
            var rawResult = Interop.native_view_get_subview_at(NativeHandle, new CULong(checked((nuint)index)));
            return rawResult == 0 ? null : new View(rawResult);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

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

    public View? Parent
    {
        get
        {
            try
            {
                var rawResult = Interop.native_view_get_parent(NativeHandle);
                return rawResult == 0 ? null : new View(rawResult);
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public Window? Window
    {
        get
        {
            try
            {
                var rawResult = Interop.native_view_get_window(NativeHandle);
                return rawResult == 0 ? null : new Window(rawResult);
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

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

    public Rectangle Frame
    {
        get
        {
            try
            {
                var rawResult = Interop.native_view_get_frame(NativeHandle);
                return Rectangle.FromRaw(in rawResult);
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public Rectangle BoundsInRoot
    {
        get
        {
            try
            {
                var rawResult = Interop.native_view_get_bounds_in_root(NativeHandle);
                return Rectangle.FromRaw(in rawResult);
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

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

    public Size PreferredSize
    {
        get
        {
            try
            {
                var rawResult = Interop.native_view_get_preferred_size(NativeHandle);
                return Size.FromRaw(in rawResult);
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public Size IntrinsicSize
    {
        get
        {
            try
            {
                var rawResult = Interop.native_view_get_intrinsic_size(NativeHandle);
                return Size.FromRaw(in rawResult);
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public void SetFlex(double flex)
    {
        try
        {
            Interop.native_view_set_flex(NativeHandle, flex);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public double Flex
    {
        get
        {
            try
            {
                var rawResult = Interop.native_view_get_flex(NativeHandle);
                return rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public void SetAlignment(ViewAlignment alignment)
    {
        try
        {
            Interop.native_view_set_alignment(NativeHandle, (int)alignment);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public ViewAlignment Alignment
    {
        get
        {
            try
            {
                var rawResult = Interop.native_view_get_alignment(NativeHandle);
                return (ViewAlignment)rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public void SetLayout(ViewLayout layout)
    {
        try
        {
            Interop.native_view_set_layout(NativeHandle, (int)layout);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public ViewLayout Layout
    {
        get
        {
            try
            {
                var rawResult = Interop.native_view_get_layout(NativeHandle);
                return (ViewLayout)rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public void SetSpacing(double spacing)
    {
        try
        {
            Interop.native_view_set_spacing(NativeHandle, spacing);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public double Spacing
    {
        get
        {
            try
            {
                var rawResult = Interop.native_view_get_spacing(NativeHandle);
                return rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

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

    public EdgeInsets Padding
    {
        get
        {
            try
            {
                var rawResult = Interop.native_view_get_padding(NativeHandle);
                return EdgeInsets.FromRaw(in rawResult);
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
            Interop.native_view_set_visible(NativeHandle, isVisible);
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
                var rawResult = Interop.native_view_is_visible(NativeHandle);
                return rawResult;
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
            Interop.native_view_set_enabled(NativeHandle, isEnabled);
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
                var rawResult = Interop.native_view_is_enabled(NativeHandle);
                return rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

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

    public Color BackgroundColor
    {
        get
        {
            try
            {
                var rawResult = Interop.native_view_get_background_color(NativeHandle);
                return Color.FromRaw(in rawResult);
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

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

    public Color BorderColor
    {
        get
        {
            try
            {
                var rawResult = Interop.native_view_get_border_color(NativeHandle);
                return Color.FromRaw(in rawResult);
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public double BorderWidth
    {
        get
        {
            try
            {
                var rawResult = Interop.native_view_get_border_width(NativeHandle);
                return rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public void SetCornerRadius(double radius)
    {
        try
        {
            Interop.native_view_set_corner_radius(NativeHandle, radius);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public double CornerRadius
    {
        get
        {
            try
            {
                var rawResult = Interop.native_view_get_corner_radius(NativeHandle);
                return rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public void SetOpacity(double opacity)
    {
        try
        {
            Interop.native_view_set_opacity(NativeHandle, opacity);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public double Opacity
    {
        get
        {
            try
            {
                var rawResult = Interop.native_view_get_opacity(NativeHandle);
                return rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public void SetClipToBounds(bool isClipToBounds)
    {
        try
        {
            Interop.native_view_set_clip_to_bounds(NativeHandle, isClipToBounds);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public bool IsClipToBounds
    {
        get
        {
            try
            {
                var rawResult = Interop.native_view_is_clip_to_bounds(NativeHandle);
                return rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public void SetHitTestVisible(bool isHitTestVisible)
    {
        try
        {
            Interop.native_view_set_hit_test_visible(NativeHandle, isHitTestVisible);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public bool IsHitTestVisible
    {
        get
        {
            try
            {
                var rawResult = Interop.native_view_is_hit_test_visible(NativeHandle);
                return rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public void SetInactiveHoverEnabled(bool isInactiveHoverEnabled)
    {
        try
        {
            Interop.native_view_set_inactive_hover_enabled(NativeHandle, isInactiveHoverEnabled);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public bool IsInactiveHoverEnabled
    {
        get
        {
            try
            {
                var rawResult = Interop.native_view_is_inactive_hover_enabled(NativeHandle);
                return rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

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

    public void ClearShadow()
    {
        try
        {
            Interop.native_view_clear_shadow(NativeHandle);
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
                var rawResult = Interop.native_view_has_shadow(NativeHandle);
                return rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public void SetTransform(double scaleX, double scaleY, double rotationDegrees)
    {
        try
        {
            Interop.native_view_set_transform(NativeHandle, scaleX, scaleY, rotationDegrees);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public void ResetTransform()
    {
        try
        {
            Interop.native_view_reset_transform(NativeHandle);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public void SetTooltip(string? tooltip)
    {
        try
        {
            Interop.native_view_set_tooltip(NativeHandle, tooltip);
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
                var rawResult = Interop.native_view_get_tooltip(NativeHandle);
                return Interop.ConsumeString(rawResult);
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public void SetCursor(ViewCursor cursor)
    {
        try
        {
            Interop.native_view_set_cursor(NativeHandle, (int)cursor);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public ViewCursor Cursor
    {
        get
        {
            try
            {
                var rawResult = Interop.native_view_get_cursor(NativeHandle);
                return (ViewCursor)rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public void SetAccessibilityLabel(string? label)
    {
        try
        {
            Interop.native_view_set_accessibility_label(NativeHandle, label);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public string? AccessibilityLabel
    {
        get
        {
            try
            {
                var rawResult = Interop.native_view_get_accessibility_label(NativeHandle);
                return Interop.ConsumeString(rawResult);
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
            Interop.native_view_focus(NativeHandle);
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
            Interop.native_view_blur(NativeHandle);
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
                var rawResult = Interop.native_view_is_focused(NativeHandle);
                return rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    /// <summary>Platform-specific native object behind this handle.</summary>
    public IntPtr NativeObject
    {
        get
        {
            try
            {
                return Interop.native_view_get_native_object(NativeHandle);
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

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
    public static Label? Create(string text)
    {
        var handle = Interop.native_label_create(text);
        return handle == 0 ? null : new Label(handle);
    }

    public void SetText(string text)
    {
        try
        {
            Interop.native_label_set_text(NativeHandle, text);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public string? Text
    {
        get
        {
            try
            {
                var rawResult = Interop.native_label_get_text(NativeHandle);
                return Interop.ConsumeString(rawResult);
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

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

    public Color TextColor
    {
        get
        {
            try
            {
                var rawResult = Interop.native_label_get_text_color(NativeHandle);
                return Color.FromRaw(in rawResult);
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public void SetFontSize(double size)
    {
        try
        {
            Interop.native_label_set_font_size(NativeHandle, size);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public double FontSize
    {
        get
        {
            try
            {
                var rawResult = Interop.native_label_get_font_size(NativeHandle);
                return rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public void SetFontFamily(string? family)
    {
        try
        {
            Interop.native_label_set_font_family(NativeHandle, family);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public string? FontFamily
    {
        get
        {
            try
            {
                var rawResult = Interop.native_label_get_font_family(NativeHandle);
                return Interop.ConsumeString(rawResult);
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public void SetFontWeight(int weight)
    {
        try
        {
            Interop.native_label_set_font_weight(NativeHandle, weight);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public int FontWeight
    {
        get
        {
            try
            {
                var rawResult = Interop.native_label_get_font_weight(NativeHandle);
                return rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public void SetTextAlignment(TextAlignment alignment)
    {
        try
        {
            Interop.native_label_set_text_alignment(NativeHandle, (int)alignment);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public TextAlignment TextAlignment
    {
        get
        {
            try
            {
                var rawResult = Interop.native_label_get_text_alignment(NativeHandle);
                return (TextAlignment)rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public void SetLineLimit(int limit)
    {
        try
        {
            Interop.native_label_set_line_limit(NativeHandle, limit);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public int LineLimit
    {
        get
        {
            try
            {
                var rawResult = Interop.native_label_get_line_limit(NativeHandle);
                return rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public void SetLineHeight(double height)
    {
        try
        {
            Interop.native_label_set_line_height(NativeHandle, height);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public double LineHeight
    {
        get
        {
            try
            {
                var rawResult = Interop.native_label_get_line_height(NativeHandle);
                return rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public void SetLineSpacing(double spacing)
    {
        try
        {
            Interop.native_label_set_line_spacing(NativeHandle, spacing);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public double LineSpacing
    {
        get
        {
            try
            {
                var rawResult = Interop.native_label_get_line_spacing(NativeHandle);
                return rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public void SetTracking(double tracking)
    {
        try
        {
            Interop.native_label_set_tracking(NativeHandle, tracking);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public double Tracking
    {
        get
        {
            try
            {
                var rawResult = Interop.native_label_get_tracking(NativeHandle);
                return rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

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

    public void ClearTextRuns()
    {
        try
        {
            Interop.native_label_clear_text_runs(NativeHandle);
        }
        finally
        {
            GC.KeepAlive(this);
        }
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
        try
        {
            Interop.native_button_set_text(NativeHandle, text);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public string? Text
    {
        get
        {
            try
            {
                var rawResult = Interop.native_button_get_text(NativeHandle);
                return Interop.ConsumeString(rawResult);
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public void SetFontSize(double size)
    {
        try
        {
            Interop.native_button_set_font_size(NativeHandle, size);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public double FontSize
    {
        get
        {
            try
            {
                var rawResult = Interop.native_button_get_font_size(NativeHandle);
                return rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public void SetFontFamily(string? family)
    {
        try
        {
            Interop.native_button_set_font_family(NativeHandle, family);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public string? FontFamily
    {
        get
        {
            try
            {
                var rawResult = Interop.native_button_get_font_family(NativeHandle);
                return Interop.ConsumeString(rawResult);
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public void SetFontWeight(int weight)
    {
        try
        {
            Interop.native_button_set_font_weight(NativeHandle, weight);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public int FontWeight
    {
        get
        {
            try
            {
                var rawResult = Interop.native_button_get_font_weight(NativeHandle);
                return rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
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
        try
        {
            Interop.native_text_field_set_text(NativeHandle, text);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public string? Text
    {
        get
        {
            try
            {
                var rawResult = Interop.native_text_field_get_text(NativeHandle);
                return Interop.ConsumeString(rawResult);
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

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

    public Color TextColor
    {
        get
        {
            try
            {
                var rawResult = Interop.native_text_field_get_text_color(NativeHandle);
                return Color.FromRaw(in rawResult);
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public void SetFontSize(double size)
    {
        try
        {
            Interop.native_text_field_set_font_size(NativeHandle, size);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public double FontSize
    {
        get
        {
            try
            {
                var rawResult = Interop.native_text_field_get_font_size(NativeHandle);
                return rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public void SetFontFamily(string? family)
    {
        try
        {
            Interop.native_text_field_set_font_family(NativeHandle, family);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public string? FontFamily
    {
        get
        {
            try
            {
                var rawResult = Interop.native_text_field_get_font_family(NativeHandle);
                return Interop.ConsumeString(rawResult);
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public void SetFontWeight(int weight)
    {
        try
        {
            Interop.native_text_field_set_font_weight(NativeHandle, weight);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public int FontWeight
    {
        get
        {
            try
            {
                var rawResult = Interop.native_text_field_get_font_weight(NativeHandle);
                return rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public void SetTextAlignment(TextAlignment alignment)
    {
        try
        {
            Interop.native_text_field_set_text_alignment(NativeHandle, (int)alignment);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public TextAlignment TextAlignment
    {
        get
        {
            try
            {
                var rawResult = Interop.native_text_field_get_text_alignment(NativeHandle);
                return (TextAlignment)rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public void SetPlaceholder(string? placeholder)
    {
        try
        {
            Interop.native_text_field_set_placeholder(NativeHandle, placeholder);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public string? Placeholder
    {
        get
        {
            try
            {
                var rawResult = Interop.native_text_field_get_placeholder(NativeHandle);
                return Interop.ConsumeString(rawResult);
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public void SetEditable(bool isEditable)
    {
        try
        {
            Interop.native_text_field_set_editable(NativeHandle, isEditable);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public bool IsEditable
    {
        get
        {
            try
            {
                var rawResult = Interop.native_text_field_is_editable(NativeHandle);
                return rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public void SetSecure(bool isSecure)
    {
        try
        {
            Interop.native_text_field_set_secure(NativeHandle, isSecure);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public bool IsSecure
    {
        get
        {
            try
            {
                var rawResult = Interop.native_text_field_is_secure(NativeHandle);
                return rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public void SetMultiline(bool isMultiline)
    {
        try
        {
            Interop.native_text_field_set_multiline(NativeHandle, isMultiline);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public bool IsMultiline
    {
        get
        {
            try
            {
                var rawResult = Interop.native_text_field_is_multiline(NativeHandle);
                return rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public void SetBordered(bool isBordered)
    {
        try
        {
            Interop.native_text_field_set_bordered(NativeHandle, isBordered);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public bool IsBordered
    {
        get
        {
            try
            {
                var rawResult = Interop.native_text_field_is_bordered(NativeHandle);
                return rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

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

    public TextRange Selection
    {
        get
        {
            try
            {
                var rawResult = Interop.native_text_field_get_selection(NativeHandle);
                return TextRange.FromRaw(in rawResult);
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public bool IsComposing
    {
        get
        {
            try
            {
                var rawResult = Interop.native_text_field_is_composing(NativeHandle);
                return rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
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
        try
        {
            Interop.native_text_view_set_text(NativeHandle, text);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public string? Text
    {
        get
        {
            try
            {
                var rawResult = Interop.native_text_view_get_text(NativeHandle);
                return Interop.ConsumeString(rawResult);
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public void SetEditable(bool isEditable)
    {
        try
        {
            Interop.native_text_view_set_editable(NativeHandle, isEditable);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public bool IsEditable
    {
        get
        {
            try
            {
                var rawResult = Interop.native_text_view_is_editable(NativeHandle);
                return rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public void SetSelectable(bool isSelectable)
    {
        try
        {
            Interop.native_text_view_set_selectable(NativeHandle, isSelectable);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public bool IsSelectable
    {
        get
        {
            try
            {
                var rawResult = Interop.native_text_view_is_selectable(NativeHandle);
                return rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public void SetFontSize(double fontSize)
    {
        try
        {
            Interop.native_text_view_set_font_size(NativeHandle, fontSize);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public double FontSize
    {
        get
        {
            try
            {
                var rawResult = Interop.native_text_view_get_font_size(NativeHandle);
                return rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public void SetLineHeight(double lineHeight)
    {
        try
        {
            Interop.native_text_view_set_line_height(NativeHandle, lineHeight);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public double LineHeight
    {
        get
        {
            try
            {
                var rawResult = Interop.native_text_view_get_line_height(NativeHandle);
                return rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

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

    public Color SelectionColor
    {
        get
        {
            try
            {
                var rawResult = Interop.native_text_view_get_selection_color(NativeHandle);
                return Color.FromRaw(in rawResult);
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public void SetPlaceholder(string? placeholder)
    {
        try
        {
            Interop.native_text_view_set_placeholder(NativeHandle, placeholder);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public string? Placeholder
    {
        get
        {
            try
            {
                var rawResult = Interop.native_text_view_get_placeholder(NativeHandle);
                return Interop.ConsumeString(rawResult);
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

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

    public Color PlaceholderColor
    {
        get
        {
            try
            {
                var rawResult = Interop.native_text_view_get_placeholder_color(NativeHandle);
                return Color.FromRaw(in rawResult);
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public void SetPlaceholderWrapped(bool isPlaceholderWrapped)
    {
        try
        {
            Interop.native_text_view_set_placeholder_wrapped(NativeHandle, isPlaceholderWrapped);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public bool IsPlaceholderWrapped
    {
        get
        {
            try
            {
                var rawResult = Interop.native_text_view_is_placeholder_wrapped(NativeHandle);
                return rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public void SetSubmitMode(TextViewSubmitMode submitMode)
    {
        try
        {
            Interop.native_text_view_set_submit_mode(NativeHandle, (int)submitMode);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public TextViewSubmitMode SubmitMode
    {
        get
        {
            try
            {
                var rawResult = Interop.native_text_view_get_submit_mode(NativeHandle);
                return (TextViewSubmitMode)rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public void SetAccessibilityIdentifier(string? accessibilityIdentifier)
    {
        try
        {
            Interop.native_text_view_set_accessibility_identifier(NativeHandle, accessibilityIdentifier);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public string? AccessibilityIdentifier
    {
        get
        {
            try
            {
                var rawResult = Interop.native_text_view_get_accessibility_identifier(NativeHandle);
                return Interop.ConsumeString(rawResult);
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public bool IsComposing
    {
        get
        {
            try
            {
                var rawResult = Interop.native_text_view_is_composing(NativeHandle);
                return rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public void SelectAll()
    {
        try
        {
            Interop.native_text_view_select_all(NativeHandle);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public double ContentHeight
    {
        get
        {
            try
            {
                var rawResult = Interop.native_text_view_get_content_height(NativeHandle);
                return rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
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
        try
        {
            Interop.native_image_view_set_image(NativeHandle, image?.NativeHandle ?? 0);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public Image? Image
    {
        get
        {
            try
            {
                var rawResult = Interop.native_image_view_get_image(NativeHandle);
                return rawResult == 0 ? null : new Image(rawResult);
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

}

