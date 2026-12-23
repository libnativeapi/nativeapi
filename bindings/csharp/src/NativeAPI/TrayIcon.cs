// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#nullable enable

using System;
using System.Collections.Generic;
using System.Runtime.InteropServices;
using System.Threading;
using CNativeAPI;

namespace NativeAPI;

public enum ContextMenuTrigger
{
    None = 0,
    Clicked = 1,
    RightClicked = 2,
    DoubleClicked = 3,
}

public enum TrayIconPosition
{
    Left = 0,
    Right = 1,
}

/// <summary>One TrayIconEvent, in its concrete form.</summary>
public abstract record TrayIconEvent
{
    private TrayIconEvent() { }

    public sealed record Clicked(uint TrayIconId) : TrayIconEvent;
    public sealed record RightClicked(uint TrayIconId) : TrayIconEvent;
    public sealed record DoubleClicked(uint TrayIconId) : TrayIconEvent;

    internal static TrayIconEvent? FromRaw(in native_tray_icon_event_t raw)
    {
        switch (raw.type)
        {
            case 0: return new Clicked(raw.data.clicked.tray_icon_id);
            case 1: return new RightClicked(raw.data.right_clicked.tray_icon_id);
            case 2: return new DoubleClicked(raw.data.double_clicked.tray_icon_id);
            default: return null;
        }
    }
}

/// <summary>Owned handle to a native TrayIcon.</summary>
public sealed partial class TrayIcon : IDisposable
{
    private ulong _nativeHandle;
    public ulong NativeHandle => Volatile.Read(ref _nativeHandle);
    private readonly bool _ownsHandle;

    public TrayIcon(ulong nativeHandle, bool ownsHandle = true)
    {
        _nativeHandle = nativeHandle;
        _ownsHandle = ownsHandle;
        if (!ownsHandle)
        {
            GC.SuppressFinalize(this);
        }
    }

    ~TrayIcon() => ReleaseHandle(finalizing: true);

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
                Interop.native_tray_icon_free(handle);
            }
        }
    }

    /// <summary>Creates a new TrayIcon; returns null if the native side failed.</summary>
    public static TrayIcon? Create()
    {
        var handle = Interop.native_tray_icon_create();
        return handle == 0 ? null : new TrayIcon(handle);
    }

    /// <summary>Creates a new TrayIcon; returns null if the native side failed.</summary>
    public static TrayIcon? CreateWithIdentifier(string identifier)
    {
        var handle = Interop.native_tray_icon_create_with_identifier(identifier);
        return handle == 0 ? null : new TrayIcon(handle);
    }

    /// <summary>Creates a new TrayIcon; returns null if the native side failed.</summary>
    public static TrayIcon? CreateWithTray(IntPtr tray)
    {
        var handle = Interop.native_tray_icon_create_with_tray(tray);
        return handle == 0 ? null : new TrayIcon(handle);
    }

    public uint GetId()
    {
        try
        {
            var rawResult = Interop.native_tray_icon_get_id(NativeHandle);
            return rawResult;
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public string? Identifier
    {
        get
        {
            try
            {
                var rawResult = Interop.native_tray_icon_get_identifier(NativeHandle);
                return Interop.ConsumeString(rawResult);
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public void SetIcon(Image? image)
    {
        try
        {
            Interop.native_tray_icon_set_icon(NativeHandle, image?.NativeHandle ?? 0);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public Image? Icon
    {
        get
        {
            try
            {
                var rawResult = Interop.native_tray_icon_get_icon(NativeHandle);
                return rawResult == 0 ? null : new Image(rawResult);
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public void SetIconTemplate(bool isIconTemplate)
    {
        try
        {
            Interop.native_tray_icon_set_icon_template(NativeHandle, isIconTemplate);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public bool IsIconTemplate
    {
        get
        {
            try
            {
                var rawResult = Interop.native_tray_icon_is_icon_template(NativeHandle);
                return rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public void SetIconSize(Size size)
    {
        try
        {
            var rawSize = size.ToRaw();
            Interop.native_tray_icon_set_icon_size(NativeHandle, rawSize);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public Size IconSize
    {
        get
        {
            try
            {
                var rawResult = Interop.native_tray_icon_get_icon_size(NativeHandle);
                return Size.FromRaw(in rawResult);
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public void SetIconPosition(TrayIconPosition position)
    {
        try
        {
            Interop.native_tray_icon_set_icon_position(NativeHandle, (int)position);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public TrayIconPosition IconPosition
    {
        get
        {
            try
            {
                var rawResult = Interop.native_tray_icon_get_icon_position(NativeHandle);
                return (TrayIconPosition)rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public void SetTitle(string? title)
    {
        try
        {
            Interop.native_tray_icon_set_title(NativeHandle, title);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public string? GetTitle()
    {
        try
        {
            var rawResult = Interop.native_tray_icon_get_title(NativeHandle);
            return Interop.ConsumeString(rawResult);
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
            Interop.native_tray_icon_set_tooltip(NativeHandle, tooltip);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public string? GetTooltip()
    {
        try
        {
            var rawResult = Interop.native_tray_icon_get_tooltip(NativeHandle);
            return Interop.ConsumeString(rawResult);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public void SetContentView(View? view)
    {
        try
        {
            Interop.native_tray_icon_set_content_view(NativeHandle, view?.NativeHandle ?? 0);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public View? ContentView
    {
        get
        {
            try
            {
                var rawResult = Interop.native_tray_icon_get_content_view(NativeHandle);
                return rawResult == 0 ? null : new View(rawResult);
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public void SetContextMenu(Menu? menu)
    {
        try
        {
            Interop.native_tray_icon_set_context_menu(NativeHandle, menu?.NativeHandle ?? 0);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public Menu? GetContextMenu()
    {
        try
        {
            var rawResult = Interop.native_tray_icon_get_context_menu(NativeHandle);
            return rawResult == 0 ? null : new Menu(rawResult);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public void SetContextMenuTrigger(ContextMenuTrigger trigger)
    {
        try
        {
            Interop.native_tray_icon_set_context_menu_trigger(NativeHandle, (int)trigger);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public ContextMenuTrigger GetContextMenuTrigger()
    {
        try
        {
            var rawResult = Interop.native_tray_icon_get_context_menu_trigger(NativeHandle);
            return (ContextMenuTrigger)rawResult;
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public Rectangle GetBounds()
    {
        try
        {
            var rawResult = Interop.native_tray_icon_get_bounds(NativeHandle);
            return Rectangle.FromRaw(in rawResult);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public bool SetVisible(bool visible)
    {
        try
        {
            var rawResult = Interop.native_tray_icon_set_visible(NativeHandle, visible);
            return rawResult;
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public bool IsVisible()
    {
        try
        {
            var rawResult = Interop.native_tray_icon_is_visible(NativeHandle);
            return rawResult;
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public bool OpenContextMenu()
    {
        try
        {
            var rawResult = Interop.native_tray_icon_open_context_menu(NativeHandle);
            return rawResult;
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public bool CloseContextMenu()
    {
        try
        {
            var rawResult = Interop.native_tray_icon_close_context_menu(NativeHandle);
            return rawResult;
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    /// <summary>Platform-specific native object behind this handle.</summary>
    public IntPtr NativeObject
    {
        get
        {
            try
            {
                return Interop.native_tray_icon_get_native_object(NativeHandle);
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    /// <summary>Registers <paramref name="callback"/> for every TrayIconEvent this TrayIcon emits.</summary>
    /// <remarks>
    /// The delegate is kept alive until the listener is removed or its emitter
    /// destroyed; the core releases it then.
    /// </remarks>
    public ulong AddListener(Action<TrayIconEvent> callback)
    {
        TrayIconEventNativeCallback native = (evt, userData) =>
        {
            try
            {
                if (evt == IntPtr.Zero)
                {
                    return;
                }
                var value = TrayIconEvent.FromRaw(Marshal.PtrToStructure<native_tray_icon_event_t>(evt));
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
            return Interop.native_tray_icon_add_listener(NativeHandle, native, CallbackKeeper.Hold(native), CallbackKeeper.Release);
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
            return Interop.native_tray_icon_remove_listener(NativeHandle, listenerId);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

}

