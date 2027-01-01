// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#nullable enable

using System;
using System.Collections.Generic;
using System.Runtime.InteropServices;
using System.Threading;

namespace CNativeAPI;

[StructLayout(LayoutKind.Sequential)]
public struct native_text_range_t
{
    public CULong start;
    public CULong length;
}

[StructLayout(LayoutKind.Sequential)]
public struct native_text_measure_options_t
{
    public IntPtr font_family;
    public double font_size;
    public int font_weight;
    public byte italic;
    public double max_width;
    public int line_limit;
    public double line_spacing;
    public double tracking;
    public int truncation_mode;
}

[StructLayout(LayoutKind.Sequential)]
public struct native_font_metrics_options_t
{
    public IntPtr font_family;
    public double font_size;
    public int font_weight;
    public byte italic;
}

[StructLayout(LayoutKind.Sequential)]
public struct native_font_metrics_t
{
    public byte valid;
    public byte is_fallback;
    public IntPtr resolved_family;
    public double font_size;
    public double ascent;
    public double descent;
    public double leading;
    public double line_height;
    public double cap_height;
    public double x_height;
}

[StructLayout(LayoutKind.Sequential)]
public struct native_view_frame_update_t
{
    public uint view_id;
    public native_rectangle_t frame;
}

[StructLayout(LayoutKind.Sequential)]
public struct native_text_run_t
{
    public IntPtr text;
    public IntPtr font_family;
    public double font_size;
    public int font_weight;
    public byte italic;
    public byte underline;
    public byte strikethrough;
    public byte has_foreground;
    public native_color_t foreground;
    public double tracking;
    public int link_index;
}

[StructLayout(LayoutKind.Sequential)]
public struct native_text_layout_options_t
{
    public IntPtr font_family;
    public double font_size;
    public int font_weight;
    public byte italic;
    public double max_width;
    public int line_limit;
    public double line_height;
    public double line_spacing;
    public double tracking;
    public double scale_factor;
    public int text_alignment;
}

[StructLayout(LayoutKind.Sequential)]
public struct native_text_layout_metrics_t
{
    public byte valid;
    public int backend;
    public double scale_factor;
    public native_size_t size;
    public int line_count;
    public double first_baseline;
    public double last_baseline;
    public native_rectangle_t logical_bounds;
    public native_rectangle_t ink_bounds;
    public native_edge_insets_t content_insets;
    public native_edge_insets_t clip_margins;
}

[StructLayout(LayoutKind.Sequential)]
public struct native_text_metrics_t
{
    public byte valid;
    public int backend;
    public int ink_source;
    public byte has_ink;
    public byte is_truncated;
    public int line_count;
    public double first_baseline;
    public double last_baseline;
    public native_rectangle_t layout_bounds;
    public native_rectangle_t ink_bounds;
    public native_rectangle_t clipped_ink_bounds;
    public native_edge_insets_t ink_overhang;
    public native_edge_insets_t safety_margin;
    public native_size_t measured_size;
}

[StructLayout(LayoutKind.Sequential)]
public struct native_view_text_diagnostics_t
{
    public byte is_text_control;
    public byte available;
    public byte is_secure;
    public IntPtr requested_font_family;
    public byte has_actual_font_family;
    public IntPtr actual_font_family;
    public byte has_font_fallback;
    public byte is_font_fallback;
    public byte has_actual_font_weight;
    public int actual_font_weight;
    public byte has_actual_font_size;
    public double actual_font_size;
    public byte has_line_count;
    public int line_count;
    public byte has_baselines;
    public double first_baseline;
    public double last_baseline;
    public byte has_ink_bounds;
    public native_rectangle_t ink_bounds;
    public byte has_layout_bounds;
    public native_rectangle_t layout_bounds;
    public byte has_truncation;
    public byte is_truncated;
}

[StructLayout(LayoutKind.Sequential)]
public struct native_view_diagnostics_t
{
    public byte valid;
    public byte mounted;
    public byte is_visible;
    public uint view_id;
    public int requested_backend;
    public int actual_backend;
    public byte backend_fell_back;
    public IntPtr backend_name;
    public byte has_window_scale_factor;
    public double window_scale_factor;
    public byte has_requested_frame;
    public native_rectangle_t requested_frame;
    public byte has_actual_frame;
    public native_rectangle_t actual_frame;
    public byte has_bounds_in_root;
    public native_rectangle_t bounds_in_root;
    public byte has_visible_bounds;
    public native_rectangle_t visible_bounds_in_root;
    public byte has_screen_bounds;
    public native_rectangle_t screen_bounds;
    public byte has_visible_screen_bounds;
    public native_rectangle_t visible_screen_bounds;
    public byte clipped_by_parent;
    public byte has_parent_clip_bounds;
    public native_rectangle_t parent_clip_bounds_in_root;
    public byte inside_scroll_viewport;
    public int scroll_viewport_depth;
    public byte clipped_by_scroll_viewport;
    public byte has_scroll_viewport_bounds;
    public native_rectangle_t scroll_viewport_bounds_in_root;
    public byte has_content_overflow;
    public byte clipped_by_self_overflow;
    public byte overflows_horizontally;
    public byte overflows_vertically;
    public native_view_text_diagnostics_t text;
}

[StructLayout(LayoutKind.Sequential)]
public struct native_control_measure_options_t
{
    public int kind;
    public IntPtr text;
    public IntPtr font_family;
    public double font_size;
    public int font_weight;
    public byte italic;
    public byte @checked;
    public int selected_index;
}

[StructLayout(LayoutKind.Sequential)]
public struct native_control_measure_result_t
{
    public byte valid;
    public int backend;
    public native_size_t natural_size;
    public byte has_minimum_size;
    public native_size_t minimum_size;
    public byte has_content_insets;
    public native_edge_insets_t content_insets;
    public byte has_baseline;
    public double baseline_from_top;
    public double scale_factor;
}

[StructLayout(LayoutKind.Sequential)]
public struct native_view_interaction_state_t
{
    public int hovered;
    public int pressed;
    public int disabled;
    public int focused;
    public int window_focused;
    public int @checked;
    public int selected;
}

[StructLayout(LayoutKind.Sequential)]
public struct native_view_event_t
{
    public int type;
    public uint view_id;
    public DataUnion data;

    [StructLayout(LayoutKind.Explicit)]
    public struct DataUnion
    {
        [FieldOffset(0)] public InteractionStateChangedData interaction_state_changed;
        [FieldOffset(0)] public TextFieldChangedData text_field_changed;
        [FieldOffset(0)] public ResizedData resized;
        [FieldOffset(0)] public PointerData pointer;
        [FieldOffset(0)] public ScrollData scroll;
        [FieldOffset(0)] public KeyData key;
        [FieldOffset(0)] public TextViewChangedData text_view_changed;
        [FieldOffset(0)] public TextViewContentHeightChangedData text_view_content_height_changed;
        [FieldOffset(0)] public TextViewPasteRequestedData text_view_paste_requested;
        [FieldOffset(0)] public FrameNotificationData frame_notification;
    }

    [StructLayout(LayoutKind.Sequential)]
    public struct InteractionStateChangedData
    {
        public native_view_interaction_state_t state;
    }

    [StructLayout(LayoutKind.Sequential)]
    public struct TextFieldChangedData
    {
        public IntPtr text;
    }

    [StructLayout(LayoutKind.Sequential)]
    public struct ResizedData
    {
        public native_size_t new_size;
    }

    [StructLayout(LayoutKind.Sequential)]
    public struct PointerData
    {
        public int kind;
        public double root_x;
        public double root_y;
        public int modifiers;
        public int click_count;
    }

    [StructLayout(LayoutKind.Sequential)]
    public struct ScrollData
    {
        public double root_x;
        public double root_y;
        public double delta_x;
        public double delta_y;
        public int modifiers;
    }

    [StructLayout(LayoutKind.Sequential)]
    public struct KeyData
    {
        public int key_code;
        public byte key_down;
        public int modifiers;
        public IntPtr characters;
        public ulong request;
    }

    [StructLayout(LayoutKind.Sequential)]
    public struct TextViewChangedData
    {
        public IntPtr text;
    }

    [StructLayout(LayoutKind.Sequential)]
    public struct TextViewContentHeightChangedData
    {
        public double content_height;
    }

    [StructLayout(LayoutKind.Sequential)]
    public struct TextViewPasteRequestedData
    {
        public ulong request;
    }

    [StructLayout(LayoutKind.Sequential)]
    public struct FrameNotificationData
    {
        public ulong update_id;
        public ulong presented_update_id;
        public int backend;
        public int requested_stage;
        public int reached_stage;
        public int status;
    }
}

[StructLayout(LayoutKind.Sequential)]
public struct native_view_list_t
{
    public IntPtr views;
    public CLong count;
}

[UnmanagedFunctionPointer(CallingConvention.Cdecl)]
public delegate void ViewEventNativeCallback(IntPtr evt, IntPtr userData);

public static partial class Interop
{
    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_text_field_is_bordered(ulong self);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_text_field_is_composing(ulong self);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_text_field_is_editable(ulong self);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_text_field_is_multiline(ulong self);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_text_field_is_secure(ulong self);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_text_view_is_composing(ulong self);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_text_view_is_editable(ulong self);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_text_view_is_placeholder_wrapped(ulong self);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_text_view_is_selectable(ulong self);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_view_cancel_frame_notification(ulong self, ulong updateId);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_view_has_pending_frame_notifications(ulong self);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_view_has_shadow(ulong self);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_view_is_backend_supported(int backend);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_view_is_clip_to_bounds(ulong self);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_view_is_enabled(ulong self);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_view_is_focused(ulong self);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_view_is_hit_test_visible(ulong self);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_view_is_inactive_hover_enabled(ulong self);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_view_is_supported();

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_view_is_update_pending(ulong self);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_view_is_updating();

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_view_is_visible(ulong self);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_view_remove_listener(ulong self, ulong listenerId);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_view_remove_subview(ulong self, ulong subview);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_view_remove_subview_at(ulong self, CULong index);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_view_request_update(ulong self);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_view_set_default_backend(int backend);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern CULong native_view_get_subview_count(ulong self);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern IntPtr native_button_get_font_family(ulong self);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern IntPtr native_button_get_text(ulong self);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern IntPtr native_label_get_font_family(ulong self);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern IntPtr native_label_get_text(ulong self);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern IntPtr native_text_field_get_font_family(ulong self);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern IntPtr native_text_field_get_placeholder(ulong self);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern IntPtr native_text_field_get_text(ulong self);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern IntPtr native_text_view_get_accessibility_identifier(ulong self);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern IntPtr native_text_view_get_placeholder(ulong self);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern IntPtr native_text_view_get_text(ulong self);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern IntPtr native_view_get_accessibility_label(ulong self);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern IntPtr native_view_get_native_object(ulong handle);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern IntPtr native_view_get_tooltip(ulong self);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern double native_button_get_font_size(ulong self);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern double native_label_get_font_size(ulong self);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern double native_label_get_line_height(ulong self);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern double native_label_get_line_spacing(ulong self);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern double native_label_get_tracking(ulong self);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern double native_text_field_get_font_size(ulong self);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern double native_text_view_get_content_height(ulong self);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern double native_text_view_get_font_size(ulong self);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern double native_text_view_get_line_height(ulong self);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern double native_view_get_border_width(ulong self);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern double native_view_get_corner_radius(ulong self);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern double native_view_get_flex(ulong self);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern double native_view_get_opacity(ulong self);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern double native_view_get_spacing(ulong self);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern int native_button_get_font_weight(ulong self);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern int native_label_get_font_weight(ulong self);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern int native_label_get_line_limit(ulong self);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern int native_label_get_text_alignment(ulong self);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern int native_label_get_text_vertical_alignment(ulong self);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern int native_label_get_truncation_mode(ulong self);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern int native_text_field_get_font_weight(ulong self);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern int native_text_field_get_text_alignment(ulong self);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern int native_text_view_get_submit_mode(ulong self);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern int native_view_get_alignment(ulong self);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern int native_view_get_backend(ulong self);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern int native_view_get_backend_feature_support(int backend, int feature);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern int native_view_get_cursor(ulong self);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern int native_view_get_default_backend();

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern int native_view_get_feature_support(ulong self, int feature);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern int native_view_get_guaranteed_frame_stage(ulong self);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern int native_view_get_layout(ulong self);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern native_color_t native_label_get_text_color(ulong self);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern native_color_t native_text_field_get_text_color(ulong self);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern native_color_t native_text_view_get_placeholder_color(ulong self);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern native_color_t native_text_view_get_selection_color(ulong self);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern native_color_t native_view_get_background_color(ulong self);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern native_color_t native_view_get_border_color(ulong self);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern native_control_measure_result_t native_view_measure_control(native_control_measure_options_t options, native_string_list_t items, ulong window);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern native_edge_insets_t native_view_get_padding(ulong self);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern native_font_metrics_t native_view_measure_font_metrics(native_font_metrics_options_t options);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern native_rectangle_t native_view_get_bounds_in_root(ulong self);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern native_rectangle_t native_view_get_frame(ulong self);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern native_size_t native_view_get_intrinsic_size(ulong self);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern native_size_t native_view_get_preferred_size(ulong self);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern native_size_t native_view_measure_text([MarshalAs(UnmanagedType.LPUTF8Str)] string? text, native_text_measure_options_t options);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern native_text_layout_metrics_t native_label_get_text_layout_metrics(ulong self);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern native_text_layout_metrics_t native_view_measure_text_layout([MarshalAs(UnmanagedType.LPUTF8Str)] string? text, native_text_layout_options_t options);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern native_text_layout_metrics_t native_view_measure_text_runs_layout(IntPtr runs, nuint runs_count, native_text_layout_options_t options);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern native_text_metrics_t native_view_measure_text_metrics([MarshalAs(UnmanagedType.LPUTF8Str)] string? text, native_text_measure_options_t options);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern native_text_range_t native_text_field_get_selection(ulong self);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern native_view_diagnostics_t native_view_get_diagnostics(ulong self);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern native_view_interaction_state_t native_view_get_interaction_state(ulong self);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern native_view_list_t native_view_get_subviews(ulong self);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern uint native_view_get_id(ulong self);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern ulong native_button_create([MarshalAs(UnmanagedType.LPUTF8Str)] string? text);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern ulong native_image_view_create();

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern ulong native_image_view_get_image(ulong self);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern ulong native_label_create([MarshalAs(UnmanagedType.LPUTF8Str)] string? text);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern ulong native_text_field_create([MarshalAs(UnmanagedType.LPUTF8Str)] string? text);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern ulong native_text_view_create([MarshalAs(UnmanagedType.LPUTF8Str)] string? text);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern ulong native_view_add_listener(ulong self, ViewEventNativeCallback callback, IntPtr userData, ReleaseUserDataNativeCallback releaseUserData);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern ulong native_view_create();

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern ulong native_view_create_with_native_view(IntPtr nativeView);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern ulong native_view_get_parent(ulong self);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern ulong native_view_get_subview_at(ulong self, CULong index);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern ulong native_view_get_window(ulong self);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern ulong native_view_request_frame_notification(ulong self, int requiredStage);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_button_free(ulong handle);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_button_set_font_family(ulong self, [MarshalAs(UnmanagedType.LPUTF8Str)] string? family);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_button_set_font_size(ulong self, double size);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_button_set_font_weight(ulong self, int weight);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_button_set_text(ulong self, [MarshalAs(UnmanagedType.LPUTF8Str)] string? text);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_control_measure_options_free(ref native_control_measure_options_t value);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_control_measure_result_free(ref native_control_measure_result_t value);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_font_metrics_free(ref native_font_metrics_t value);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_font_metrics_options_free(ref native_font_metrics_options_t value);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_image_view_free(ulong handle);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_image_view_set_image(ulong self, ulong image);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_label_clear_text_runs(ulong self);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_label_free(ulong handle);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_label_set_font_family(ulong self, [MarshalAs(UnmanagedType.LPUTF8Str)] string? family);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_label_set_font_size(ulong self, double size);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_label_set_font_weight(ulong self, int weight);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_label_set_line_height(ulong self, double height);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_label_set_line_limit(ulong self, int limit);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_label_set_line_spacing(ulong self, double spacing);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_label_set_text(ulong self, [MarshalAs(UnmanagedType.LPUTF8Str)] string? text);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_label_set_text_alignment(ulong self, int alignment);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_label_set_text_color(ulong self, native_color_t color);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_label_set_text_runs(ulong self, IntPtr runs, nuint runs_count);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_label_set_text_vertical_alignment(ulong self, int alignment);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_label_set_tracking(ulong self, double tracking);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_label_set_truncation_mode(ulong self, int mode);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_text_field_free(ulong handle);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_text_field_set_bordered(ulong self, [MarshalAs(UnmanagedType.I1)] bool isBordered);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_text_field_set_editable(ulong self, [MarshalAs(UnmanagedType.I1)] bool isEditable);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_text_field_set_font_family(ulong self, [MarshalAs(UnmanagedType.LPUTF8Str)] string? family);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_text_field_set_font_size(ulong self, double size);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_text_field_set_font_weight(ulong self, int weight);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_text_field_set_multiline(ulong self, [MarshalAs(UnmanagedType.I1)] bool isMultiline);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_text_field_set_placeholder(ulong self, [MarshalAs(UnmanagedType.LPUTF8Str)] string? placeholder);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_text_field_set_secure(ulong self, [MarshalAs(UnmanagedType.I1)] bool isSecure);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_text_field_set_selection(ulong self, native_text_range_t range);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_text_field_set_text(ulong self, [MarshalAs(UnmanagedType.LPUTF8Str)] string? text);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_text_field_set_text_alignment(ulong self, int alignment);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_text_field_set_text_color(ulong self, native_color_t color);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_text_layout_metrics_free(ref native_text_layout_metrics_t value);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_text_layout_options_free(ref native_text_layout_options_t value);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_text_measure_options_free(ref native_text_measure_options_t value);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_text_metrics_free(ref native_text_metrics_t value);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_text_run_free(ref native_text_run_t value);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_text_view_free(ulong handle);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_text_view_select_all(ulong self);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_text_view_set_accessibility_identifier(ulong self, [MarshalAs(UnmanagedType.LPUTF8Str)] string? accessibilityIdentifier);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_text_view_set_editable(ulong self, [MarshalAs(UnmanagedType.I1)] bool isEditable);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_text_view_set_font_size(ulong self, double fontSize);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_text_view_set_line_height(ulong self, double lineHeight);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_text_view_set_placeholder(ulong self, [MarshalAs(UnmanagedType.LPUTF8Str)] string? placeholder);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_text_view_set_placeholder_color(ulong self, native_color_t placeholderColor);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_text_view_set_placeholder_wrapped(ulong self, [MarshalAs(UnmanagedType.I1)] bool isPlaceholderWrapped);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_text_view_set_selectable(ulong self, [MarshalAs(UnmanagedType.I1)] bool isSelectable);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_text_view_set_selection_color(ulong self, native_color_t selectionColor);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_text_view_set_submit_mode(ulong self, int submitMode);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_text_view_set_text(ulong self, [MarshalAs(UnmanagedType.LPUTF8Str)] string? text);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_view_add_subview(ulong self, ulong subview);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_view_begin_updates();

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_view_blur(ulong self);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_view_cancel_all_frame_notifications(ulong self);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_view_cancel_update(ulong self);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_view_clear_shadow(ulong self);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_view_clear_subviews(ulong self);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_view_diagnostics_free(ref native_view_diagnostics_t value);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_view_end_updates([MarshalAs(UnmanagedType.I1)] bool redraw);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_view_focus(ulong self);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_view_frame_update_free(ref native_view_frame_update_t value);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_view_free(ulong handle);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_view_insert_subview(ulong self, CULong index, ulong subview);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_view_list_release(ref native_view_list_t list);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_view_release_control_measure_resources();

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_view_reset_transform(ulong self);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_view_set_accessibility_label(ulong self, [MarshalAs(UnmanagedType.LPUTF8Str)] string? label);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_view_set_alignment(ulong self, int alignment);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_view_set_background_color(ulong self, native_color_t color);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_view_set_border(ulong self, native_color_t color, double width);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_view_set_clip_to_bounds(ulong self, [MarshalAs(UnmanagedType.I1)] bool isClipToBounds);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_view_set_corner_radius(ulong self, double radius);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_view_set_cursor(ulong self, int cursor);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_view_set_enabled(ulong self, [MarshalAs(UnmanagedType.I1)] bool isEnabled);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_view_set_flex(ulong self, double flex);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_view_set_frame(ulong self, native_rectangle_t frame);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_view_set_frames(IntPtr updates, nuint updates_count);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_view_set_hit_test_visible(ulong self, [MarshalAs(UnmanagedType.I1)] bool isHitTestVisible);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_view_set_inactive_hover_enabled(ulong self, [MarshalAs(UnmanagedType.I1)] bool isInactiveHoverEnabled);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_view_set_layout(ulong self, int layout);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_view_set_opacity(ulong self, double opacity);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_view_set_padding(ulong self, native_edge_insets_t padding);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_view_set_preferred_size(ulong self, native_size_t size);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_view_set_shadow(ulong self, native_color_t color, double radius, double offsetX, double offsetY);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_view_set_spacing(ulong self, double spacing);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_view_set_tooltip(ulong self, [MarshalAs(UnmanagedType.LPUTF8Str)] string? tooltip);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_view_set_transform(ulong self, double scaleX, double scaleY, double rotationDegrees);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_view_set_visible(ulong self, [MarshalAs(UnmanagedType.I1)] bool isVisible);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_view_text_diagnostics_free(ref native_view_text_diagnostics_t value);
}

