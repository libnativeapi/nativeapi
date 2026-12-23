// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#nullable enable

using System;
using System.Collections.Generic;
using System.Runtime.InteropServices;
using System.Threading;
using CNativeAPI;

namespace NativeAPI;

public enum PositioningStrategyType
{
    Absolute = 0,
    CursorPosition = 1,
    Relative = 2,
}

public struct PopupLayoutResult
{
    public Rectangle Bounds;
    public Placement ResolvedEdge;
    public double ArrowOffset;
    public bool Flipped;

    public PopupLayoutResult(Rectangle bounds, Placement resolvedEdge, double arrowOffset, bool flipped)
    {
        Bounds = bounds;
        ResolvedEdge = resolvedEdge;
        ArrowOffset = arrowOffset;
        Flipped = flipped;
    }

    internal static PopupLayoutResult FromRaw(in native_popup_layout_result_t raw)
    {
        return new PopupLayoutResult(Rectangle.FromRaw(in raw.bounds), (Placement)raw.resolved_edge, raw.arrow_offset, raw.flipped != 0);
    }

    internal native_popup_layout_result_t ToRaw()
    {
        var raw = new native_popup_layout_result_t();
        raw.bounds = Bounds.ToRaw();
        raw.resolved_edge = (int)ResolvedEdge;
        raw.arrow_offset = ArrowOffset;
        raw.flipped = (byte)(Flipped ? 1 : 0);
        return raw;
    }

    internal static void ReleaseRaw(ref native_popup_layout_result_t raw)
    {
    }
}

/// <summary>Owned handle to a native PositioningStrategy.</summary>
public sealed partial class PositioningStrategy : IDisposable
{
    private ulong _nativeHandle;
    public ulong NativeHandle => Volatile.Read(ref _nativeHandle);
    private readonly bool _ownsHandle;

    public PositioningStrategy(ulong nativeHandle, bool ownsHandle = true)
    {
        _nativeHandle = nativeHandle;
        _ownsHandle = ownsHandle;
        if (!ownsHandle)
        {
            GC.SuppressFinalize(this);
        }
    }

    ~PositioningStrategy() => ReleaseHandle(finalizing: true);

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
                Interop.native_positioning_strategy_free(handle);
            }
        }
    }

    public static PositioningStrategy? Absolute(Point point)
    {
        var rawPoint = point.ToRaw();
        var rawResult = Interop.native_positioning_strategy_absolute(rawPoint);
        return rawResult == 0 ? null : new PositioningStrategy(rawResult);
    }

    public static PositioningStrategy? CursorPosition()
    {
        var rawResult = Interop.native_positioning_strategy_cursor_position();
        return rawResult == 0 ? null : new PositioningStrategy(rawResult);
    }

    public static PositioningStrategy? RelativeWithRectAndOffset(Rectangle rect, Point offset)
    {
        var rawRect = rect.ToRaw();
        var rawOffset = offset.ToRaw();
        var rawResult = Interop.native_positioning_strategy_relative_with_rect_and_offset(rawRect, rawOffset);
        return rawResult == 0 ? null : new PositioningStrategy(rawResult);
    }

    public static PositioningStrategy? RelativeWithWindowAndOffset(Window? window, Point offset)
    {
        var rawOffset = offset.ToRaw();
        var rawResult = Interop.native_positioning_strategy_relative_with_window_and_offset(window?.NativeHandle ?? 0, rawOffset);
        return rawResult == 0 ? null : new PositioningStrategy(rawResult);
    }

    public static PopupLayoutResult ComputeAnchoredPopupLayout(Rectangle anchorScreenRect, Size popupSize, Placement preferredPlacement, Rectangle workArea, double margin, double gap)
    {
        var rawAnchorScreenRect = anchorScreenRect.ToRaw();
        var rawPopupSize = popupSize.ToRaw();
        var rawWorkArea = workArea.ToRaw();
        var rawResult = Interop.native_positioning_strategy_compute_anchored_popup_layout(rawAnchorScreenRect, rawPopupSize, (int)preferredPlacement, rawWorkArea, margin, gap);
        var result = PopupLayoutResult.FromRaw(in rawResult);
        Interop.native_popup_layout_result_free(ref rawResult);
        return result;
    }

    public PositioningStrategyType Type
    {
        get
        {
            try
            {
                var rawResult = Interop.native_positioning_strategy_get_type(NativeHandle);
                return (PositioningStrategyType)rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public Point AbsolutePosition
    {
        get
        {
            try
            {
                var rawResult = Interop.native_positioning_strategy_get_absolute_position(NativeHandle);
                return Point.FromRaw(in rawResult);
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public Rectangle RelativeRectangle
    {
        get
        {
            try
            {
                var rawResult = Interop.native_positioning_strategy_get_relative_rectangle(NativeHandle);
                return Rectangle.FromRaw(in rawResult);
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public Point RelativeOffset
    {
        get
        {
            try
            {
                var rawResult = Interop.native_positioning_strategy_get_relative_offset(NativeHandle);
                return Point.FromRaw(in rawResult);
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public Window? RelativeWindow
    {
        get
        {
            try
            {
                var rawResult = Interop.native_positioning_strategy_get_relative_window(NativeHandle);
                return rawResult == 0 ? null : new Window(rawResult);
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

}

