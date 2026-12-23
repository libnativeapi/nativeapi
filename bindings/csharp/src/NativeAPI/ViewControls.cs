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
    public static Toggle? Create(bool isChecked)
    {
        var handle = Interop.native_toggle_create(isChecked);
        return handle == 0 ? null : new Toggle(handle);
    }

    public void SetChecked(bool isChecked)
    {
        try
        {
            Interop.native_toggle_set_checked(NativeHandle, isChecked);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public bool IsChecked
    {
        get
        {
            try
            {
                var rawResult = Interop.native_toggle_is_checked(NativeHandle);
                return rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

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
    public static Checkbox? Create(string text, bool isChecked)
    {
        var handle = Interop.native_checkbox_create(text, isChecked);
        return handle == 0 ? null : new Checkbox(handle);
    }

    public void SetText(string text)
    {
        try
        {
            Interop.native_checkbox_set_text(NativeHandle, text);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public string? Text
    {
        get
        {
            try
            {
                var rawResult = Interop.native_checkbox_get_text(NativeHandle);
                return Interop.ConsumeString(rawResult);
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public void SetChecked(bool isChecked)
    {
        try
        {
            Interop.native_checkbox_set_checked(NativeHandle, isChecked);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public bool IsChecked
    {
        get
        {
            try
            {
                var rawResult = Interop.native_checkbox_is_checked(NativeHandle);
                return rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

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
    public static Slider? Create(double minValue, double maxValue, double value)
    {
        var handle = Interop.native_slider_create(minValue, maxValue, value);
        return handle == 0 ? null : new Slider(handle);
    }

    public void SetValue(double value)
    {
        try
        {
            Interop.native_slider_set_value(NativeHandle, value);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public double Value
    {
        get
        {
            try
            {
                var rawResult = Interop.native_slider_get_value(NativeHandle);
                return rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public void SetRange(double minValue, double maxValue)
    {
        try
        {
            Interop.native_slider_set_range(NativeHandle, minValue, maxValue);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public double MinimumValue
    {
        get
        {
            try
            {
                var rawResult = Interop.native_slider_get_minimum_value(NativeHandle);
                return rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public double MaximumValue
    {
        get
        {
            try
            {
                var rawResult = Interop.native_slider_get_maximum_value(NativeHandle);
                return rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public void SetStep(double step)
    {
        try
        {
            Interop.native_slider_set_step(NativeHandle, step);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public double Step
    {
        get
        {
            try
            {
                var rawResult = Interop.native_slider_get_step(NativeHandle);
                return rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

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
    public new static Picker? Create()
    {
        var handle = Interop.native_picker_create();
        return handle == 0 ? null : new Picker(handle);
    }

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

    public void SetSelectedIndex(int index)
    {
        try
        {
            Interop.native_picker_set_selected_index(NativeHandle, index);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public int SelectedIndex
    {
        get
        {
            try
            {
                var rawResult = Interop.native_picker_get_selected_index(NativeHandle);
                return rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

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
    public static ProgressBar? Create(double value)
    {
        var handle = Interop.native_progress_bar_create(value);
        return handle == 0 ? null : new ProgressBar(handle);
    }

    public void SetValue(double value)
    {
        try
        {
            Interop.native_progress_bar_set_value(NativeHandle, value);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public double Value
    {
        get
        {
            try
            {
                var rawResult = Interop.native_progress_bar_get_value(NativeHandle);
                return rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public void SetIndeterminate(bool isIndeterminate)
    {
        try
        {
            Interop.native_progress_bar_set_indeterminate(NativeHandle, isIndeterminate);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public bool IsIndeterminate
    {
        get
        {
            try
            {
                var rawResult = Interop.native_progress_bar_is_indeterminate(NativeHandle);
                return rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

}

/// <summary>Owned handle to a native Separator.</summary>
public partial class Separator : View
{
    public Separator(ulong nativeHandle, bool ownsHandle = true) : base(nativeHandle, ownsHandle) { }

    /// <summary>Creates a new Separator; returns null if the native side failed.</summary>
    public static Separator? Create(SeparatorOrientation orientation)
    {
        var handle = Interop.native_separator_create((int)orientation);
        return handle == 0 ? null : new Separator(handle);
    }

    public void SetOrientation(SeparatorOrientation orientation)
    {
        try
        {
            Interop.native_separator_set_orientation(NativeHandle, (int)orientation);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public SeparatorOrientation Orientation
    {
        get
        {
            try
            {
                var rawResult = Interop.native_separator_get_orientation(NativeHandle);
                return (SeparatorOrientation)rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

}

