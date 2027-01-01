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

public enum TextVerticalAlignment
{
    Top = 0,
    Center = 1,
    Bottom = 2,
}

public enum TextTruncationMode
{
    Tail = 0,
    Head = 1,
    Middle = 2,
    None = 3,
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

public enum TextInkMetricsSource
{
    Unavailable = 0,
    NativeGlyphBounds = 1,
    NativeOverhang = 2,
}

public enum ViewFeature
{
    FixedLineHeight = 0,
    TextTruncation = 1,
    FontWeightResolution = 2,
    RoundedCornerClipping = 3,
    Antialiasing = 4,
    PartialCapture = 5,
    FrameNotification = 6,
}

public enum ViewFeatureSupport
{
    Unknown = 0,
    Native = 1,
    Approximate = 2,
    StoredOnly = 3,
    Unavailable = 4,
}

public enum ControlKind
{
    Button = 0,
    Checkbox = 1,
    Picker = 2,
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

public enum ViewStateValue
{
    Unsupported = 0,
    NotApplicable = 1,
    Inactive = 2,
    Active = 3,
}

public enum TextViewSubmitMode
{
    Newline = 0,
    Return = 1,
    CommandReturn = 2,
}

public enum ViewFrameStage
{
    None = 0,
    LayoutCommitted = 1,
    Painted = 2,
    Presented = 3,
    Capturable = 4,
}

public enum ViewFrameNotificationStatus
{
    None = 0,
    Completed = 1,
    Coalesced = 2,
    WindowHidden = 3,
    WindowMinimized = 4,
    WindowClosed = 5,
    ViewDetached = 6,
    Unsupported = 7,
    Unavailable = 8,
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
    public TextTruncationMode TruncationMode;

    public TextMeasureOptions(string? fontFamily, double fontSize, int fontWeight, bool italic, double maxWidth, int lineLimit, double lineSpacing, double tracking, TextTruncationMode truncationMode)
    {
        FontFamily = fontFamily;
        FontSize = fontSize;
        FontWeight = fontWeight;
        Italic = italic;
        MaxWidth = maxWidth;
        LineLimit = lineLimit;
        LineSpacing = lineSpacing;
        Tracking = tracking;
        TruncationMode = truncationMode;
    }

    internal static TextMeasureOptions FromRaw(in native_text_measure_options_t raw)
    {
        return new TextMeasureOptions(Marshal.PtrToStringUTF8(raw.font_family), raw.font_size, raw.font_weight, raw.italic != 0, raw.max_width, raw.line_limit, raw.line_spacing, raw.tracking, (TextTruncationMode)raw.truncation_mode);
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
        raw.truncation_mode = (int)TruncationMode;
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

public struct TextLayoutOptions
{
    public string? FontFamily;
    public double FontSize;
    public int FontWeight;
    public bool Italic;
    public double MaxWidth;
    public int LineLimit;
    public double LineHeight;
    public double LineSpacing;
    public double Tracking;
    public double ScaleFactor;
    public TextAlignment TextAlignment;

    public TextLayoutOptions(string? fontFamily, double fontSize, int fontWeight, bool italic, double maxWidth, int lineLimit, double lineHeight, double lineSpacing, double tracking, double scaleFactor, TextAlignment textAlignment)
    {
        FontFamily = fontFamily;
        FontSize = fontSize;
        FontWeight = fontWeight;
        Italic = italic;
        MaxWidth = maxWidth;
        LineLimit = lineLimit;
        LineHeight = lineHeight;
        LineSpacing = lineSpacing;
        Tracking = tracking;
        ScaleFactor = scaleFactor;
        TextAlignment = textAlignment;
    }

    internal static TextLayoutOptions FromRaw(in native_text_layout_options_t raw)
    {
        return new TextLayoutOptions(Marshal.PtrToStringUTF8(raw.font_family), raw.font_size, raw.font_weight, raw.italic != 0, raw.max_width, raw.line_limit, raw.line_height, raw.line_spacing, raw.tracking, raw.scale_factor, (TextAlignment)raw.text_alignment);
    }

    internal native_text_layout_options_t ToRaw()
    {
        var raw = new native_text_layout_options_t();
        raw.font_family = Marshal.StringToCoTaskMemUTF8(FontFamily);
        raw.font_size = FontSize;
        raw.font_weight = FontWeight;
        raw.italic = (byte)(Italic ? 1 : 0);
        raw.max_width = MaxWidth;
        raw.line_limit = LineLimit;
        raw.line_height = LineHeight;
        raw.line_spacing = LineSpacing;
        raw.tracking = Tracking;
        raw.scale_factor = ScaleFactor;
        raw.text_alignment = (int)TextAlignment;
        return raw;
    }

    internal static void ReleaseRaw(ref native_text_layout_options_t raw)
    {
        Marshal.FreeCoTaskMem(raw.font_family);
        raw.font_family = IntPtr.Zero;
    }
}

public struct TextLayoutMetrics
{
    public bool Valid;
    public ViewBackend Backend;
    public double ScaleFactor;
    public Size Size;
    public int LineCount;
    public double FirstBaseline;
    public double LastBaseline;
    public Rectangle LogicalBounds;
    public Rectangle InkBounds;
    public EdgeInsets ContentInsets;
    public EdgeInsets ClipMargins;

    public TextLayoutMetrics(bool valid, ViewBackend backend, double scaleFactor, Size size, int lineCount, double firstBaseline, double lastBaseline, Rectangle logicalBounds, Rectangle inkBounds, EdgeInsets contentInsets, EdgeInsets clipMargins)
    {
        Valid = valid;
        Backend = backend;
        ScaleFactor = scaleFactor;
        Size = size;
        LineCount = lineCount;
        FirstBaseline = firstBaseline;
        LastBaseline = lastBaseline;
        LogicalBounds = logicalBounds;
        InkBounds = inkBounds;
        ContentInsets = contentInsets;
        ClipMargins = clipMargins;
    }

    internal static TextLayoutMetrics FromRaw(in native_text_layout_metrics_t raw)
    {
        return new TextLayoutMetrics(raw.valid != 0, (ViewBackend)raw.backend, raw.scale_factor, Size.FromRaw(in raw.size), raw.line_count, raw.first_baseline, raw.last_baseline, Rectangle.FromRaw(in raw.logical_bounds), Rectangle.FromRaw(in raw.ink_bounds), EdgeInsets.FromRaw(in raw.content_insets), EdgeInsets.FromRaw(in raw.clip_margins));
    }

    internal native_text_layout_metrics_t ToRaw()
    {
        var raw = new native_text_layout_metrics_t();
        raw.valid = (byte)(Valid ? 1 : 0);
        raw.backend = (int)Backend;
        raw.scale_factor = ScaleFactor;
        raw.size = Size.ToRaw();
        raw.line_count = LineCount;
        raw.first_baseline = FirstBaseline;
        raw.last_baseline = LastBaseline;
        raw.logical_bounds = LogicalBounds.ToRaw();
        raw.ink_bounds = InkBounds.ToRaw();
        raw.content_insets = ContentInsets.ToRaw();
        raw.clip_margins = ClipMargins.ToRaw();
        return raw;
    }

    internal static void ReleaseRaw(ref native_text_layout_metrics_t raw)
    {
    }
}

public struct TextMetrics
{
    public bool Valid;
    public ViewBackend Backend;
    public TextInkMetricsSource InkSource;
    public bool HasInk;
    public bool IsTruncated;
    public int LineCount;
    public double FirstBaseline;
    public double LastBaseline;
    public Rectangle LayoutBounds;
    public Rectangle InkBounds;
    public Rectangle ClippedInkBounds;
    public EdgeInsets InkOverhang;
    public EdgeInsets SafetyMargin;
    public Size MeasuredSize;

    public TextMetrics(bool valid, ViewBackend backend, TextInkMetricsSource inkSource, bool hasInk, bool isTruncated, int lineCount, double firstBaseline, double lastBaseline, Rectangle layoutBounds, Rectangle inkBounds, Rectangle clippedInkBounds, EdgeInsets inkOverhang, EdgeInsets safetyMargin, Size measuredSize)
    {
        Valid = valid;
        Backend = backend;
        InkSource = inkSource;
        HasInk = hasInk;
        IsTruncated = isTruncated;
        LineCount = lineCount;
        FirstBaseline = firstBaseline;
        LastBaseline = lastBaseline;
        LayoutBounds = layoutBounds;
        InkBounds = inkBounds;
        ClippedInkBounds = clippedInkBounds;
        InkOverhang = inkOverhang;
        SafetyMargin = safetyMargin;
        MeasuredSize = measuredSize;
    }

    internal static TextMetrics FromRaw(in native_text_metrics_t raw)
    {
        return new TextMetrics(raw.valid != 0, (ViewBackend)raw.backend, (TextInkMetricsSource)raw.ink_source, raw.has_ink != 0, raw.is_truncated != 0, raw.line_count, raw.first_baseline, raw.last_baseline, Rectangle.FromRaw(in raw.layout_bounds), Rectangle.FromRaw(in raw.ink_bounds), Rectangle.FromRaw(in raw.clipped_ink_bounds), EdgeInsets.FromRaw(in raw.ink_overhang), EdgeInsets.FromRaw(in raw.safety_margin), Size.FromRaw(in raw.measured_size));
    }

    internal native_text_metrics_t ToRaw()
    {
        var raw = new native_text_metrics_t();
        raw.valid = (byte)(Valid ? 1 : 0);
        raw.backend = (int)Backend;
        raw.ink_source = (int)InkSource;
        raw.has_ink = (byte)(HasInk ? 1 : 0);
        raw.is_truncated = (byte)(IsTruncated ? 1 : 0);
        raw.line_count = LineCount;
        raw.first_baseline = FirstBaseline;
        raw.last_baseline = LastBaseline;
        raw.layout_bounds = LayoutBounds.ToRaw();
        raw.ink_bounds = InkBounds.ToRaw();
        raw.clipped_ink_bounds = ClippedInkBounds.ToRaw();
        raw.ink_overhang = InkOverhang.ToRaw();
        raw.safety_margin = SafetyMargin.ToRaw();
        raw.measured_size = MeasuredSize.ToRaw();
        return raw;
    }

    internal static void ReleaseRaw(ref native_text_metrics_t raw)
    {
    }
}

public struct ViewTextDiagnostics
{
    public bool IsTextControl;
    public bool Available;
    public bool IsSecure;
    public string? RequestedFontFamily;
    public bool HasActualFontFamily;
    public string? ActualFontFamily;
    public bool HasFontFallback;
    public bool IsFontFallback;
    public bool HasActualFontWeight;
    public int ActualFontWeight;
    public bool HasActualFontSize;
    public double ActualFontSize;
    public bool HasLineCount;
    public int LineCount;
    public bool HasBaselines;
    public double FirstBaseline;
    public double LastBaseline;
    public bool HasInkBounds;
    public Rectangle InkBounds;
    public bool HasLayoutBounds;
    public Rectangle LayoutBounds;
    public bool HasTruncation;
    public bool IsTruncated;

    public ViewTextDiagnostics(bool isTextControl, bool available, bool isSecure, string? requestedFontFamily, bool hasActualFontFamily, string? actualFontFamily, bool hasFontFallback, bool isFontFallback, bool hasActualFontWeight, int actualFontWeight, bool hasActualFontSize, double actualFontSize, bool hasLineCount, int lineCount, bool hasBaselines, double firstBaseline, double lastBaseline, bool hasInkBounds, Rectangle inkBounds, bool hasLayoutBounds, Rectangle layoutBounds, bool hasTruncation, bool isTruncated)
    {
        IsTextControl = isTextControl;
        Available = available;
        IsSecure = isSecure;
        RequestedFontFamily = requestedFontFamily;
        HasActualFontFamily = hasActualFontFamily;
        ActualFontFamily = actualFontFamily;
        HasFontFallback = hasFontFallback;
        IsFontFallback = isFontFallback;
        HasActualFontWeight = hasActualFontWeight;
        ActualFontWeight = actualFontWeight;
        HasActualFontSize = hasActualFontSize;
        ActualFontSize = actualFontSize;
        HasLineCount = hasLineCount;
        LineCount = lineCount;
        HasBaselines = hasBaselines;
        FirstBaseline = firstBaseline;
        LastBaseline = lastBaseline;
        HasInkBounds = hasInkBounds;
        InkBounds = inkBounds;
        HasLayoutBounds = hasLayoutBounds;
        LayoutBounds = layoutBounds;
        HasTruncation = hasTruncation;
        IsTruncated = isTruncated;
    }

    internal static ViewTextDiagnostics FromRaw(in native_view_text_diagnostics_t raw)
    {
        return new ViewTextDiagnostics(raw.is_text_control != 0, raw.available != 0, raw.is_secure != 0, Marshal.PtrToStringUTF8(raw.requested_font_family), raw.has_actual_font_family != 0, Marshal.PtrToStringUTF8(raw.actual_font_family), raw.has_font_fallback != 0, raw.is_font_fallback != 0, raw.has_actual_font_weight != 0, raw.actual_font_weight, raw.has_actual_font_size != 0, raw.actual_font_size, raw.has_line_count != 0, raw.line_count, raw.has_baselines != 0, raw.first_baseline, raw.last_baseline, raw.has_ink_bounds != 0, Rectangle.FromRaw(in raw.ink_bounds), raw.has_layout_bounds != 0, Rectangle.FromRaw(in raw.layout_bounds), raw.has_truncation != 0, raw.is_truncated != 0);
    }

    internal native_view_text_diagnostics_t ToRaw()
    {
        var raw = new native_view_text_diagnostics_t();
        raw.is_text_control = (byte)(IsTextControl ? 1 : 0);
        raw.available = (byte)(Available ? 1 : 0);
        raw.is_secure = (byte)(IsSecure ? 1 : 0);
        raw.requested_font_family = Marshal.StringToCoTaskMemUTF8(RequestedFontFamily);
        raw.has_actual_font_family = (byte)(HasActualFontFamily ? 1 : 0);
        raw.actual_font_family = Marshal.StringToCoTaskMemUTF8(ActualFontFamily);
        raw.has_font_fallback = (byte)(HasFontFallback ? 1 : 0);
        raw.is_font_fallback = (byte)(IsFontFallback ? 1 : 0);
        raw.has_actual_font_weight = (byte)(HasActualFontWeight ? 1 : 0);
        raw.actual_font_weight = ActualFontWeight;
        raw.has_actual_font_size = (byte)(HasActualFontSize ? 1 : 0);
        raw.actual_font_size = ActualFontSize;
        raw.has_line_count = (byte)(HasLineCount ? 1 : 0);
        raw.line_count = LineCount;
        raw.has_baselines = (byte)(HasBaselines ? 1 : 0);
        raw.first_baseline = FirstBaseline;
        raw.last_baseline = LastBaseline;
        raw.has_ink_bounds = (byte)(HasInkBounds ? 1 : 0);
        raw.ink_bounds = InkBounds.ToRaw();
        raw.has_layout_bounds = (byte)(HasLayoutBounds ? 1 : 0);
        raw.layout_bounds = LayoutBounds.ToRaw();
        raw.has_truncation = (byte)(HasTruncation ? 1 : 0);
        raw.is_truncated = (byte)(IsTruncated ? 1 : 0);
        return raw;
    }

    internal static void ReleaseRaw(ref native_view_text_diagnostics_t raw)
    {
        Marshal.FreeCoTaskMem(raw.requested_font_family);
        raw.requested_font_family = IntPtr.Zero;
        Marshal.FreeCoTaskMem(raw.actual_font_family);
        raw.actual_font_family = IntPtr.Zero;
    }
}

public struct ViewDiagnostics
{
    public bool Valid;
    public bool Mounted;
    public bool IsVisible;
    public uint ViewId;
    public ViewBackend RequestedBackend;
    public ViewBackend ActualBackend;
    public bool BackendFellBack;
    public string? BackendName;
    public bool HasWindowScaleFactor;
    public double WindowScaleFactor;
    public bool HasRequestedFrame;
    public Rectangle RequestedFrame;
    public bool HasActualFrame;
    public Rectangle ActualFrame;
    public bool HasBoundsInRoot;
    public Rectangle BoundsInRoot;
    public bool HasVisibleBounds;
    public Rectangle VisibleBoundsInRoot;
    public bool HasScreenBounds;
    public Rectangle ScreenBounds;
    public bool HasVisibleScreenBounds;
    public Rectangle VisibleScreenBounds;
    public bool ClippedByParent;
    public bool HasParentClipBounds;
    public Rectangle ParentClipBoundsInRoot;
    public bool InsideScrollViewport;
    public int ScrollViewportDepth;
    public bool ClippedByScrollViewport;
    public bool HasScrollViewportBounds;
    public Rectangle ScrollViewportBoundsInRoot;
    public bool HasContentOverflow;
    public bool ClippedBySelfOverflow;
    public bool OverflowsHorizontally;
    public bool OverflowsVertically;
    public ViewTextDiagnostics Text;

    public ViewDiagnostics(bool valid, bool mounted, bool isVisible, uint viewId, ViewBackend requestedBackend, ViewBackend actualBackend, bool backendFellBack, string? backendName, bool hasWindowScaleFactor, double windowScaleFactor, bool hasRequestedFrame, Rectangle requestedFrame, bool hasActualFrame, Rectangle actualFrame, bool hasBoundsInRoot, Rectangle boundsInRoot, bool hasVisibleBounds, Rectangle visibleBoundsInRoot, bool hasScreenBounds, Rectangle screenBounds, bool hasVisibleScreenBounds, Rectangle visibleScreenBounds, bool clippedByParent, bool hasParentClipBounds, Rectangle parentClipBoundsInRoot, bool insideScrollViewport, int scrollViewportDepth, bool clippedByScrollViewport, bool hasScrollViewportBounds, Rectangle scrollViewportBoundsInRoot, bool hasContentOverflow, bool clippedBySelfOverflow, bool overflowsHorizontally, bool overflowsVertically, ViewTextDiagnostics text)
    {
        Valid = valid;
        Mounted = mounted;
        IsVisible = isVisible;
        ViewId = viewId;
        RequestedBackend = requestedBackend;
        ActualBackend = actualBackend;
        BackendFellBack = backendFellBack;
        BackendName = backendName;
        HasWindowScaleFactor = hasWindowScaleFactor;
        WindowScaleFactor = windowScaleFactor;
        HasRequestedFrame = hasRequestedFrame;
        RequestedFrame = requestedFrame;
        HasActualFrame = hasActualFrame;
        ActualFrame = actualFrame;
        HasBoundsInRoot = hasBoundsInRoot;
        BoundsInRoot = boundsInRoot;
        HasVisibleBounds = hasVisibleBounds;
        VisibleBoundsInRoot = visibleBoundsInRoot;
        HasScreenBounds = hasScreenBounds;
        ScreenBounds = screenBounds;
        HasVisibleScreenBounds = hasVisibleScreenBounds;
        VisibleScreenBounds = visibleScreenBounds;
        ClippedByParent = clippedByParent;
        HasParentClipBounds = hasParentClipBounds;
        ParentClipBoundsInRoot = parentClipBoundsInRoot;
        InsideScrollViewport = insideScrollViewport;
        ScrollViewportDepth = scrollViewportDepth;
        ClippedByScrollViewport = clippedByScrollViewport;
        HasScrollViewportBounds = hasScrollViewportBounds;
        ScrollViewportBoundsInRoot = scrollViewportBoundsInRoot;
        HasContentOverflow = hasContentOverflow;
        ClippedBySelfOverflow = clippedBySelfOverflow;
        OverflowsHorizontally = overflowsHorizontally;
        OverflowsVertically = overflowsVertically;
        Text = text;
    }

    internal static ViewDiagnostics FromRaw(in native_view_diagnostics_t raw)
    {
        return new ViewDiagnostics(raw.valid != 0, raw.mounted != 0, raw.is_visible != 0, raw.view_id, (ViewBackend)raw.requested_backend, (ViewBackend)raw.actual_backend, raw.backend_fell_back != 0, Marshal.PtrToStringUTF8(raw.backend_name), raw.has_window_scale_factor != 0, raw.window_scale_factor, raw.has_requested_frame != 0, Rectangle.FromRaw(in raw.requested_frame), raw.has_actual_frame != 0, Rectangle.FromRaw(in raw.actual_frame), raw.has_bounds_in_root != 0, Rectangle.FromRaw(in raw.bounds_in_root), raw.has_visible_bounds != 0, Rectangle.FromRaw(in raw.visible_bounds_in_root), raw.has_screen_bounds != 0, Rectangle.FromRaw(in raw.screen_bounds), raw.has_visible_screen_bounds != 0, Rectangle.FromRaw(in raw.visible_screen_bounds), raw.clipped_by_parent != 0, raw.has_parent_clip_bounds != 0, Rectangle.FromRaw(in raw.parent_clip_bounds_in_root), raw.inside_scroll_viewport != 0, raw.scroll_viewport_depth, raw.clipped_by_scroll_viewport != 0, raw.has_scroll_viewport_bounds != 0, Rectangle.FromRaw(in raw.scroll_viewport_bounds_in_root), raw.has_content_overflow != 0, raw.clipped_by_self_overflow != 0, raw.overflows_horizontally != 0, raw.overflows_vertically != 0, ViewTextDiagnostics.FromRaw(in raw.text));
    }

    internal native_view_diagnostics_t ToRaw()
    {
        var raw = new native_view_diagnostics_t();
        raw.valid = (byte)(Valid ? 1 : 0);
        raw.mounted = (byte)(Mounted ? 1 : 0);
        raw.is_visible = (byte)(IsVisible ? 1 : 0);
        raw.view_id = ViewId;
        raw.requested_backend = (int)RequestedBackend;
        raw.actual_backend = (int)ActualBackend;
        raw.backend_fell_back = (byte)(BackendFellBack ? 1 : 0);
        raw.backend_name = Marshal.StringToCoTaskMemUTF8(BackendName);
        raw.has_window_scale_factor = (byte)(HasWindowScaleFactor ? 1 : 0);
        raw.window_scale_factor = WindowScaleFactor;
        raw.has_requested_frame = (byte)(HasRequestedFrame ? 1 : 0);
        raw.requested_frame = RequestedFrame.ToRaw();
        raw.has_actual_frame = (byte)(HasActualFrame ? 1 : 0);
        raw.actual_frame = ActualFrame.ToRaw();
        raw.has_bounds_in_root = (byte)(HasBoundsInRoot ? 1 : 0);
        raw.bounds_in_root = BoundsInRoot.ToRaw();
        raw.has_visible_bounds = (byte)(HasVisibleBounds ? 1 : 0);
        raw.visible_bounds_in_root = VisibleBoundsInRoot.ToRaw();
        raw.has_screen_bounds = (byte)(HasScreenBounds ? 1 : 0);
        raw.screen_bounds = ScreenBounds.ToRaw();
        raw.has_visible_screen_bounds = (byte)(HasVisibleScreenBounds ? 1 : 0);
        raw.visible_screen_bounds = VisibleScreenBounds.ToRaw();
        raw.clipped_by_parent = (byte)(ClippedByParent ? 1 : 0);
        raw.has_parent_clip_bounds = (byte)(HasParentClipBounds ? 1 : 0);
        raw.parent_clip_bounds_in_root = ParentClipBoundsInRoot.ToRaw();
        raw.inside_scroll_viewport = (byte)(InsideScrollViewport ? 1 : 0);
        raw.scroll_viewport_depth = ScrollViewportDepth;
        raw.clipped_by_scroll_viewport = (byte)(ClippedByScrollViewport ? 1 : 0);
        raw.has_scroll_viewport_bounds = (byte)(HasScrollViewportBounds ? 1 : 0);
        raw.scroll_viewport_bounds_in_root = ScrollViewportBoundsInRoot.ToRaw();
        raw.has_content_overflow = (byte)(HasContentOverflow ? 1 : 0);
        raw.clipped_by_self_overflow = (byte)(ClippedBySelfOverflow ? 1 : 0);
        raw.overflows_horizontally = (byte)(OverflowsHorizontally ? 1 : 0);
        raw.overflows_vertically = (byte)(OverflowsVertically ? 1 : 0);
        raw.text = Text.ToRaw();
        return raw;
    }

    internal static void ReleaseRaw(ref native_view_diagnostics_t raw)
    {
        Marshal.FreeCoTaskMem(raw.backend_name);
        raw.backend_name = IntPtr.Zero;
    }
}

public struct ControlMeasureOptions
{
    public ControlKind Kind;
    public string? Text;
    public string? FontFamily;
    public double FontSize;
    public int FontWeight;
    public bool Italic;
    public bool Checked;
    public int SelectedIndex;

    public ControlMeasureOptions(ControlKind kind, string? text, string? fontFamily, double fontSize, int fontWeight, bool italic, bool @checked, int selectedIndex)
    {
        Kind = kind;
        Text = text;
        FontFamily = fontFamily;
        FontSize = fontSize;
        FontWeight = fontWeight;
        Italic = italic;
        Checked = @checked;
        SelectedIndex = selectedIndex;
    }

    internal static ControlMeasureOptions FromRaw(in native_control_measure_options_t raw)
    {
        return new ControlMeasureOptions((ControlKind)raw.kind, Marshal.PtrToStringUTF8(raw.text), Marshal.PtrToStringUTF8(raw.font_family), raw.font_size, raw.font_weight, raw.italic != 0, raw.@checked != 0, raw.selected_index);
    }

    internal native_control_measure_options_t ToRaw()
    {
        var raw = new native_control_measure_options_t();
        raw.kind = (int)Kind;
        raw.text = Marshal.StringToCoTaskMemUTF8(Text);
        raw.font_family = Marshal.StringToCoTaskMemUTF8(FontFamily);
        raw.font_size = FontSize;
        raw.font_weight = FontWeight;
        raw.italic = (byte)(Italic ? 1 : 0);
        raw.@checked = (byte)(Checked ? 1 : 0);
        raw.selected_index = SelectedIndex;
        return raw;
    }

    internal static void ReleaseRaw(ref native_control_measure_options_t raw)
    {
        Marshal.FreeCoTaskMem(raw.text);
        raw.text = IntPtr.Zero;
        Marshal.FreeCoTaskMem(raw.font_family);
        raw.font_family = IntPtr.Zero;
    }
}

public struct ControlMeasureResult
{
    public bool Valid;
    public ViewBackend Backend;
    public Size NaturalSize;
    public bool HasMinimumSize;
    public Size MinimumSize;
    public bool HasContentInsets;
    public EdgeInsets ContentInsets;
    public bool HasBaseline;
    public double BaselineFromTop;
    public double ScaleFactor;

    public ControlMeasureResult(bool valid, ViewBackend backend, Size naturalSize, bool hasMinimumSize, Size minimumSize, bool hasContentInsets, EdgeInsets contentInsets, bool hasBaseline, double baselineFromTop, double scaleFactor)
    {
        Valid = valid;
        Backend = backend;
        NaturalSize = naturalSize;
        HasMinimumSize = hasMinimumSize;
        MinimumSize = minimumSize;
        HasContentInsets = hasContentInsets;
        ContentInsets = contentInsets;
        HasBaseline = hasBaseline;
        BaselineFromTop = baselineFromTop;
        ScaleFactor = scaleFactor;
    }

    internal static ControlMeasureResult FromRaw(in native_control_measure_result_t raw)
    {
        return new ControlMeasureResult(raw.valid != 0, (ViewBackend)raw.backend, Size.FromRaw(in raw.natural_size), raw.has_minimum_size != 0, Size.FromRaw(in raw.minimum_size), raw.has_content_insets != 0, EdgeInsets.FromRaw(in raw.content_insets), raw.has_baseline != 0, raw.baseline_from_top, raw.scale_factor);
    }

    internal native_control_measure_result_t ToRaw()
    {
        var raw = new native_control_measure_result_t();
        raw.valid = (byte)(Valid ? 1 : 0);
        raw.backend = (int)Backend;
        raw.natural_size = NaturalSize.ToRaw();
        raw.has_minimum_size = (byte)(HasMinimumSize ? 1 : 0);
        raw.minimum_size = MinimumSize.ToRaw();
        raw.has_content_insets = (byte)(HasContentInsets ? 1 : 0);
        raw.content_insets = ContentInsets.ToRaw();
        raw.has_baseline = (byte)(HasBaseline ? 1 : 0);
        raw.baseline_from_top = BaselineFromTop;
        raw.scale_factor = ScaleFactor;
        return raw;
    }

    internal static void ReleaseRaw(ref native_control_measure_result_t raw)
    {
    }
}

public struct ViewInteractionState
{
    public ViewStateValue Hovered;
    public ViewStateValue Pressed;
    public ViewStateValue Disabled;
    public ViewStateValue Focused;
    public ViewStateValue WindowFocused;
    public ViewStateValue Checked;
    public ViewStateValue Selected;

    public ViewInteractionState(ViewStateValue hovered, ViewStateValue pressed, ViewStateValue disabled, ViewStateValue focused, ViewStateValue windowFocused, ViewStateValue @checked, ViewStateValue selected)
    {
        Hovered = hovered;
        Pressed = pressed;
        Disabled = disabled;
        Focused = focused;
        WindowFocused = windowFocused;
        Checked = @checked;
        Selected = selected;
    }

    internal static ViewInteractionState FromRaw(in native_view_interaction_state_t raw)
    {
        return new ViewInteractionState((ViewStateValue)raw.hovered, (ViewStateValue)raw.pressed, (ViewStateValue)raw.disabled, (ViewStateValue)raw.focused, (ViewStateValue)raw.window_focused, (ViewStateValue)raw.@checked, (ViewStateValue)raw.selected);
    }

    internal native_view_interaction_state_t ToRaw()
    {
        var raw = new native_view_interaction_state_t();
        raw.hovered = (int)Hovered;
        raw.pressed = (int)Pressed;
        raw.disabled = (int)Disabled;
        raw.focused = (int)Focused;
        raw.window_focused = (int)WindowFocused;
        raw.@checked = (int)Checked;
        raw.selected = (int)Selected;
        return raw;
    }
}

/// <summary>One ViewEvent, in its concrete form.</summary>
public abstract record ViewEvent
{
    private ViewEvent() { }

    public sealed record Focused(uint ViewId) : ViewEvent;
    public sealed record Blurred(uint ViewId) : ViewEvent;
    public sealed record InteractionStateChanged(uint ViewId, ViewInteractionState State) : ViewEvent;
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
    public sealed record FrameNotification(uint ViewId, ulong UpdateId, ulong PresentedUpdateId, ViewBackend Backend, ViewFrameStage RequestedStage, ViewFrameStage ReachedStage, ViewFrameNotificationStatus Status) : ViewEvent;
    public sealed record MouseEntered(uint ViewId) : ViewEvent;
    public sealed record MouseExited(uint ViewId) : ViewEvent;

    internal static ViewEvent? FromRaw(in native_view_event_t raw)
    {
        switch (raw.type)
        {
            case 0: return new Focused(raw.view_id);
            case 1: return new Blurred(raw.view_id);
            case 2: return new InteractionStateChanged(raw.view_id, ViewInteractionState.FromRaw(in raw.data.interaction_state_changed.state));
            case 3: return new ButtonClicked(raw.view_id);
            case 4: return new TextFieldChanged(raw.view_id, Marshal.PtrToStringUTF8(raw.data.text_field_changed.text));
            case 5: return new TextFieldSubmitted(raw.view_id);
            case 6: return new Updating(raw.view_id);
            case 7: return new Resized(raw.view_id, Size.FromRaw(in raw.data.resized.new_size));
            case 8: return new Pointer(raw.view_id, (ViewPointerEventKind)raw.data.pointer.kind, raw.data.pointer.root_x, raw.data.pointer.root_y, raw.data.pointer.modifiers, raw.data.pointer.click_count);
            case 9: return new Scroll(raw.view_id, raw.data.scroll.root_x, raw.data.scroll.root_y, raw.data.scroll.delta_x, raw.data.scroll.delta_y, raw.data.scroll.modifiers);
            case 10: return new Key(raw.view_id, raw.data.key.key_code, raw.data.key.key_down != 0, raw.data.key.modifiers, Marshal.PtrToStringUTF8(raw.data.key.characters), new EventRequest(raw.data.key.request, ownsHandle: false));
            case 11: return new TextViewChanged(raw.view_id, Marshal.PtrToStringUTF8(raw.data.text_view_changed.text));
            case 12: return new TextViewSubmitted(raw.view_id);
            case 13: return new TextViewContentHeightChanged(raw.view_id, raw.data.text_view_content_height_changed.content_height);
            case 14: return new TextViewPasteRequested(raw.view_id, new EventRequest(raw.data.text_view_paste_requested.request, ownsHandle: false));
            case 15: return new FrameNotification(raw.view_id, raw.data.frame_notification.update_id, raw.data.frame_notification.presented_update_id, (ViewBackend)raw.data.frame_notification.backend, (ViewFrameStage)raw.data.frame_notification.requested_stage, (ViewFrameStage)raw.data.frame_notification.reached_stage, (ViewFrameNotificationStatus)raw.data.frame_notification.status);
            case 16: return new MouseEntered(raw.view_id);
            case 17: return new MouseExited(raw.view_id);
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

    public static ViewFeatureSupport GetBackendFeatureSupport(ViewBackend backend, ViewFeature feature) => (ViewFeatureSupport)Interop.native_view_get_backend_feature_support((int)backend, (int)feature);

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

    public static TextMetrics MeasureTextMetrics(string text, TextMeasureOptions options)
    {
        native_text_measure_options_t rawOptions = default;
        var hasRawOptions = false;
        try
        {
            rawOptions = options.ToRaw();
            hasRawOptions = true;
            var rawResult = Interop.native_view_measure_text_metrics(text, rawOptions);
            var result = TextMetrics.FromRaw(in rawResult);
            Interop.native_text_metrics_free(ref rawResult);
            return result;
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

    public static TextLayoutMetrics MeasureTextLayout(string text, TextLayoutOptions options)
    {
        native_text_layout_options_t rawOptions = default;
        var hasRawOptions = false;
        try
        {
            rawOptions = options.ToRaw();
            hasRawOptions = true;
            var rawResult = Interop.native_view_measure_text_layout(text, rawOptions);
            var result = TextLayoutMetrics.FromRaw(in rawResult);
            Interop.native_text_layout_metrics_free(ref rawResult);
            return result;
        }
        finally
        {
            if (hasRawOptions) TextLayoutOptions.ReleaseRaw(ref rawOptions);
        }
    }

    public static TextLayoutMetrics MeasureTextRunsLayout(IReadOnlyList<TextRun> runs, TextLayoutOptions options)
    {
        native_text_run_t[]? rawRunsItems = null;
        var builtRunsCount = 0;
        var ptrRuns = IntPtr.Zero;
        native_text_layout_options_t rawOptions = default;
        var hasRawOptions = false;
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
            rawOptions = options.ToRaw();
            hasRawOptions = true;
            var rawResult = Interop.native_view_measure_text_runs_layout(ptrRuns, (nuint)rawRunsItems.Length, rawOptions);
            var result = TextLayoutMetrics.FromRaw(in rawResult);
            Interop.native_text_layout_metrics_free(ref rawResult);
            return result;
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
            if (hasRawOptions) TextLayoutOptions.ReleaseRaw(ref rawOptions);
        }
    }

    public static ControlMeasureResult MeasureControl(ControlMeasureOptions options, IReadOnlyList<string> items, Window? window)
    {
        native_control_measure_options_t rawOptions = default;
        var hasRawOptions = false;
        IntPtr[]? itemsItems = null;
        var blockItems = IntPtr.Zero;
        try
        {
            rawOptions = options.ToRaw();
            hasRawOptions = true;
            itemsItems = Interop.AllocUtf8Array(items);
            blockItems = Interop.AllocPointerArray(itemsItems);
            var listItems = new native_string_list_t { items = blockItems, count = new CLong(itemsItems.Length) };
            var rawResult = Interop.native_view_measure_control(rawOptions, listItems, window?.NativeHandle ?? 0);
            var result = ControlMeasureResult.FromRaw(in rawResult);
            Interop.native_control_measure_result_free(ref rawResult);
            return result;
        }
        finally
        {
            if (hasRawOptions) ControlMeasureOptions.ReleaseRaw(ref rawOptions);
            if (itemsItems is not null) Interop.FreeUtf8Array(itemsItems);
            if (blockItems != IntPtr.Zero) Marshal.FreeHGlobal(blockItems);
        }
    }

    public static void ReleaseControlMeasureResources() => Interop.native_view_release_control_measure_resources();

    public bool RequestUpdate() => Interop.WithHandle(this, NativeHandle, __h => Interop.native_view_request_update(__h));

    public void CancelUpdate() => Interop.WithHandle(this, NativeHandle, __h => Interop.native_view_cancel_update(__h));

    public bool IsUpdatePending => Interop.WithHandle(this, NativeHandle, __h => Interop.native_view_is_update_pending(__h));

    public ViewFrameStage GuaranteedFrameStage => Interop.WithHandle(this, NativeHandle, __h => (ViewFrameStage)Interop.native_view_get_guaranteed_frame_stage(__h));

    public ulong RequestFrameNotification(ViewFrameStage requiredStage) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_view_request_frame_notification(__h, (int)requiredStage));

    public bool CancelFrameNotification(ulong updateId) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_view_cancel_frame_notification(__h, updateId));

    public void CancelAllFrameNotifications() => Interop.WithHandle(this, NativeHandle, __h => Interop.native_view_cancel_all_frame_notifications(__h));

    public bool HasPendingFrameNotifications => Interop.WithHandle(this, NativeHandle, __h => Interop.native_view_has_pending_frame_notifications(__h));

    public uint Id => Interop.WithHandle(this, NativeHandle, __h => Interop.native_view_get_id(__h));

    public ViewBackend Backend => Interop.WithHandle(this, NativeHandle, __h => (ViewBackend)Interop.native_view_get_backend(__h));

    public ViewFeatureSupport GetFeatureSupport(ViewFeature feature) => Interop.WithHandle(this, NativeHandle, __h => (ViewFeatureSupport)Interop.native_view_get_feature_support(__h, (int)feature));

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

    public ViewDiagnostics Diagnostics
    {
        get
        {
            try
            {
                var rawResult = Interop.native_view_get_diagnostics(NativeHandle);
                var result = ViewDiagnostics.FromRaw(in rawResult);
                Interop.native_view_diagnostics_free(ref rawResult);
                return result;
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

    public ViewInteractionState InteractionState => Interop.WithHandle(this, NativeHandle, __h => ViewInteractionState.FromRaw(Interop.native_view_get_interaction_state(__h)));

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

    public void SetTextVerticalAlignment(TextVerticalAlignment alignment) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_label_set_text_vertical_alignment(__h, (int)alignment));

    public TextVerticalAlignment TextVerticalAlignment => Interop.WithHandle(this, NativeHandle, __h => (TextVerticalAlignment)Interop.native_label_get_text_vertical_alignment(__h));

    public TextLayoutMetrics TextLayoutMetrics
    {
        get
        {
            try
            {
                var rawResult = Interop.native_label_get_text_layout_metrics(NativeHandle);
                var result = TextLayoutMetrics.FromRaw(in rawResult);
                Interop.native_text_layout_metrics_free(ref rawResult);
                return result;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public void SetLineLimit(int limit) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_label_set_line_limit(__h, limit));

    public int LineLimit => Interop.WithHandle(this, NativeHandle, __h => Interop.native_label_get_line_limit(__h));

    public void SetTruncationMode(TextTruncationMode mode) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_label_set_truncation_mode(__h, (int)mode));

    public TextTruncationMode TruncationMode => Interop.WithHandle(this, NativeHandle, __h => (TextTruncationMode)Interop.native_label_get_truncation_mode(__h));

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

