// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#nullable enable

using System;
using System.Collections.Generic;
using System.Runtime.InteropServices;
using System.Threading;
using CNativeAPI;

namespace NativeAPI;

public enum StrokeLineCap
{
    Butt = 0,
    Round = 1,
    Square = 2,
}

public enum StrokeLineJoin
{
    Miter = 0,
    Round = 1,
    Bevel = 2,
}

public struct PathCommand
{
    public int Op;
    public double X1;
    public double Y1;
    public double X2;
    public double Y2;
    public double X3;
    public double Y3;

    public PathCommand(int op, double x1, double y1, double x2, double y2, double x3, double y3)
    {
        Op = op;
        X1 = x1;
        Y1 = y1;
        X2 = x2;
        Y2 = y2;
        X3 = x3;
        Y3 = y3;
    }

    internal static PathCommand FromRaw(in native_path_command_t raw)
    {
        return new PathCommand(raw.op, raw.x1, raw.y1, raw.x2, raw.y2, raw.x3, raw.y3);
    }

    internal native_path_command_t ToRaw()
    {
        var raw = new native_path_command_t();
        raw.op = Op;
        raw.x1 = X1;
        raw.y1 = Y1;
        raw.x2 = X2;
        raw.y2 = Y2;
        raw.x3 = X3;
        raw.y3 = Y3;
        return raw;
    }
}

public struct GradientStop
{
    public Color Color;
    public double Location;

    public GradientStop(Color color, double location)
    {
        Color = color;
        Location = location;
    }

    internal static GradientStop FromRaw(in native_gradient_stop_t raw)
    {
        return new GradientStop(Color.FromRaw(in raw.color), raw.location);
    }

    internal native_gradient_stop_t ToRaw()
    {
        var raw = new native_gradient_stop_t();
        raw.color = Color.ToRaw();
        raw.location = Location;
        return raw;
    }

    internal static void ReleaseRaw(ref native_gradient_stop_t raw)
    {
    }
}

public struct StrokeDash
{
    public double Length;

    public StrokeDash(double length)
    {
        Length = length;
    }

    internal static StrokeDash FromRaw(in native_stroke_dash_t raw)
    {
        return new StrokeDash(raw.length);
    }

    internal native_stroke_dash_t ToRaw()
    {
        var raw = new native_stroke_dash_t();
        raw.length = Length;
        return raw;
    }
}

public struct CanvasStrokeStyle
{
    public double Width;
    public StrokeLineCap LineCap;
    public StrokeLineJoin LineJoin;
    public double MiterLimit;
    public double DashPhase;

    public CanvasStrokeStyle(double width, StrokeLineCap lineCap, StrokeLineJoin lineJoin, double miterLimit, double dashPhase)
    {
        Width = width;
        LineCap = lineCap;
        LineJoin = lineJoin;
        MiterLimit = miterLimit;
        DashPhase = dashPhase;
    }

    internal static CanvasStrokeStyle FromRaw(in native_canvas_stroke_style_t raw)
    {
        return new CanvasStrokeStyle(raw.width, (StrokeLineCap)raw.line_cap, (StrokeLineJoin)raw.line_join, raw.miter_limit, raw.dash_phase);
    }

    internal native_canvas_stroke_style_t ToRaw()
    {
        var raw = new native_canvas_stroke_style_t();
        raw.width = Width;
        raw.line_cap = (int)LineCap;
        raw.line_join = (int)LineJoin;
        raw.miter_limit = MiterLimit;
        raw.dash_phase = DashPhase;
        return raw;
    }
}

/// <summary>Owned handle to a native CanvasView.</summary>
public partial class CanvasView : View
{
    public CanvasView(ulong nativeHandle, bool ownsHandle = true) : base(nativeHandle, ownsHandle) { }

    /// <summary>Creates a new CanvasView; returns null if the native side failed.</summary>
    public new static CanvasView? Create() => Interop.WrapOwned(Interop.native_canvas_view_create(), static __h => new CanvasView(__h));

    public static bool IsAntialiasingControlSupported() => Interop.native_canvas_view_is_antialiasing_control_supported();

    public void SetPath(IReadOnlyList<PathCommand> commands, bool evenOdd)
    {
        native_path_command_t[]? rawCommandsItems = null;
        var builtCommandsCount = 0;
        var ptrCommands = IntPtr.Zero;
        try
        {
            rawCommandsItems = new native_path_command_t[commands.Count];
            if (commands.Count > 0)
            {
                var itemSizeCommands = Marshal.SizeOf<native_path_command_t>();
                ptrCommands = Marshal.AllocHGlobal(itemSizeCommands * commands.Count);
                for (var i = 0; i < commands.Count; ++i)
                {
                    rawCommandsItems[i] = commands[i].ToRaw();
                    builtCommandsCount = i + 1;
                    Marshal.StructureToPtr(rawCommandsItems[i], IntPtr.Add(ptrCommands, i * itemSizeCommands), false);
                }
            }
            Interop.native_canvas_view_set_path(NativeHandle, ptrCommands, (nuint)rawCommandsItems.Length, evenOdd);
        }
        finally
        {
            if (ptrCommands != IntPtr.Zero)
            {
                Marshal.FreeHGlobal(ptrCommands);
            }
            GC.KeepAlive(this);
        }
    }

    public void SetFillColor(Color color)
    {
        try
        {
            var rawColor = color.ToRaw();
            Interop.native_canvas_view_set_fill_color(NativeHandle, rawColor);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public void ClearFill() => Interop.WithHandle(this, NativeHandle, __h => Interop.native_canvas_view_clear_fill(__h));

    public void SetStroke(Color color, double width)
    {
        try
        {
            var rawColor = color.ToRaw();
            Interop.native_canvas_view_set_stroke(NativeHandle, rawColor, width);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public void SetStrokeStyle(Color color, CanvasStrokeStyle style, IReadOnlyList<StrokeDash> dashes)
    {
        native_stroke_dash_t[]? rawDashesItems = null;
        var builtDashesCount = 0;
        var ptrDashes = IntPtr.Zero;
        try
        {
            var rawColor = color.ToRaw();
            var rawStyle = style.ToRaw();
            rawDashesItems = new native_stroke_dash_t[dashes.Count];
            if (dashes.Count > 0)
            {
                var itemSizeDashes = Marshal.SizeOf<native_stroke_dash_t>();
                ptrDashes = Marshal.AllocHGlobal(itemSizeDashes * dashes.Count);
                for (var i = 0; i < dashes.Count; ++i)
                {
                    rawDashesItems[i] = dashes[i].ToRaw();
                    builtDashesCount = i + 1;
                    Marshal.StructureToPtr(rawDashesItems[i], IntPtr.Add(ptrDashes, i * itemSizeDashes), false);
                }
            }
            Interop.native_canvas_view_set_stroke_style(NativeHandle, rawColor, rawStyle, ptrDashes, (nuint)rawDashesItems.Length);
        }
        finally
        {
            if (ptrDashes != IntPtr.Zero)
            {
                Marshal.FreeHGlobal(ptrDashes);
            }
            GC.KeepAlive(this);
        }
    }

    public CanvasStrokeStyle StrokeStyle => Interop.WithHandle(this, NativeHandle, __h => CanvasStrokeStyle.FromRaw(Interop.native_canvas_view_get_stroke_style(__h)));

    public Color StrokeColor => Interop.WithHandle(this, NativeHandle, __h => Color.FromRaw(Interop.native_canvas_view_get_stroke_color(__h)));

    public bool HasStroke => Interop.WithHandle(this, NativeHandle, __h => Interop.native_canvas_view_has_stroke(__h));

    public ulong StrokeDashCount => Interop.WithHandle(this, NativeHandle, __h => (ulong)Interop.native_canvas_view_get_stroke_dash_count(__h).Value);

    public double GetStrokeDashAt(ulong index) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_canvas_view_get_stroke_dash_at(__h, new CULong(checked((nuint)index))));

    public void ClearStroke() => Interop.WithHandle(this, NativeHandle, __h => Interop.native_canvas_view_clear_stroke(__h));

    public void SetLinearGradient(Point start, Point end, IReadOnlyList<GradientStop> stops)
    {
        native_gradient_stop_t[]? rawStopsItems = null;
        var builtStopsCount = 0;
        var ptrStops = IntPtr.Zero;
        try
        {
            var rawStart = start.ToRaw();
            var rawEnd = end.ToRaw();
            rawStopsItems = new native_gradient_stop_t[stops.Count];
            if (stops.Count > 0)
            {
                var itemSizeStops = Marshal.SizeOf<native_gradient_stop_t>();
                ptrStops = Marshal.AllocHGlobal(itemSizeStops * stops.Count);
                for (var i = 0; i < stops.Count; ++i)
                {
                    rawStopsItems[i] = stops[i].ToRaw();
                    builtStopsCount = i + 1;
                    Marshal.StructureToPtr(rawStopsItems[i], IntPtr.Add(ptrStops, i * itemSizeStops), false);
                }
            }
            Interop.native_canvas_view_set_linear_gradient(NativeHandle, rawStart, rawEnd, ptrStops, (nuint)rawStopsItems.Length);
        }
        finally
        {
            if (rawStopsItems is not null)
            {
                for (var i = 0; i < builtStopsCount; ++i)
                    GradientStop.ReleaseRaw(ref rawStopsItems[i]);
            }
            if (ptrStops != IntPtr.Zero)
            {
                Marshal.FreeHGlobal(ptrStops);
            }
            GC.KeepAlive(this);
        }
    }

    public void SetRadialGradient(Point center, double startRadius, double endRadius, IReadOnlyList<GradientStop> stops)
    {
        native_gradient_stop_t[]? rawStopsItems = null;
        var builtStopsCount = 0;
        var ptrStops = IntPtr.Zero;
        try
        {
            var rawCenter = center.ToRaw();
            rawStopsItems = new native_gradient_stop_t[stops.Count];
            if (stops.Count > 0)
            {
                var itemSizeStops = Marshal.SizeOf<native_gradient_stop_t>();
                ptrStops = Marshal.AllocHGlobal(itemSizeStops * stops.Count);
                for (var i = 0; i < stops.Count; ++i)
                {
                    rawStopsItems[i] = stops[i].ToRaw();
                    builtStopsCount = i + 1;
                    Marshal.StructureToPtr(rawStopsItems[i], IntPtr.Add(ptrStops, i * itemSizeStops), false);
                }
            }
            Interop.native_canvas_view_set_radial_gradient(NativeHandle, rawCenter, startRadius, endRadius, ptrStops, (nuint)rawStopsItems.Length);
        }
        finally
        {
            if (rawStopsItems is not null)
            {
                for (var i = 0; i < builtStopsCount; ++i)
                    GradientStop.ReleaseRaw(ref rawStopsItems[i]);
            }
            if (ptrStops != IntPtr.Zero)
            {
                Marshal.FreeHGlobal(ptrStops);
            }
            GC.KeepAlive(this);
        }
    }

    public void SetAngularGradient(Point center, double startAngleDegrees, double endAngleDegrees, IReadOnlyList<GradientStop> stops)
    {
        native_gradient_stop_t[]? rawStopsItems = null;
        var builtStopsCount = 0;
        var ptrStops = IntPtr.Zero;
        try
        {
            var rawCenter = center.ToRaw();
            rawStopsItems = new native_gradient_stop_t[stops.Count];
            if (stops.Count > 0)
            {
                var itemSizeStops = Marshal.SizeOf<native_gradient_stop_t>();
                ptrStops = Marshal.AllocHGlobal(itemSizeStops * stops.Count);
                for (var i = 0; i < stops.Count; ++i)
                {
                    rawStopsItems[i] = stops[i].ToRaw();
                    builtStopsCount = i + 1;
                    Marshal.StructureToPtr(rawStopsItems[i], IntPtr.Add(ptrStops, i * itemSizeStops), false);
                }
            }
            Interop.native_canvas_view_set_angular_gradient(NativeHandle, rawCenter, startAngleDegrees, endAngleDegrees, ptrStops, (nuint)rawStopsItems.Length);
        }
        finally
        {
            if (rawStopsItems is not null)
            {
                for (var i = 0; i < builtStopsCount; ++i)
                    GradientStop.ReleaseRaw(ref rawStopsItems[i]);
            }
            if (ptrStops != IntPtr.Zero)
            {
                Marshal.FreeHGlobal(ptrStops);
            }
            GC.KeepAlive(this);
        }
    }

    public bool SetAntialiased(bool isAntialiased) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_canvas_view_set_antialiased(__h, isAntialiased));

    public bool IsAntialiased => Interop.WithHandle(this, NativeHandle, __h => Interop.native_canvas_view_is_antialiased(__h));

    public void ClearDrawing() => Interop.WithHandle(this, NativeHandle, __h => Interop.native_canvas_view_clear_drawing(__h));

}

