// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#nullable enable

using System;
using System.Collections.Generic;
using System.Runtime.InteropServices;
using System.Threading;
using CNativeAPI;

namespace NativeAPI;

public enum MenuItemRole
{
    None = 0,
    About = 1,
    Services = 2,
    Hide = 3,
    HideOthers = 4,
    ShowAll = 5,
    Quit = 6,
    Undo = 7,
    Redo = 8,
    Cut = 9,
    Copy = 10,
    Paste = 11,
    PasteAndMatchStyle = 12,
    Delete = 13,
    SelectAll = 14,
    Find = 15,
    FindNext = 16,
    FindPrevious = 17,
    UseSelectionForFind = 18,
    Spelling = 19,
    CheckSpelling = 20,
    CheckSpellingWhileTyping = 21,
    CloseWindow = 22,
    Minimize = 23,
    Zoom = 24,
    ToggleFullScreen = 25,
    BringAllToFront = 26,
    Windows = 27,
    Help = 28,
}

public enum MenuBackend
{
    Native = 0,
    WinUi3 = 1,
}

public enum MenuItemType
{
    Normal = 0,
    Checkbox = 1,
    Radio = 2,
    Separator = 3,
    Submenu = 4,
}

public enum MenuItemState
{
    Unchecked = 0,
    Checked = 1,
    Mixed = 2,
}

/// <summary>One MenuEvent, in its concrete form.</summary>
public abstract record MenuEvent
{
    private MenuEvent() { }

    public sealed record Opened(uint MenuId) : MenuEvent;
    public sealed record Closed(uint MenuId) : MenuEvent;
    public sealed record ItemClicked(uint ItemId) : MenuEvent;
    public sealed record ItemSubmenuOpened(uint ItemId) : MenuEvent;
    public sealed record ItemSubmenuClosed(uint ItemId) : MenuEvent;
    public sealed record ItemValidating(uint ItemId) : MenuEvent;

    internal static MenuEvent? FromRaw(in native_menu_event_t raw)
    {
        switch (raw.type)
        {
            case 0: return new Opened(raw.data.opened.menu_id);
            case 1: return new Closed(raw.data.closed.menu_id);
            case 2: return new ItemClicked(raw.data.item_clicked.item_id);
            case 3: return new ItemSubmenuOpened(raw.data.item_submenu_opened.item_id);
            case 4: return new ItemSubmenuClosed(raw.data.item_submenu_closed.item_id);
            case 5: return new ItemValidating(raw.data.item_validating.item_id);
            default: return null;
        }
    }
}

/// <summary>Owned handle to a native MenuItem.</summary>
public sealed partial class MenuItem : IDisposable
{
    private ulong _nativeHandle;
    public ulong NativeHandle => Volatile.Read(ref _nativeHandle);
    private readonly bool _ownsHandle;

    public MenuItem(ulong nativeHandle, bool ownsHandle = true)
    {
        _nativeHandle = nativeHandle;
        _ownsHandle = ownsHandle;
        if (!ownsHandle)
        {
            GC.SuppressFinalize(this);
        }
    }

    ~MenuItem() => ReleaseHandle(finalizing: true);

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
                Interop.native_menu_item_free(handle);
            }
        }
    }

    /// <summary>Creates a new MenuItem; returns null if the native side failed.</summary>
    public static MenuItem? CreateWithLabelAndType(string label, MenuItemType type)
    {
        var handle = Interop.native_menu_item_create_with_label_and_type(label, (int)type);
        return handle == 0 ? null : new MenuItem(handle);
    }

    /// <summary>Creates a new MenuItem; returns null if the native side failed.</summary>
    public static MenuItem? CreateWithNativeItem(IntPtr nativeItem)
    {
        var handle = Interop.native_menu_item_create_with_native_item(nativeItem);
        return handle == 0 ? null : new MenuItem(handle);
    }

    public uint Id
    {
        get
        {
            try
            {
                var rawResult = Interop.native_menu_item_get_id(NativeHandle);
                return rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public MenuItemType Type
    {
        get
        {
            try
            {
                var rawResult = Interop.native_menu_item_get_type(NativeHandle);
                return (MenuItemType)rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public void SetLabel(string? label)
    {
        try
        {
            Interop.native_menu_item_set_label(NativeHandle, label);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public string? Label
    {
        get
        {
            try
            {
                var rawResult = Interop.native_menu_item_get_label(NativeHandle);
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
            Interop.native_menu_item_set_icon(NativeHandle, image?.NativeHandle ?? 0);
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
                var rawResult = Interop.native_menu_item_get_icon(NativeHandle);
                return rawResult == 0 ? null : new Image(rawResult);
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public void SetTooltip(string? tooltip)
    {
        try
        {
            Interop.native_menu_item_set_tooltip(NativeHandle, tooltip);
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
                var rawResult = Interop.native_menu_item_get_tooltip(NativeHandle);
                return Interop.ConsumeString(rawResult);
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public void SetAccelerator(KeyboardAccelerator? accelerator)
    {
        var ptrAccelerator = IntPtr.Zero;
        try
        {
            if (accelerator is { } valueAccelerator)
            {
                var rawAccelerator = valueAccelerator.ToRaw();
                ptrAccelerator = Marshal.AllocHGlobal(Marshal.SizeOf<native_keyboard_accelerator_t>());
                Marshal.StructureToPtr(rawAccelerator, ptrAccelerator, false);
            }
            Interop.native_menu_item_set_accelerator(NativeHandle, ptrAccelerator);
        }
        finally
        {
            if (ptrAccelerator != IntPtr.Zero)
            {
                var ownedAccelerator = Marshal.PtrToStructure<native_keyboard_accelerator_t>(ptrAccelerator);
                KeyboardAccelerator.ReleaseRaw(ref ownedAccelerator);
                Marshal.FreeHGlobal(ptrAccelerator);
            }
            GC.KeepAlive(this);
        }
    }

    public KeyboardAccelerator Accelerator
    {
        get
        {
            try
            {
                var rawResult = Interop.native_menu_item_get_accelerator(NativeHandle);
                var result = KeyboardAccelerator.FromRaw(in rawResult);
                Interop.native_keyboard_accelerator_free(ref rawResult);
                return result;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public void SetEnabled(bool enabled)
    {
        try
        {
            Interop.native_menu_item_set_enabled(NativeHandle, enabled);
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
                var rawResult = Interop.native_menu_item_is_enabled(NativeHandle);
                return rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public bool SetRole(MenuItemRole role)
    {
        try
        {
            var rawResult = Interop.native_menu_item_set_role(NativeHandle, (int)role);
            return rawResult;
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public MenuItemRole Role
    {
        get
        {
            try
            {
                var rawResult = Interop.native_menu_item_get_role(NativeHandle);
                return (MenuItemRole)rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public void SetState(MenuItemState state)
    {
        try
        {
            Interop.native_menu_item_set_state(NativeHandle, (int)state);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public MenuItemState State
    {
        get
        {
            try
            {
                var rawResult = Interop.native_menu_item_get_state(NativeHandle);
                return (MenuItemState)rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public void SetRadioGroup(int groupId)
    {
        try
        {
            Interop.native_menu_item_set_radio_group(NativeHandle, groupId);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public int RadioGroup
    {
        get
        {
            try
            {
                var rawResult = Interop.native_menu_item_get_radio_group(NativeHandle);
                return rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public void SetSubmenu(Menu? submenu)
    {
        try
        {
            Interop.native_menu_item_set_submenu(NativeHandle, submenu?.NativeHandle ?? 0);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public Menu? Submenu
    {
        get
        {
            try
            {
                var rawResult = Interop.native_menu_item_get_submenu(NativeHandle);
                return rawResult == 0 ? null : new Menu(rawResult);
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
                return Interop.native_menu_item_get_native_object(NativeHandle);
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    /// <summary>Registers <paramref name="callback"/> for every MenuEvent this MenuItem emits.</summary>
    /// <remarks>
    /// The delegate is kept alive until the listener is removed or its emitter
    /// destroyed; the core releases it then.
    /// </remarks>
    public ulong AddListener(Action<MenuEvent> callback)
    {
        MenuEventNativeCallback native = (evt, userData) =>
        {
            try
            {
                if (evt == IntPtr.Zero)
                {
                    return;
                }
                var value = MenuEvent.FromRaw(Marshal.PtrToStructure<native_menu_event_t>(evt));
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
            return Interop.native_menu_item_add_listener(NativeHandle, native, CallbackKeeper.Hold(native), CallbackKeeper.Release);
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
            return Interop.native_menu_item_remove_listener(NativeHandle, listenerId);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

}

/// <summary>Owned handle to a native Menu.</summary>
public sealed partial class Menu : IDisposable
{
    private ulong _nativeHandle;
    public ulong NativeHandle => Volatile.Read(ref _nativeHandle);
    private readonly bool _ownsHandle;

    public Menu(ulong nativeHandle, bool ownsHandle = true)
    {
        _nativeHandle = nativeHandle;
        _ownsHandle = ownsHandle;
        if (!ownsHandle)
        {
            GC.SuppressFinalize(this);
        }
    }

    ~Menu() => ReleaseHandle(finalizing: true);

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
                Interop.native_menu_free(handle);
            }
        }
    }

    /// <summary>Creates a new Menu; returns null if the native side failed.</summary>
    public static Menu? Create()
    {
        var handle = Interop.native_menu_create();
        return handle == 0 ? null : new Menu(handle);
    }

    /// <summary>Creates a new Menu; returns null if the native side failed.</summary>
    public static Menu? CreateWithNativeMenu(IntPtr nativeMenu)
    {
        var handle = Interop.native_menu_create_with_native_menu(nativeMenu);
        return handle == 0 ? null : new Menu(handle);
    }

    public uint Id
    {
        get
        {
            try
            {
                var rawResult = Interop.native_menu_get_id(NativeHandle);
                return rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public bool SetBackend(MenuBackend backend)
    {
        try
        {
            var rawResult = Interop.native_menu_set_backend(NativeHandle, (int)backend);
            return rawResult;
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public MenuBackend Backend
    {
        get
        {
            try
            {
                var rawResult = Interop.native_menu_get_backend(NativeHandle);
                return (MenuBackend)rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public static bool IsBackendSupported(MenuBackend backend)
    {
        var rawResult = Interop.native_menu_is_backend_supported((int)backend);
        return rawResult;
    }

    public void AddItem(MenuItem? item)
    {
        try
        {
            Interop.native_menu_add_item(NativeHandle, item?.NativeHandle ?? 0);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public void InsertItem(ulong index, MenuItem? item)
    {
        try
        {
            Interop.native_menu_insert_item(NativeHandle, new CULong(checked((nuint)index)), item?.NativeHandle ?? 0);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public bool RemoveItem(MenuItem? item)
    {
        try
        {
            var rawResult = Interop.native_menu_remove_item(NativeHandle, item?.NativeHandle ?? 0);
            return rawResult;
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public bool RemoveItemById(uint itemId)
    {
        try
        {
            var rawResult = Interop.native_menu_remove_item_by_id(NativeHandle, itemId);
            return rawResult;
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public bool RemoveItemAt(ulong index)
    {
        try
        {
            var rawResult = Interop.native_menu_remove_item_at(NativeHandle, new CULong(checked((nuint)index)));
            return rawResult;
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public void Clear()
    {
        try
        {
            Interop.native_menu_clear(NativeHandle);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public void AddSeparator()
    {
        try
        {
            Interop.native_menu_add_separator(NativeHandle);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public void InsertSeparator(ulong index)
    {
        try
        {
            Interop.native_menu_insert_separator(NativeHandle, new CULong(checked((nuint)index)));
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public ulong ItemCount
    {
        get
        {
            try
            {
                var rawResult = Interop.native_menu_get_item_count(NativeHandle);
                return (ulong)rawResult.Value;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public MenuItem? GetItemAt(ulong index)
    {
        try
        {
            var rawResult = Interop.native_menu_get_item_at(NativeHandle, new CULong(checked((nuint)index)));
            return rawResult == 0 ? null : new MenuItem(rawResult);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public MenuItem? GetItemById(uint itemId)
    {
        try
        {
            var rawResult = Interop.native_menu_get_item_by_id(NativeHandle, itemId);
            return rawResult == 0 ? null : new MenuItem(rawResult);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public MenuItem[] AllItems
    {
        get
        {
            try
            {
                var rawResult = Interop.native_menu_get_all_items(NativeHandle);
                var count = rawResult.menu_items == IntPtr.Zero ? 0 : checked((int)rawResult.count.Value);
                var items = new MenuItem[count];
                for (var i = 0; i < count; i++)
                {
                    items[i] = new MenuItem((ulong)Marshal.ReadInt64(rawResult.menu_items, i * 8));
                }
                // The handles now belong to `items`; free just the array.
                Interop.native_menu_item_list_release(ref rawResult);
                return items;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public bool Open(PositioningStrategy strategy, Placement placement)
    {
        try
        {
            var rawResult = Interop.native_menu_open(NativeHandle, strategy.NativeHandle, (int)placement);
            return rawResult;
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public bool Close()
    {
        try
        {
            var rawResult = Interop.native_menu_close(NativeHandle);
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
                return Interop.native_menu_get_native_object(NativeHandle);
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    /// <summary>Registers <paramref name="callback"/> for every MenuEvent this Menu emits.</summary>
    /// <remarks>
    /// The delegate is kept alive until the listener is removed or its emitter
    /// destroyed; the core releases it then.
    /// </remarks>
    public ulong AddListener(Action<MenuEvent> callback)
    {
        MenuEventNativeCallback native = (evt, userData) =>
        {
            try
            {
                if (evt == IntPtr.Zero)
                {
                    return;
                }
                var value = MenuEvent.FromRaw(Marshal.PtrToStructure<native_menu_event_t>(evt));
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
            return Interop.native_menu_add_listener(NativeHandle, native, CallbackKeeper.Hold(native), CallbackKeeper.Release);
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
            return Interop.native_menu_remove_listener(NativeHandle, listenerId);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

}

