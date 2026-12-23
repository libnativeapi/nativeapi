// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#nullable enable

using System;
using System.Collections.Generic;
using System.Runtime.InteropServices;
using System.Threading;
using CNativeAPI;

namespace NativeAPI;

public enum SeparatorOrientation
{
    Horizontal = 0,
    Vertical = 1,
}

/// <summary>Owned handle to a native Toggle.</summary>
public partial class Toggle : View
{
    public Toggle(ulong nativeHandle, bool ownsHandle = true) : base(nativeHandle, ownsHandle) { }

    /// <summary>Creates a new Toggle; returns null if the native side failed.</summary>
    public static Toggle? Create(bool isChecked) => Interop.WrapOwned(Interop.native_toggle_create(isChecked), static __h => new Toggle(__h));

    public void SetChecked(bool isChecked) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_toggle_set_checked(__h, isChecked));

    public bool IsChecked => Interop.WithHandle(this, NativeHandle, __h => Interop.native_toggle_is_checked(__h));

    public void SetChangedHandler(Action<bool>? handler)
    {
        try
        {
            ToggleSetChangedHandlerHandlerNativeCallback? nativeHandler = null;
            if (handler is { } bodyHandler)
            {
                nativeHandler = (arg0, userData) => { try { bodyHandler(arg0); } catch (Exception) { } };
            }
            Interop.native_toggle_set_changed_handler(NativeHandle, nativeHandler, CallbackKeeper.Hold(nativeHandler), CallbackKeeper.Release);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

}

/// <summary>Owned handle to a native Checkbox.</summary>
public partial class Checkbox : View
{
    public Checkbox(ulong nativeHandle, bool ownsHandle = true) : base(nativeHandle, ownsHandle) { }

    /// <summary>Creates a new Checkbox; returns null if the native side failed.</summary>
    public static Checkbox? Create(string text, bool isChecked) => Interop.WrapOwned(Interop.native_checkbox_create(text, isChecked), static __h => new Checkbox(__h));

    public void SetText(string text) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_checkbox_set_text(__h, text));

    public string? Text => Interop.WithHandle(this, NativeHandle, __h => Interop.ConsumeString(Interop.native_checkbox_get_text(__h)));

    public void SetChecked(bool isChecked) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_checkbox_set_checked(__h, isChecked));

    public bool IsChecked => Interop.WithHandle(this, NativeHandle, __h => Interop.native_checkbox_is_checked(__h));

    public void SetChangedHandler(Action<bool>? handler)
    {
        try
        {
            CheckboxSetChangedHandlerHandlerNativeCallback? nativeHandler = null;
            if (handler is { } bodyHandler)
            {
                nativeHandler = (arg0, userData) => { try { bodyHandler(arg0); } catch (Exception) { } };
            }
            Interop.native_checkbox_set_changed_handler(NativeHandle, nativeHandler, CallbackKeeper.Hold(nativeHandler), CallbackKeeper.Release);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

}

/// <summary>Owned handle to a native Slider.</summary>
public partial class Slider : View
{
    public Slider(ulong nativeHandle, bool ownsHandle = true) : base(nativeHandle, ownsHandle) { }

    /// <summary>Creates a new Slider; returns null if the native side failed.</summary>
    public static Slider? Create(double minValue, double maxValue, double value) => Interop.WrapOwned(Interop.native_slider_create(minValue, maxValue, value), static __h => new Slider(__h));

    public void SetValue(double value) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_slider_set_value(__h, value));

    public double Value => Interop.WithHandle(this, NativeHandle, __h => Interop.native_slider_get_value(__h));

    public void SetRange(double minValue, double maxValue) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_slider_set_range(__h, minValue, maxValue));

    public double MinimumValue => Interop.WithHandle(this, NativeHandle, __h => Interop.native_slider_get_minimum_value(__h));

    public double MaximumValue => Interop.WithHandle(this, NativeHandle, __h => Interop.native_slider_get_maximum_value(__h));

    public void SetStep(double step) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_slider_set_step(__h, step));

    public double Step => Interop.WithHandle(this, NativeHandle, __h => Interop.native_slider_get_step(__h));

    public void SetValueChangedHandler(Action<double>? handler)
    {
        try
        {
            SliderSetValueChangedHandlerHandlerNativeCallback? nativeHandler = null;
            if (handler is { } bodyHandler)
            {
                nativeHandler = (arg0, userData) => { try { bodyHandler(arg0); } catch (Exception) { } };
            }
            Interop.native_slider_set_value_changed_handler(NativeHandle, nativeHandler, CallbackKeeper.Hold(nativeHandler), CallbackKeeper.Release);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

}

/// <summary>Owned handle to a native Picker.</summary>
public partial class Picker : View
{
    public Picker(ulong nativeHandle, bool ownsHandle = true) : base(nativeHandle, ownsHandle) { }

    /// <summary>Creates a new Picker; returns null if the native side failed.</summary>
    public new static Picker? Create() => Interop.WrapOwned(Interop.native_picker_create(), static __h => new Picker(__h));

    public void SetItems(IReadOnlyList<string> items)
    {
        IntPtr[]? itemsItems = null;
        var blockItems = IntPtr.Zero;
        try
        {
            itemsItems = Interop.AllocUtf8Array(items);
            blockItems = Interop.AllocPointerArray(itemsItems);
            var listItems = new native_string_list_t { items = blockItems, count = new CLong(itemsItems.Length) };
            Interop.native_picker_set_items(NativeHandle, listItems);
        }
        finally
        {
            if (itemsItems is not null) Interop.FreeUtf8Array(itemsItems);
            if (blockItems != IntPtr.Zero) Marshal.FreeHGlobal(blockItems);
            GC.KeepAlive(this);
        }
    }

    public string[] Items
    {
        get
        {
            try
            {
                var rawResult = Interop.native_picker_get_items(NativeHandle);
                return Interop.ConsumeStringList(ref rawResult);
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public void SetSelectedIndex(int index) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_picker_set_selected_index(__h, index));

    public int SelectedIndex => Interop.WithHandle(this, NativeHandle, __h => Interop.native_picker_get_selected_index(__h));

    public void SetSelectionChangedHandler(Action<int>? handler)
    {
        try
        {
            PickerSetSelectionChangedHandlerHandlerNativeCallback? nativeHandler = null;
            if (handler is { } bodyHandler)
            {
                nativeHandler = (arg0, userData) => { try { bodyHandler(arg0); } catch (Exception) { } };
            }
            Interop.native_picker_set_selection_changed_handler(NativeHandle, nativeHandler, CallbackKeeper.Hold(nativeHandler), CallbackKeeper.Release);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

}

/// <summary>Owned handle to a native ProgressBar.</summary>
public partial class ProgressBar : View
{
    public ProgressBar(ulong nativeHandle, bool ownsHandle = true) : base(nativeHandle, ownsHandle) { }

    /// <summary>Creates a new ProgressBar; returns null if the native side failed.</summary>
    public static ProgressBar? Create(double value) => Interop.WrapOwned(Interop.native_progress_bar_create(value), static __h => new ProgressBar(__h));

    public void SetValue(double value) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_progress_bar_set_value(__h, value));

    public double Value => Interop.WithHandle(this, NativeHandle, __h => Interop.native_progress_bar_get_value(__h));

    public void SetIndeterminate(bool isIndeterminate) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_progress_bar_set_indeterminate(__h, isIndeterminate));

    public bool IsIndeterminate => Interop.WithHandle(this, NativeHandle, __h => Interop.native_progress_bar_is_indeterminate(__h));

}

/// <summary>Owned handle to a native Separator.</summary>
public partial class Separator : View
{
    public Separator(ulong nativeHandle, bool ownsHandle = true) : base(nativeHandle, ownsHandle) { }

    /// <summary>Creates a new Separator; returns null if the native side failed.</summary>
    public static Separator? Create(SeparatorOrientation orientation) => Interop.WrapOwned(Interop.native_separator_create((int)orientation), static __h => new Separator(__h));

    public void SetOrientation(SeparatorOrientation orientation) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_separator_set_orientation(__h, (int)orientation));

    public SeparatorOrientation Orientation => Interop.WithHandle(this, NativeHandle, __h => (SeparatorOrientation)Interop.native_separator_get_orientation(__h));

}

