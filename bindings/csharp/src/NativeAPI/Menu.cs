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
    FindAndReplace = 29,
    JumpToSelection = 30,
    CheckGrammarWithSpelling = 31,
    CorrectSpellingAutomatically = 32,
    ShowSubstitutions = 33,
    SmartCopyPaste = 34,
    SmartQuotes = 35,
    SmartDashes = 36,
    SmartLinks = 37,
    DataDetectors = 38,
    TextReplacement = 39,
    Uppercase = 40,
    Lowercase = 41,
    Capitalize = 42,
    StartSpeaking = 43,
    StopSpeaking = 44,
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
    public MenuItem(ulong nativeHandle, bool ownsHandle = true) { _nativeHandle = nativeHandle; _ownsHandle = ownsHandle; if (!ownsHandle) GC.SuppressFinalize(this); }
    ~MenuItem() => Interop.ReleaseHandle(ref _nativeHandle, _ownsHandle, true, Interop.native_menu_item_free);
    public void Dispose() { Interop.ReleaseHandle(ref _nativeHandle, _ownsHandle, false, Interop.native_menu_item_free); GC.SuppressFinalize(this); }

    /// <summary>Creates a new MenuItem; returns null if the native side failed.</summary>
    public static MenuItem? CreateWithLabelAndType(string label, MenuItemType type) => Interop.WrapOwned(Interop.native_menu_item_create_with_label_and_type(label, (int)type), static __h => new MenuItem(__h));

    /// <summary>Creates a new MenuItem; returns null if the native side failed.</summary>
    public static MenuItem? CreateWithNativeItem(IntPtr nativeItem) => Interop.WrapOwned(Interop.native_menu_item_create_with_native_item(nativeItem), static __h => new MenuItem(__h));

    public uint Id => Interop.WithHandle(this, NativeHandle, __h => Interop.native_menu_item_get_id(__h));

    public MenuItemType Type => Interop.WithHandle(this, NativeHandle, __h => (MenuItemType)Interop.native_menu_item_get_type(__h));

    public void SetLabel(string? label) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_menu_item_set_label(__h, label));

    public string? Label => Interop.WithHandle(this, NativeHandle, __h => Interop.ConsumeString(Interop.native_menu_item_get_label(__h)));

    public void SetIcon(Image? image) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_menu_item_set_icon(__h, image?.NativeHandle ?? 0));

    public Image? Icon => Interop.WithHandle(this, NativeHandle, __h => Interop.WrapOwned(Interop.native_menu_item_get_icon(__h), static __h => new Image(__h)));

    public void SetTooltip(string? tooltip) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_menu_item_set_tooltip(__h, tooltip));

    public string? Tooltip => Interop.WithHandle(this, NativeHandle, __h => Interop.ConsumeString(Interop.native_menu_item_get_tooltip(__h)));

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

    public void SetEnabled(bool enabled) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_menu_item_set_enabled(__h, enabled));

    public bool IsEnabled => Interop.WithHandle(this, NativeHandle, __h => Interop.native_menu_item_is_enabled(__h));

    public bool SetRole(MenuItemRole role) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_menu_item_set_role(__h, (int)role));

    public MenuItemRole Role => Interop.WithHandle(this, NativeHandle, __h => (MenuItemRole)Interop.native_menu_item_get_role(__h));

    public void SetState(MenuItemState state) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_menu_item_set_state(__h, (int)state));

    public MenuItemState State => Interop.WithHandle(this, NativeHandle, __h => (MenuItemState)Interop.native_menu_item_get_state(__h));

    public void SetRadioGroup(int groupId) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_menu_item_set_radio_group(__h, groupId));

    public int RadioGroup => Interop.WithHandle(this, NativeHandle, __h => Interop.native_menu_item_get_radio_group(__h));

    public void SetSubmenu(Menu? submenu) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_menu_item_set_submenu(__h, submenu?.NativeHandle ?? 0));

    public Menu? Submenu => Interop.WithHandle(this, NativeHandle, __h => Interop.WrapOwned(Interop.native_menu_item_get_submenu(__h), static __h => new Menu(__h)));

    /// <summary>Platform-specific native object behind this handle.</summary>
    public IntPtr NativeObject => Interop.WithHandle(this, NativeHandle, Interop.native_menu_item_get_native_object);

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
    public Menu(ulong nativeHandle, bool ownsHandle = true) { _nativeHandle = nativeHandle; _ownsHandle = ownsHandle; if (!ownsHandle) GC.SuppressFinalize(this); }
    ~Menu() => Interop.ReleaseHandle(ref _nativeHandle, _ownsHandle, true, Interop.native_menu_free);
    public void Dispose() { Interop.ReleaseHandle(ref _nativeHandle, _ownsHandle, false, Interop.native_menu_free); GC.SuppressFinalize(this); }

    /// <summary>Creates a new Menu; returns null if the native side failed.</summary>
    public static Menu? Create() => Interop.WrapOwned(Interop.native_menu_create(), static __h => new Menu(__h));

    /// <summary>Creates a new Menu; returns null if the native side failed.</summary>
    public static Menu? CreateWithNativeMenu(IntPtr nativeMenu) => Interop.WrapOwned(Interop.native_menu_create_with_native_menu(nativeMenu), static __h => new Menu(__h));

    public uint Id => Interop.WithHandle(this, NativeHandle, __h => Interop.native_menu_get_id(__h));

    public bool SetBackend(MenuBackend backend) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_menu_set_backend(__h, (int)backend));

    public MenuBackend Backend => Interop.WithHandle(this, NativeHandle, __h => (MenuBackend)Interop.native_menu_get_backend(__h));

    public static bool IsBackendSupported(MenuBackend backend) => Interop.native_menu_is_backend_supported((int)backend);

    public void AddItem(MenuItem? item) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_menu_add_item(__h, item?.NativeHandle ?? 0));

    public void InsertItem(ulong index, MenuItem? item) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_menu_insert_item(__h, new CULong(checked((nuint)index)), item?.NativeHandle ?? 0));

    public bool RemoveItem(MenuItem? item) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_menu_remove_item(__h, item?.NativeHandle ?? 0));

    public bool RemoveItemById(uint itemId) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_menu_remove_item_by_id(__h, itemId));

    public bool RemoveItemAt(ulong index) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_menu_remove_item_at(__h, new CULong(checked((nuint)index))));

    public void Clear() => Interop.WithHandle(this, NativeHandle, __h => Interop.native_menu_clear(__h));

    public void AddSeparator() => Interop.WithHandle(this, NativeHandle, __h => Interop.native_menu_add_separator(__h));

    public void InsertSeparator(ulong index) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_menu_insert_separator(__h, new CULong(checked((nuint)index))));

    public ulong ItemCount => Interop.WithHandle(this, NativeHandle, __h => (ulong)Interop.native_menu_get_item_count(__h).Value);

    public MenuItem? GetItemAt(ulong index) => Interop.WithHandle(this, NativeHandle, __h => Interop.WrapOwned(Interop.native_menu_get_item_at(__h, new CULong(checked((nuint)index))), static __h => new MenuItem(__h)));

    public MenuItem? GetItemById(uint itemId) => Interop.WithHandle(this, NativeHandle, __h => Interop.WrapOwned(Interop.native_menu_get_item_by_id(__h, itemId), static __h => new MenuItem(__h)));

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

    public bool Open(PositioningStrategy strategy, Placement placement) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_menu_open(__h, strategy.NativeHandle, (int)placement));

    public bool Close() => Interop.WithHandle(this, NativeHandle, __h => Interop.native_menu_close(__h));

    /// <summary>Platform-specific native object behind this handle.</summary>
    public IntPtr NativeObject => Interop.WithHandle(this, NativeHandle, Interop.native_menu_get_native_object);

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

