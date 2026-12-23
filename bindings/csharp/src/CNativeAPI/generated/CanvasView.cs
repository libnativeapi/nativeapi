// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#nullable enable

using System;
using System.Collections.Generic;
using System.Runtime.InteropServices;
using System.Threading;

namespace CNativeAPI;

[StructLayout(LayoutKind.Sequential)]
public struct native_path_command_t
{
    public int op;
    public double x1;
    public double y1;
    public double x2;
    public double y2;
    public double x3;
    public double y3;
}

[StructLayout(LayoutKind.Sequential)]
public struct native_gradient_stop_t
{
    public native_color_t color;
    public double location;
}

public static partial class Interop
{
    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern ulong native_canvas_view_create();

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_canvas_view_clear_drawing(ulong self);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_canvas_view_clear_fill(ulong self);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_canvas_view_clear_stroke(ulong self);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_canvas_view_free(ulong handle);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_canvas_view_set_angular_gradient(ulong self, native_point_t center, double startAngleDegrees, double endAngleDegrees, IntPtr stops, nuint stops_count);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_canvas_view_set_fill_color(ulong self, native_color_t color);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_canvas_view_set_linear_gradient(ulong self, native_point_t start, native_point_t end, IntPtr stops, nuint stops_count);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_canvas_view_set_path(ulong self, IntPtr commands, nuint commands_count, [MarshalAs(UnmanagedType.I1)] bool evenOdd);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_canvas_view_set_radial_gradient(ulong self, native_point_t center, double startRadius, double endRadius, IntPtr stops, nuint stops_count);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_canvas_view_set_stroke(ulong self, native_color_t color, double width);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_gradient_stop_free(ref native_gradient_stop_t value);
}

