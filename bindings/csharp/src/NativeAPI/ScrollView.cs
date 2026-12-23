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
    public new static ScrollView? Create()
    {
        var handle = Interop.native_scroll_view_create();
        return handle == 0 ? null : new ScrollView(handle);
    }

    public View? ContentView
    {
        get
        {
            try
            {
                var rawResult = Interop.native_scroll_view_get_content_view(NativeHandle);
                return rawResult == 0 ? null : new View(rawResult);
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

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

    public Size ContentSize
    {
        get
        {
            try
            {
                var rawResult = Interop.native_scroll_view_get_content_size(NativeHandle);
                return Size.FromRaw(in rawResult);
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public void SetScrollAxes(bool horizontal, bool vertical)
    {
        try
        {
            Interop.native_scroll_view_set_scroll_axes(NativeHandle, horizontal, vertical);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public bool IsHorizontalScrollEnabled
    {
        get
        {
            try
            {
                var rawResult = Interop.native_scroll_view_is_horizontal_scroll_enabled(NativeHandle);
                return rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public bool IsVerticalScrollEnabled
    {
        get
        {
            try
            {
                var rawResult = Interop.native_scroll_view_is_vertical_scroll_enabled(NativeHandle);
                return rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public void SetShowsScrollIndicators(bool show)
    {
        try
        {
            Interop.native_scroll_view_set_shows_scroll_indicators(NativeHandle, show);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public bool ShowsScrollIndicators
    {
        get
        {
            try
            {
                var rawResult = Interop.native_scroll_view_get_shows_scroll_indicators(NativeHandle);
                return rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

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

    public Point ScrollOffset
    {
        get
        {
            try
            {
                var rawResult = Interop.native_scroll_view_get_scroll_offset(NativeHandle);
                return Point.FromRaw(in rawResult);
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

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

