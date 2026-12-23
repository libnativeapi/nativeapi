// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#nullable enable

using System;
using System.Collections.Generic;
using System.Runtime.InteropServices;
using System.Threading;
using CNativeAPI;

namespace NativeAPI;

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

/// <summary>Owned handle to a native CanvasView.</summary>
public partial class CanvasView : View
{
    public CanvasView(ulong nativeHandle, bool ownsHandle = true) : base(nativeHandle, ownsHandle) { }

    /// <summary>Creates a new CanvasView; returns null if the native side failed.</summary>
    public new static CanvasView? Create()
    {
        var handle = Interop.native_canvas_view_create();
        return handle == 0 ? null : new CanvasView(handle);
    }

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

    public void ClearFill()
    {
        try
        {
            Interop.native_canvas_view_clear_fill(NativeHandle);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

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

    public void ClearStroke()
    {
        try
        {
            Interop.native_canvas_view_clear_stroke(NativeHandle);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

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

    public void ClearDrawing()
    {
        try
        {
            Interop.native_canvas_view_clear_drawing(NativeHandle);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

}

