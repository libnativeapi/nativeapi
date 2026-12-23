// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#nullable enable

using System;
using System.Collections.Generic;
using System.Runtime.InteropServices;
using System.Threading;
using CNativeAPI;

namespace NativeAPI;

/// <summary>Owned handle to a native ScrollView.</summary>
public partial class ScrollView : View
{
    public ScrollView(ulong nativeHandle, bool ownsHandle = true) : base(nativeHandle, ownsHandle) { }

    /// <summary>Creates a new ScrollView; returns null if the native side failed.</summary>
    public new static ScrollView? Create() => Interop.WrapOwned(Interop.native_scroll_view_create(), static __h => new ScrollView(__h));

    public View? ContentView => Interop.WithHandle(this, NativeHandle, __h => Interop.WrapOwned(Interop.native_scroll_view_get_content_view(__h), static __h => new View(__h)));

    public void SetContentSize(Size size)
    {
        try
        {
            var rawSize = size.ToRaw();
            Interop.native_scroll_view_set_content_size(NativeHandle, rawSize);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public Size ContentSize => Interop.WithHandle(this, NativeHandle, __h => Size.FromRaw(Interop.native_scroll_view_get_content_size(__h)));

    public void SetScrollAxes(bool horizontal, bool vertical) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_scroll_view_set_scroll_axes(__h, horizontal, vertical));

    public bool IsHorizontalScrollEnabled => Interop.WithHandle(this, NativeHandle, __h => Interop.native_scroll_view_is_horizontal_scroll_enabled(__h));

    public bool IsVerticalScrollEnabled => Interop.WithHandle(this, NativeHandle, __h => Interop.native_scroll_view_is_vertical_scroll_enabled(__h));

    public void SetShowsScrollIndicators(bool show) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_scroll_view_set_shows_scroll_indicators(__h, show));

    public bool ShowsScrollIndicators => Interop.WithHandle(this, NativeHandle, __h => Interop.native_scroll_view_get_shows_scroll_indicators(__h));

    public void SetScrollOffset(Point offset, bool animated)
    {
        try
        {
            var rawOffset = offset.ToRaw();
            Interop.native_scroll_view_set_scroll_offset(NativeHandle, rawOffset, animated);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public Point ScrollOffset => Interop.WithHandle(this, NativeHandle, __h => Point.FromRaw(Interop.native_scroll_view_get_scroll_offset(__h)));

    public void SetScrolledHandler(Action<double, double>? handler)
    {
        try
        {
            ScrollViewSetScrolledHandlerHandlerNativeCallback? nativeHandler = null;
            if (handler is { } bodyHandler)
            {
                nativeHandler = (arg0, arg1, userData) => { try { bodyHandler(arg0, arg1); } catch (Exception) { } };
            }
            Interop.native_scroll_view_set_scrolled_handler(NativeHandle, nativeHandler, CallbackKeeper.Hold(nativeHandler), CallbackKeeper.Release);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

}

