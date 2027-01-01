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
    public TrayIcon(ulong nativeHandle, bool ownsHandle = true) { _nativeHandle = nativeHandle; _ownsHandle = ownsHandle; if (!ownsHandle) GC.SuppressFinalize(this); }
    ~TrayIcon() => Interop.ReleaseHandle(ref _nativeHandle, _ownsHandle, true, Interop.native_tray_icon_free);
    public void Dispose() { Interop.ReleaseHandle(ref _nativeHandle, _ownsHandle, false, Interop.native_tray_icon_free); GC.SuppressFinalize(this); }

    /// <summary>Creates a new TrayIcon; returns null if the native side failed.</summary>
    public static TrayIcon? Create() => Interop.WrapOwned(Interop.native_tray_icon_create(), static __h => new TrayIcon(__h));

    /// <summary>Creates a new TrayIcon; returns null if the native side failed.</summary>
    public static TrayIcon? CreateWithIdentifier(string identifier) => Interop.WrapOwned(Interop.native_tray_icon_create_with_identifier(identifier), static __h => new TrayIcon(__h));

    /// <summary>Creates a new TrayIcon; returns null if the native side failed.</summary>
    public static TrayIcon? CreateWithTray(IntPtr tray) => Interop.WrapOwned(Interop.native_tray_icon_create_with_tray(tray), static __h => new TrayIcon(__h));

    public uint GetId() => Interop.WithHandle(this, NativeHandle, __h => Interop.native_tray_icon_get_id(__h));

    public string? Identifier => Interop.WithHandle(this, NativeHandle, __h => Interop.ConsumeString(Interop.native_tray_icon_get_identifier(__h)));

    public void SetIcon(Image? image) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_tray_icon_set_icon(__h, image?.NativeHandle ?? 0));

    public Image? Icon => Interop.WithHandle(this, NativeHandle, __h => Interop.WrapOwned(Interop.native_tray_icon_get_icon(__h), static __h => new Image(__h)));

    public void SetIconTemplate(bool isIconTemplate) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_tray_icon_set_icon_template(__h, isIconTemplate));

    public bool IsIconTemplate => Interop.WithHandle(this, NativeHandle, __h => Interop.native_tray_icon_is_icon_template(__h));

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

    public Size IconSize => Interop.WithHandle(this, NativeHandle, __h => Size.FromRaw(Interop.native_tray_icon_get_icon_size(__h)));

    public void SetIconPosition(TrayIconPosition position) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_tray_icon_set_icon_position(__h, (int)position));

    public TrayIconPosition IconPosition => Interop.WithHandle(this, NativeHandle, __h => (TrayIconPosition)Interop.native_tray_icon_get_icon_position(__h));

    public void SetTitle(string? title) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_tray_icon_set_title(__h, title));

    public string? GetTitle() => Interop.WithHandle(this, NativeHandle, __h => Interop.ConsumeString(Interop.native_tray_icon_get_title(__h)));

    public void SetTooltip(string? tooltip) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_tray_icon_set_tooltip(__h, tooltip));

    public string? GetTooltip() => Interop.WithHandle(this, NativeHandle, __h => Interop.ConsumeString(Interop.native_tray_icon_get_tooltip(__h)));

    public void SetContentView(View? view) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_tray_icon_set_content_view(__h, view?.NativeHandle ?? 0));

    public View? ContentView => Interop.WithHandle(this, NativeHandle, __h => Interop.WrapOwned(Interop.native_tray_icon_get_content_view(__h), static __h => new View(__h)));

    public void SetContextMenu(Menu? menu) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_tray_icon_set_context_menu(__h, menu?.NativeHandle ?? 0));

    public Menu? GetContextMenu() => Interop.WithHandle(this, NativeHandle, __h => Interop.WrapOwned(Interop.native_tray_icon_get_context_menu(__h), static __h => new Menu(__h)));

    public void SetContextMenuTrigger(ContextMenuTrigger trigger) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_tray_icon_set_context_menu_trigger(__h, (int)trigger));

    public ContextMenuTrigger GetContextMenuTrigger() => Interop.WithHandle(this, NativeHandle, __h => (ContextMenuTrigger)Interop.native_tray_icon_get_context_menu_trigger(__h));

    public void ConfigurePlatformDefaults() => Interop.WithHandle(this, NativeHandle, __h => Interop.native_tray_icon_configure_platform_defaults(__h));

    public Rectangle GetBounds() => Interop.WithHandle(this, NativeHandle, __h => Rectangle.FromRaw(Interop.native_tray_icon_get_bounds(__h)));

    public bool SetVisible(bool visible) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_tray_icon_set_visible(__h, visible));

    public bool IsVisible() => Interop.WithHandle(this, NativeHandle, __h => Interop.native_tray_icon_is_visible(__h));

    public bool OpenContextMenu() => Interop.WithHandle(this, NativeHandle, __h => Interop.native_tray_icon_open_context_menu(__h));

    public bool CloseContextMenu() => Interop.WithHandle(this, NativeHandle, __h => Interop.native_tray_icon_close_context_menu(__h));

    /// <summary>Platform-specific native object behind this handle.</summary>
    public IntPtr NativeObject => Interop.WithHandle(this, NativeHandle, Interop.native_tray_icon_get_native_object);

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

