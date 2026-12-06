// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

// ignore_for_file: unused_import, unnecessary_import

import 'dart:async';
import 'dart:ffi' as ffi;

import 'package:cnativeapi/cnativeapi.dart' as c;
import 'package:ffi/ffi.dart' as pkg_ffi;

import 'foundation/color.dart';
import 'foundation/geometry.dart';
import 'image.dart';
import 'window.dart';

import 'support.dart';

import 'callbacks.dart';

/// Unique identifier for a view instance. Shared by every View subclass.
typedef ViewId = int;

/// How a View places its subviews.
enum ViewLayout {
  /// Subviews keep the frame given by View::SetFrame(). The default.
  absolute(0),

  /// Left to right. SetSpacing() separates neighbours, SetPadding() insets the whole row from the container's edges.
  row(1),

  /// Top to bottom, with the same knobs as Row.
  column(2);

  /// Creates a [ViewLayout] with its native integer [value].
  const ViewLayout(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [ViewLayout] matching [value], falling back to [ViewLayout.absolute].
  static ViewLayout fromValue(int value) => switch (value) {
    0 => ViewLayout.absolute,
    1 => ViewLayout.row,
    2 => ViewLayout.column,
    _ => ViewLayout.absolute,
  };

  /// The corresponding raw C enum value.
  c.native_view_layout_t get raw => c.native_view_layout_t.fromValue(value);
}

/// Cross-axis placement of a subview inside a Row or Column.
enum ViewAlignment {
  /// The subview fills the cross axis. The default.
  stretch(0),

  /// Top of a Row, left of a Column.
  start(1),

  /// Centred on the cross axis.
  center(2),

  /// Bottom of a Row, right of a Column.
  end(3);

  /// Creates a [ViewAlignment] with its native integer [value].
  const ViewAlignment(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [ViewAlignment] matching [value], falling back to [ViewAlignment.stretch].
  static ViewAlignment fromValue(int value) => switch (value) {
    0 => ViewAlignment.stretch,
    1 => ViewAlignment.start,
    2 => ViewAlignment.center,
    3 => ViewAlignment.end,
    _ => ViewAlignment.stretch,
  };

  /// The corresponding raw C enum value.
  c.native_view_alignment_t get raw =>
      c.native_view_alignment_t.fromValue(value);
}

/// Horizontal placement of text inside a Label or TextField.
enum TextAlignment {
  /// Leading edge: left in left-to-right locales.
  start(0),

  /// Centred.
  center(1),

  /// Trailing edge: right in left-to-right locales.
  end(2);

  /// Creates a [TextAlignment] with its native integer [value].
  const TextAlignment(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [TextAlignment] matching [value], falling back to [TextAlignment.start].
  static TextAlignment fromValue(int value) => switch (value) {
    0 => TextAlignment.start,
    1 => TextAlignment.center,
    2 => TextAlignment.end,
    _ => TextAlignment.start,
  };

  /// The corresponding raw C enum value.
  c.native_text_alignment_t get raw =>
      c.native_text_alignment_t.fromValue(value);
}

/// Which toolkit draws a view's controls.
///
/// A view keeps the backend it was created with. Views of different backends cannot be put in one tree: View::AddSubview() ignores such a subview.
enum ViewBackend {
  /// The platform's own controls: AppKit on macOS, Win32 common controls on Windows, GTK 3 on Linux.
  native(0),

  /// WinUI 3 (Windows App SDK) XAML controls. Windows builds with NATIVEAPI_ENABLE_WINUI3 only, where it is the default, as for menus. A window's root view is then a XAML Island covering its content area, and GetNativeObject() of a control returns its XAML element as an IInspectable*.
  winUi3(1);

  /// Creates a [ViewBackend] with its native integer [value].
  const ViewBackend(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [ViewBackend] matching [value], falling back to [ViewBackend.native].
  static ViewBackend fromValue(int value) => switch (value) {
    0 => ViewBackend.native,
    1 => ViewBackend.winUi3,
    _ => ViewBackend.native,
  };

  /// The corresponding raw C enum value.
  c.native_view_backend_t get raw => c.native_view_backend_t.fromValue(value);
}

/// A UTF-16 code-unit selection or caret range inside a TextField.
///
/// `start` is the zero-based offset from the beginning of the text and `length` is the number of selected code units (0 for a collapsed caret).
class TextRange {
  /// Creates a [TextRange] value.
  const TextRange({required this.start, required this.length});

  /// Zero-based start offset in UTF-16 code units.
  final int start;

  /// Number of selected UTF-16 code units; 0 represents a caret.
  final int length;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TextRange && other.start == start && other.length == length);

  @override
  int get hashCode => Object.hash(start, length);

  @override
  String toString() => 'TextRange(start: $start, length: $length)';

  /// Reads a [TextRange] from its native C form.
  factory TextRange.fromNative(c.native_text_range_t raw) =>
      TextRange(start: raw.start, length: raw.length);

  /// Allocates the C form; free it with [freeNative].
  ffi.Pointer<c.native_text_range_t> allocNative() {
    final pointer = pkg_ffi.calloc<c.native_text_range_t>();
    pointer.ref.start = start;
    pointer.ref.length = length;
    return pointer;
  }

  /// Frees a native C struct previously allocated by [allocNative].
  static void freeNative(ffi.Pointer<c.native_text_range_t> pointer) {
    pkg_ffi.calloc.free(pointer);
  }
}

/// Base class for every view event. Carries the id of the view it concerns.
sealed class ViewEvent {
  /// Creates a [ViewEvent].
  const ViewEvent();

  ViewId get viewId;

  /// Reads the event out of its C form. Returns null for a variant this
  /// binding does not know about.
  static ViewEvent? fromNative(c.native_view_event_t raw) {
    if (raw.typeAsInt ==
        c.native_view_event_type_t.NATIVE_VIEW_EVENT_TYPE_FOCUSED.value) {
      return ViewFocusedEvent(viewId: raw.view_id);
    }
    if (raw.typeAsInt ==
        c.native_view_event_type_t.NATIVE_VIEW_EVENT_TYPE_BLURRED.value) {
      return ViewBlurredEvent(viewId: raw.view_id);
    }
    if (raw.typeAsInt ==
        c
            .native_view_event_type_t
            .NATIVE_VIEW_EVENT_TYPE_BUTTON_CLICKED
            .value) {
      return ButtonClickedEvent(viewId: raw.view_id);
    }
    if (raw.typeAsInt ==
        c
            .native_view_event_type_t
            .NATIVE_VIEW_EVENT_TYPE_TEXT_FIELD_CHANGED
            .value) {
      return TextFieldChangedEvent(
        viewId: raw.view_id,
        text: raw.data.text_field_changed.text == ffi.nullptr
            ? null
            : raw.data.text_field_changed.text
                  .cast<pkg_ffi.Utf8>()
                  .toDartString(),
      );
    }
    if (raw.typeAsInt ==
        c
            .native_view_event_type_t
            .NATIVE_VIEW_EVENT_TYPE_TEXT_FIELD_SUBMITTED
            .value) {
      return TextFieldSubmittedEvent(viewId: raw.view_id);
    }
    if (raw.typeAsInt ==
        c.native_view_event_type_t.NATIVE_VIEW_EVENT_TYPE_UPDATING.value) {
      return ViewUpdatingEvent(viewId: raw.view_id);
    }
    if (raw.typeAsInt ==
        c.native_view_event_type_t.NATIVE_VIEW_EVENT_TYPE_RESIZED.value) {
      return ViewResizedEvent(
        viewId: raw.view_id,
        newSize: Size.fromNative(raw.data.resized.new_size),
      );
    }
    return null;
  }
}

/// A focusable view gained keyboard focus.
final class ViewFocusedEvent extends ViewEvent {
  /// Creates a [ViewFocusedEvent].
  const ViewFocusedEvent({required this.viewId});

  @override
  final ViewId viewId;
}

/// A focusable view lost keyboard focus.
final class ViewBlurredEvent extends ViewEvent {
  /// Creates a [ViewBlurredEvent].
  const ViewBlurredEvent({required this.viewId});

  @override
  final ViewId viewId;
}

/// A Button was activated by the mouse or the keyboard.
final class ButtonClickedEvent extends ViewEvent {
  /// Creates a [ButtonClickedEvent].
  const ButtonClickedEvent({required this.viewId});

  @override
  final ViewId viewId;
}

/// The text of a TextField changed through user input.
///
/// Not emitted for TextField::SetText().
final class TextFieldChangedEvent extends ViewEvent {
  /// Creates a [TextFieldChangedEvent].
  const TextFieldChangedEvent({required this.viewId, required this.text});

  @override
  final ViewId viewId;
  final String? text;
}

/// Enter was pressed in a single-line TextField.
final class TextFieldSubmittedEvent extends ViewEvent {
  /// Creates a [TextFieldSubmittedEvent].
  const TextFieldSubmittedEvent({required this.viewId});

  @override
  final ViewId viewId;
}

/// A requested view update is ready to publish on the owning UI thread.
///
/// Repeated RequestUpdate calls coalesce. Listeners publish their current state; a request made by a listener is delivered in a later update, never recursively.
final class ViewUpdatingEvent extends ViewEvent {
  /// Creates a [ViewUpdatingEvent].
  const ViewUpdatingEvent({required this.viewId});

  @override
  final ViewId viewId;
}

/// A view's frame size changed after native layout or allocation.
///
/// On a window's root view, emitted after any Row or Column subview layout pass triggered by the resize has completed, so listeners reading GetFrame() on subviews observe updated geometry.
final class ViewResizedEvent extends ViewEvent {
  /// Creates a [ViewResizedEvent].
  const ViewResizedEvent({required this.viewId, required this.newSize});

  @override
  final ViewId viewId;
  final Size newSize;
}

/// A rectangle inside a window that can hold other views.
///
/// View on its own is a plain container. The controls (Label, Button, TextField, ImageView) derive from it and add their own methods; everything here — the subview tree, geometry, layout, visibility, focus — applies to all of them. A window hands out its root view through Window::GetContentView(); views are only ever shown by adding them, directly or through parents, to such a root.
///
/// Coordinates are logical points with the origin at the parent's top-left corner and y growing downwards, like Window::SetBounds(). A parent whose layout is Row or Column positions its subviews itself; SetFrame() then only matters until the next layout pass.
///
/// Ownership follows the tree: a parent keeps its subviews alive, a subview refers to its parent weakly. Destroying a view created by this library destroys its native control. A window's root view preserves the host-owned content view; OpenHarmony mounts its own native tree inside a host-owned slot.
///
/// **Example**
///
/// ```cpp
/// auto window = std::make_shared<Window>();
/// auto root = window->GetContentView();
/// root->SetLayout(ViewLayout::Column);
/// root->SetPadding(EdgeInsets::All(16));
/// root->SetSpacing(8);
///
/// auto name = std::make_shared<TextField>();
/// name->SetPlaceholder("Username");
/// auto status = std::make_shared<Label>();
/// auto button = std::make_shared<Button>("Sign in");
/// button->AddListener<ButtonClickedEvent>([=](const ButtonClickedEvent&) {
///   status->SetText("Signing in as " + name->GetText() + "...");
/// });
///
/// root->AddSubview(name);
/// root->AddSubview(status);
/// root->AddSubview(button);
/// window->Show();
/// ```
///
/// **Note:** Every method must be called on the main thread. Events are emitted synchronously from the platform callback.
///
/// **Note:** Platform availability:
/// - macOS: ✅ Fully supported - AppKit views and controls
/// - Windows: ✅ Fully supported - Win32 common controls
/// - Linux: ✅ Fully supported - GTK 3 widgets
/// - Android: ❌ Not applicable - IsSupported() is false, every call is ignored
/// - iOS: ❌ Not applicable - IsSupported() is false, every call is ignored
/// - OpenHarmony: ⚠️ Native ArkUI controls on the initialized ArkTS UI thread; the host must attach a ContentSlot to its window. Tooltips are stored only. Password input is single-line; secure and multiline cannot be combined.
class View implements ffi.Finalizable {
  /// Adopts a handle returned by the C API and releases it when this
  /// object becomes unreachable.
  View.fromHandle(this.nativeHandle) {
    _finalizer.attach(
      this,
      ffi.Pointer<ffi.Void>.fromAddress(nativeHandle),
      detach: this,
    );
  }

  /// Wraps a handle owned elsewhere; releasing it stays the owner's job.
  View.borrowed(this.nativeHandle);

  /// The underlying handle-table entry.
  final int nativeHandle;

  static final _finalizer = ffi.NativeFinalizer(
    ffi.Native.addressOf<
      ffi.NativeFunction<ffi.Void Function(ffi.Pointer<ffi.Void>)>
    >(c.native_handle_finalize),
  );

  /// Releases the Dart wrapper handle now instead of waiting for garbage
  /// collection.
  ///
  /// When wrapping an existing native object owned by the host (such as a
  /// Flutter window), this releases only the wrapper and its listeners and
  /// does not close or destroy the underlying native object.
  void dispose() {
    _finalizer.detach(this);
    c.native_view_free(nativeHandle);
  }

  /// Creates an empty container.
  ///
  /// Returns `null` if the native side failed.
  static View? create() {
    final handle = c.native_view_create();
    if (handle == 0) return null;
    return View.fromHandle(handle);
  }

  /// Wraps an existing native view without taking ownership.
  ///
  /// - `nativeView`: NSView* on macOS, HWND on Windows, GtkWidget* on Linux, ArkUI_NodeHandle on OpenHarmony (owning ArkTS UI thread only). Used by Window for its root view.
  ///
  /// Returns `null` if the native side failed.
  static View? createWithNativeView(ffi.Pointer<ffi.Void> nativeView) {
    final handle = c.native_view_create_with_native_view(nativeView);
    if (handle == 0) return null;
    return View.fromHandle(handle);
  }

  /// Checks if views are available on this platform.
  ///
  /// Returns: false on Android and iOS. On OpenHarmony, requires the initialized ArkTS UI thread and the native ArkUI node API; creating views also requires an attached host window and its UI context.
  static bool isSupported() {
    return c.native_view_is_supported();
  }

  /// Checks if a backend is available on this platform and build.
  ///
  /// Returns: true for Native wherever views are supported; true for WinUI3 only in a Windows build with NATIVEAPI_ENABLE_WINUI3. Whether the Windows App Runtime can actually start is known only when a view is created.
  static bool isBackendSupported(ViewBackend backend) {
    return c.native_view_is_backend_supported(backend.raw);
  }

  /// Sets the backend of views created from now on, on every thread.
  ///
  /// Views that exist keep theirs.
  ///
  /// Returns: false, changing nothing, when `backend` is not supported.
  static bool setDefaultBackend(ViewBackend backend) {
    return c.native_view_set_default_backend(backend.raw);
  }

  /// Gets the backend new views are created with.
  ///
  /// Returns: WinUI3 in a Windows build with NATIVEAPI_ENABLE_WINUI3 until SetDefaultBackend() says otherwise; Native everywhere else.
  static ViewBackend getDefaultBackend() {
    final raw = c.native_view_get_default_backend();
    return ViewBackend.fromValue(raw.value);
  }

  /// Begins a nested batch of view updates on the current UI thread.
  ///
  /// All views on this thread participate, including detached and borrowed views. Layout is coalesced until the matching outermost EndUpdates(). Stored properties change immediately; native geometry may lag until the batch ends. Pair every call with EndUpdates() on the same thread, without pumping the event loop inside the batch. This is not a rollback transaction.
  ///
  /// **Note:** Platform availability:
  /// - macOS: Fully supported - Coalesces the shared view layout.
  /// - Windows: Fully supported - Also batches Win32 moves and defers geometry and visibility repaint; other control properties may update immediately. WinUI3 coalesces shared layout and uses its native rendering scheduler.
  /// - Linux: Fully supported - Coalesces shared layout; GTK schedules painting.
  /// - Android: Not applicable - Views are unsupported.
  /// - iOS: Not applicable - Views are unsupported.
  /// - OpenHarmony: Fully supported - Coalesces layout on the owning UI thread.
  static void beginUpdates() {
    c.native_view_begin_updates();
  }

  /// Ends a batch, applying pending layout at the outermost boundary.
  ///
  /// An unmatched call is ignored. Win32 repaint is scheduled, never forced synchronously, so callers can finish publishing their own drawing first.
  ///
  /// - `redraw`: Whether the outermost call requests Win32 geometry and visibility repaint. Pass false when a host renderer publishes its own damage. Inner calls do not change the outer call's choice. Other backends retain their native paint scheduling.
  ///
  /// **See also:** BeginUpdates() for platform availability and pairing requirements.
  static void endUpdates(bool redraw) {
    c.native_view_end_updates(redraw);
  }

  /// Checks if this UI thread has an open view update batch.
  ///
  /// Returns: true between BeginUpdates() and its matching EndUpdates().
  static bool isUpdating() {
    return c.native_view_is_updating();
  }

  /// Requests a coalesced asynchronous ViewUpdatingEvent.
  ///
  /// Call on the owning UI thread. The view must have shared ownership. This schedules state publication, not an animation or a continuous frame loop. Destruction or CancelUpdate cancels delivery. Listeners must not pump events.
  ///
  /// Returns: false if unsupported, not shared-owned, or scheduling failed.
  ///
  /// **Note:** Platform availability:
  /// - macOS: Supported - Coalesced main-thread dispatch; AppKit owns painting.
  /// - Windows: Supported for Win32 - Coalesced per UI thread using the observed desktop refresh period (60 Hz fallback), followed by pending native paint. Input may defer delivery. This is not a vsync or frame-rate guarantee.
  /// - Linux: Supported - Coalesced main-thread dispatch; GTK owns painting.
  /// - Android: Not applicable - Views are unsupported; returns false.
  /// - iOS: Not applicable - Views are unsupported; returns false.
  /// - OpenHarmony: Supported - Coalesced dispatch through the initialized UI host.
  bool requestUpdate() {
    return c.native_view_request_update(nativeHandle);
  }

  /// Cancels this view's pending update without running its listeners.
  void cancelUpdate() {
    c.native_view_cancel_update(nativeHandle);
  }

  /// Checks if a requested update is awaiting delivery.
  ///
  /// Returns: true after a successful RequestUpdate until delivery or cancellation.
  bool get isUpdatePending {
    return c.native_view_is_update_pending(nativeHandle);
  }

  /// Gets the unique identifier of this view.
  ///
  /// Returns: The id, carried by every ViewEvent this view emits.
  ViewId get id {
    return c.native_view_get_id(nativeHandle);
  }

  /// Gets the backend this view was created with.
  ///
  /// Returns: The default backend at creation time; Native if that was WinUI3 but the Windows App Runtime could not start on this thread (a diagnostic is written to stderr once).
  ViewBackend get backend {
    final raw = c.native_view_get_backend(nativeHandle);
    return ViewBackend.fromValue(raw.value);
  }

  /// Appends a subview, on top of the existing ones.
  ///
  /// A view already inside another parent is removed from it first. Ignored for nullptr, for this view itself, for one of its ancestors, and for a view of another backend (GetBackend()).
  ///
  /// - `subview`: The view to add.
  void addSubview(View? subview) {
    c.native_view_add_subview(nativeHandle, subview?.nativeHandle ?? 0);
  }

  /// Inserts a subview at `index` in the z-order and layout order.
  ///
  /// - `index`: Position in the subview list; clamped to the count.
  /// - `subview`: The view to insert.
  void insertSubview(int index, View? subview) {
    c.native_view_insert_subview(
      nativeHandle,
      index,
      subview?.nativeHandle ?? 0,
    );
  }

  /// Removes a subview. The caller's reference keeps it alive.
  ///
  /// - `subview`: The subview to remove.
  ///
  /// Returns: true if `subview` was a direct subview and is now detached.
  bool removeSubview(View? subview) {
    return c.native_view_remove_subview(
      nativeHandle,
      subview?.nativeHandle ?? 0,
    );
  }

  /// Removes the subview at `index`.
  ///
  /// - `index`: Position in the subview list.
  ///
  /// Returns: false if `index` is out of range.
  bool removeSubviewAt(int index) {
    return c.native_view_remove_subview_at(nativeHandle, index);
  }

  /// Removes every subview.
  void clearSubviews() {
    c.native_view_clear_subviews(nativeHandle);
  }

  /// Gets the number of direct subviews.
  ///
  /// Returns: The count.
  int get subviewCount {
    return c.native_view_get_subview_count(nativeHandle);
  }

  /// Gets the subview at `index`.
  ///
  /// - `index`: Position in the subview list.
  ///
  /// Returns: The subview, or nullptr if `index` is out of range.
  View? getSubviewAt(int index) {
    final handle = c.native_view_get_subview_at(nativeHandle, index);
    if (handle == 0) return null;
    return View.fromHandle(handle);
  }

  /// Gets every direct subview, bottom-most first.
  ///
  /// Returns: A copy of the subview list.
  List<View> get subviews {
    final list = c.native_view_get_subviews(nativeHandle);
    final items = <View>[];
    for (var i = 0; i < list.count; i++) {
      items.add(View.fromHandle(list.views[i]));
    }
    final listPointer = pkg_ffi.calloc<c.native_view_list_t>();
    listPointer.ref = list;
    // The handles now belong to `items`; free just the array.
    c.native_view_list_release(listPointer);
    pkg_ffi.calloc.free(listPointer);
    return items;
  }

  /// Gets the parent view.
  ///
  /// Returns: The parent, or nullptr for a root view or a detached view.
  View? get parent {
    final handle = c.native_view_get_parent(nativeHandle);
    if (handle == 0) return null;
    return View.fromHandle(handle);
  }

  /// Gets the window this view is currently inside.
  ///
  /// Returns: The window, or nullptr while the view is not under a window's root view.
  Window? get window {
    final handle = c.native_view_get_window(nativeHandle);
    if (handle == 0) return null;
    return Window.fromHandle(handle);
  }

  /// Sets the frame, relative to the parent's top-left corner.
  ///
  /// Under a Row or Column parent the frame is overwritten by the next layout pass; use SetPreferredSize() and SetFlex() there instead. Ignored on a root view, whose frame follows the window's content area.
  ///
  /// - `value`: Origin and size in logical points.
  set frame(Rectangle value) {
    final valuePointer = value.allocNative();
    c.native_view_set_frame(nativeHandle, valuePointer.ref);
    Rectangle.freeNative(valuePointer);
  }

  /// Gets the current frame, relative to the parent's top-left corner.
  ///
  /// Returns: The frame in logical points, read from the native view.
  Rectangle get frame {
    final raw = c.native_view_get_frame(nativeHandle);
    return Rectangle.fromNative(raw);
  }

  /// Sets the size a Row or Column parent should give this view.
  ///
  /// A zero width or height means "use the intrinsic size" on that axis.
  ///
  /// - `value`: The preferred size in logical points.
  set preferredSize(Size value) {
    final valuePointer = value.allocNative();
    c.native_view_set_preferred_size(nativeHandle, valuePointer.ref);
    Size.freeNative(valuePointer);
  }

  /// Gets the preferred size.
  ///
  /// Returns: The size set by SetPreferredSize(); zero by default.
  Size get preferredSize {
    final raw = c.native_view_get_preferred_size(nativeHandle);
    return Size.fromNative(raw);
  }

  /// Gets the size the view wants to be when nothing stretches it.
  ///
  /// A Row or Column parent uses it on every axis where SetPreferredSize() left 0, so nested rows and columns size to their content.
  ///
  /// Returns: The intrinsic size in logical points: the native control's own size; for a Row or Column container, what its visible subviews need at their preferred or intrinsic sizes, plus spacing and padding; zero for an Absolute container.
  Size get intrinsicSize {
    final raw = c.native_view_get_intrinsic_size(nativeHandle);
    return Size.fromNative(raw);
  }

  /// Sets this view's share of the leftover main-axis space in a Row or Column parent.
  ///
  /// - `value`: 0 keeps the preferred or intrinsic size; a positive value takes leftover space in proportion to the other flex values.
  set flex(double value) {
    c.native_view_set_flex(nativeHandle, value);
  }

  /// Gets the flex factor.
  ///
  /// Returns: The value set by SetFlex(); 0 by default.
  double get flex {
    return c.native_view_get_flex(nativeHandle);
  }

  /// Sets the cross-axis placement inside a Row or Column parent.
  ///
  /// - `value`: Stretch by default.
  set alignment(ViewAlignment value) {
    c.native_view_set_alignment(nativeHandle, value.raw);
  }

  /// Gets the cross-axis placement.
  ///
  /// Returns: The alignment set by SetAlignment().
  ViewAlignment get alignment {
    final raw = c.native_view_get_alignment(nativeHandle);
    return ViewAlignment.fromValue(raw.value);
  }

  /// Sets how this view places its subviews.
  ///
  /// - `value`: Absolute by default.
  set layout(ViewLayout value) {
    c.native_view_set_layout(nativeHandle, value.raw);
  }

  /// Gets how this view places its subviews.
  ///
  /// Returns: The layout set by SetLayout().
  ViewLayout get layout {
    final raw = c.native_view_get_layout(nativeHandle);
    return ViewLayout.fromValue(raw.value);
  }

  /// Sets the gap between neighbouring subviews of a Row or Column.
  ///
  /// - `value`: Gap in logical points; 0 by default.
  set spacing(double value) {
    c.native_view_set_spacing(nativeHandle, value);
  }

  /// Gets the gap between neighbouring subviews.
  ///
  /// Returns: The spacing set by SetSpacing().
  double get spacing {
    return c.native_view_get_spacing(nativeHandle);
  }

  /// Sets the inset between this view's edges and its Row or Column content.
  ///
  /// - `value`: Insets in logical points; zero by default.
  set padding(EdgeInsets value) {
    final valuePointer = value.allocNative();
    c.native_view_set_padding(nativeHandle, valuePointer.ref);
    EdgeInsets.freeNative(valuePointer);
  }

  /// Gets the inset between this view's edges and its content.
  ///
  /// Returns: The padding set by SetPadding().
  EdgeInsets get padding {
    final raw = c.native_view_get_padding(nativeHandle);
    return EdgeInsets.fromNative(raw);
  }

  /// Sets whether the view is drawn. A hidden view takes no space in a Row or Column.
  ///
  /// - `value`: true to show, false to hide.
  set isVisible(bool value) {
    c.native_view_set_visible(nativeHandle, value);
  }

  /// Checks if the view is visible.
  ///
  /// Returns: true unless hidden with SetVisible(false).
  bool get isVisible {
    return c.native_view_is_visible(nativeHandle);
  }

  /// Sets whether the view accepts input.
  ///
  /// - `value`: false greys out a control and ignores its input.
  set isEnabled(bool value) {
    c.native_view_set_enabled(nativeHandle, value);
  }

  /// Checks if the view accepts input.
  ///
  /// Returns: true unless disabled with SetEnabled(false).
  bool get isEnabled {
    return c.native_view_is_enabled(nativeHandle);
  }

  /// Sets the background colour.
  ///
  /// - `value`: The colour; a zero alpha restores the platform default.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported - Drawn by the view's layer
  /// - Windows: ⚠️ Containers and labels only - Other controls keep the theme colour
  /// - Linux: ⚠️ Applied through a CSS provider - The theme may override it
  /// - Android: ❌ Not applicable - Always ignored
  /// - iOS: ❌ Not applicable - Always ignored
  /// - OpenHarmony: ✅ Native ArkUI background colour; zero alpha resets the attribute.
  set backgroundColor(Color value) {
    final valuePointer = value.allocNative();
    c.native_view_set_background_color(nativeHandle, valuePointer.ref);
    Color.freeNative(valuePointer);
  }

  /// Gets the background colour.
  ///
  /// Returns: The colour set by SetBackgroundColor(); transparent by default.
  Color get backgroundColor {
    final raw = c.native_view_get_background_color(nativeHandle);
    return Color.fromNative(raw);
  }

  /// Sets the tooltip shown when the pointer rests on the view.
  ///
  /// - `value`: The text, or std::nullopt for none.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Native view tooltip.
  /// - Windows: ✅ Native tooltip for the selected view backend.
  /// - Linux: ✅ GTK tooltip.
  /// - Android: ❌ Stores the value without displaying it.
  /// - iOS: ❌ Stores the value without displaying it.
  /// - OpenHarmony: ⚠️ Native hover events and an API 18+ nonmodal SDK popup. The ContentSlot host must supply the companion NativeTooltipHost adapter. Empty text or std::nullopt clears the display. Calls require the owning UI thread. Hidden/disabled/detached views do not show pending tips.
  set tooltip(String? value) {
    final valueNative = value == null
        ? ffi.nullptr
        : value.toNativeUtf8().cast<ffi.Char>();
    c.native_view_set_tooltip(nativeHandle, valueNative);
    if (valueNative != ffi.nullptr) pkg_ffi.calloc.free(valueNative);
  }

  /// Gets the tooltip.
  ///
  /// Returns: The text set by SetTooltip(), or std::nullopt.
  String? get tooltip {
    final resultPointer = c.native_view_get_tooltip(nativeHandle);
    if (resultPointer == ffi.nullptr) return null;
    final result = resultPointer.cast<pkg_ffi.Utf8>().toDartString();
    c.free_c_str(resultPointer);
    return result;
  }

  /// Sets the accessible name announced by assistive technologies.
  ///
  /// - `value`: The accessible label, or std::nullopt to restore the control's default accessible name.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Native NSAccessibility label.
  /// - Windows: ✅ MSAA / UI Automation accessible name for Win32 and WinUI 3.
  /// - Linux: ✅ ATK accessible object name.
  /// - Android: ❌ Stores the value without applying it.
  /// - iOS: ❌ Stores the value without applying it.
  /// - OpenHarmony: ✅ Native ArkUI NODE_ACCESSIBILITY_TEXT attribute.
  set accessibilityLabel(String? value) {
    final valueNative = value == null
        ? ffi.nullptr
        : value.toNativeUtf8().cast<ffi.Char>();
    c.native_view_set_accessibility_label(nativeHandle, valueNative);
    if (valueNative != ffi.nullptr) pkg_ffi.calloc.free(valueNative);
  }

  /// Gets the accessible name set on this view.
  ///
  /// Returns: The text set by SetAccessibilityLabel(), or std::nullopt.
  String? get accessibilityLabel {
    final resultPointer = c.native_view_get_accessibility_label(nativeHandle);
    if (resultPointer == ffi.nullptr) return null;
    final result = resultPointer.cast<pkg_ffi.Utf8>().toDartString();
    c.free_c_str(resultPointer);
    return result;
  }

  /// Gives the view keyboard focus. Ignored for views that cannot take focus, such as a container or a label.
  void focus() {
    c.native_view_focus(nativeHandle);
  }

  /// Takes keyboard focus away from the view.
  void blur() {
    c.native_view_blur(nativeHandle);
  }

  /// Checks if the view has keyboard focus.
  ///
  /// Returns: true while the view is the window's focused control.
  bool get isFocused {
    return c.native_view_is_focused(nativeHandle);
  }

  /// Platform-specific native object behind this handle.
  ffi.Pointer<ffi.Void> get nativeObject =>
      c.native_view_get_native_object(nativeHandle);

  /// Registers [callback] for every `ViewEvent` this `View` emits.
  ///
  /// Delivered on the registering isolate, including events from native UI threads.
  /// The callback may return a Future; borrowed handles stay valid until it completes.
  /// Events queued before removal are skipped if their callback has not started.
  ListenerId addListener(FutureOr<void> Function(ViewEvent) callback) {
    final callable =
        ffi.NativeCallable<
          ffi.Void Function(
            ffi.Pointer<ffi.Void>,
            ffi.Uint64,
            ffi.Pointer<ffi.Void>,
          )
        >.listener((
          ffi.Pointer<ffi.Void> event,
          int delivery,
          ffi.Pointer<ffi.Void> _,
        ) {
          unawaited(
            NativeCallbacks.deliverEvent(
              delivery,
              () => event == ffi.nullptr
                  ? null
                  : ViewEvent.fromNative(
                      event.cast<c.native_view_event_t>().ref,
                    ),
              callback,
            ),
          );
        });
    return c.native_view_add_listener_async(
      nativeHandle,
      callable.nativeFunction.cast(),
      NativeCallbacks.userData(callable),
      NativeCallbacks.release,
    );
  }

  /// Unregisters a listener. Returns false if unknown.
  bool removeListener(ListenerId listenerId) =>
      c.native_view_remove_listener(nativeHandle, listenerId);
}

/// Read-only text.
///
/// **See also:** View for tree, geometry, layout and platform availability.
class Label extends View {
  /// Adopts a handle returned by the C API and releases it when this
  /// object becomes unreachable.
  Label.fromHandle(super.nativeHandle) : super.fromHandle();

  /// Wraps a handle owned elsewhere; releasing it stays the owner's job.
  Label.borrowed(super.nativeHandle) : super.borrowed();

  /// Creates a label.
  ///
  /// - `text`: Initial text.
  ///
  /// Returns `null` if the native side failed.
  static Label? create(String text) {
    final textNative = text.toNativeUtf8().cast<ffi.Char>();
    final handle = c.native_label_create(textNative);
    pkg_ffi.calloc.free(textNative);
    if (handle == 0) return null;
    return Label.fromHandle(handle);
  }

  /// Sets the text.
  ///
  /// - `value`: Any string; newlines start a new line.
  set text(String value) {
    final valueNative = value.toNativeUtf8().cast<ffi.Char>();
    c.native_label_set_text(nativeHandle, valueNative);
    pkg_ffi.calloc.free(valueNative);
  }

  /// Gets the text.
  ///
  /// Returns: The current text.
  String? get text {
    final resultPointer = c.native_label_get_text(nativeHandle);
    if (resultPointer == ffi.nullptr) return null;
    final result = resultPointer.cast<pkg_ffi.Utf8>().toDartString();
    c.free_c_str(resultPointer);
    return result;
  }

  /// Sets the text colour.
  ///
  /// - `value`: The colour; a zero alpha restores the platform default.
  set textColor(Color value) {
    final valuePointer = value.allocNative();
    c.native_label_set_text_color(nativeHandle, valuePointer.ref);
    Color.freeNative(valuePointer);
  }

  /// Gets the text colour.
  ///
  /// Returns: The colour set by SetTextColor(); transparent when at the default.
  Color get textColor {
    final raw = c.native_label_get_text_color(nativeHandle);
    return Color.fromNative(raw);
  }

  /// Sets the font size.
  ///
  /// - `value`: Size in points; 0 restores the platform default.
  set fontSize(double value) {
    c.native_label_set_font_size(nativeHandle, value);
  }

  /// Gets the font size.
  ///
  /// Returns: The size in points; 0 while at the platform default.
  double get fontSize {
    return c.native_label_get_font_size(nativeHandle);
  }

  /// Sets the font family name.
  ///
  /// - `value`: Family name (for example "Menlo" or "monospace"), or std::nullopt to restore the platform UI font.
  set fontFamily(String? value) {
    final valueNative = value == null
        ? ffi.nullptr
        : value.toNativeUtf8().cast<ffi.Char>();
    c.native_label_set_font_family(nativeHandle, valueNative);
    if (valueNative != ffi.nullptr) pkg_ffi.calloc.free(valueNative);
  }

  /// Gets the font family name.
  ///
  /// Returns: The family set by SetFontFamily(), or std::nullopt for the default.
  String? get fontFamily {
    final resultPointer = c.native_label_get_font_family(nativeHandle);
    if (resultPointer == ffi.nullptr) return null;
    final result = resultPointer.cast<pkg_ffi.Utf8>().toDartString();
    c.free_c_str(resultPointer);
    return result;
  }

  /// Sets the numeric font weight.
  ///
  /// - `value`: OpenType/CSS weight in 100..900 (400 regular, 700 bold); 0 restores the platform default weight.
  set fontWeight(int value) {
    c.native_label_set_font_weight(nativeHandle, value);
  }

  /// Gets the numeric font weight.
  ///
  /// Returns: The weight in 100..900, or 0 while at the platform default.
  int get fontWeight {
    return c.native_label_get_font_weight(nativeHandle);
  }

  /// Sets the horizontal placement of the text.
  ///
  /// - `value`: Start by default.
  set textAlignment(TextAlignment value) {
    c.native_label_set_text_alignment(nativeHandle, value.raw);
  }

  /// Gets the horizontal placement of the text.
  ///
  /// Returns: The alignment set by SetTextAlignment().
  TextAlignment get textAlignment {
    final raw = c.native_label_get_text_alignment(nativeHandle);
    return TextAlignment.fromValue(raw.value);
  }
}

/// A push button. Emits ButtonClickedEvent.
///
/// **See also:** View for tree, geometry, layout and platform availability.
class Button extends View {
  /// Adopts a handle returned by the C API and releases it when this
  /// object becomes unreachable.
  Button.fromHandle(super.nativeHandle) : super.fromHandle();

  /// Wraps a handle owned elsewhere; releasing it stays the owner's job.
  Button.borrowed(super.nativeHandle) : super.borrowed();

  /// Creates a button.
  ///
  /// - `text`: Initial title.
  ///
  /// Returns `null` if the native side failed.
  static Button? create(String text) {
    final textNative = text.toNativeUtf8().cast<ffi.Char>();
    final handle = c.native_button_create(textNative);
    pkg_ffi.calloc.free(textNative);
    if (handle == 0) return null;
    return Button.fromHandle(handle);
  }

  /// Sets the title.
  ///
  /// - `value`: The title.
  set text(String value) {
    final valueNative = value.toNativeUtf8().cast<ffi.Char>();
    c.native_button_set_text(nativeHandle, valueNative);
    pkg_ffi.calloc.free(valueNative);
  }

  /// Gets the title.
  ///
  /// Returns: The current title.
  String? get text {
    final resultPointer = c.native_button_get_text(nativeHandle);
    if (resultPointer == ffi.nullptr) return null;
    final result = resultPointer.cast<pkg_ffi.Utf8>().toDartString();
    c.free_c_str(resultPointer);
    return result;
  }

  /// Sets the font size.
  ///
  /// - `value`: Size in points; 0 restores the platform default.
  set fontSize(double value) {
    c.native_button_set_font_size(nativeHandle, value);
  }

  /// Gets the font size.
  ///
  /// Returns: The size in points; 0 while at the platform default.
  double get fontSize {
    return c.native_button_get_font_size(nativeHandle);
  }

  /// Sets the font family name.
  ///
  /// - `value`: Family name (for example "Menlo" or "monospace"), or std::nullopt to restore the platform UI font.
  set fontFamily(String? value) {
    final valueNative = value == null
        ? ffi.nullptr
        : value.toNativeUtf8().cast<ffi.Char>();
    c.native_button_set_font_family(nativeHandle, valueNative);
    if (valueNative != ffi.nullptr) pkg_ffi.calloc.free(valueNative);
  }

  /// Gets the font family name.
  ///
  /// Returns: The family set by SetFontFamily(), or std::nullopt for the default.
  String? get fontFamily {
    final resultPointer = c.native_button_get_font_family(nativeHandle);
    if (resultPointer == ffi.nullptr) return null;
    final result = resultPointer.cast<pkg_ffi.Utf8>().toDartString();
    c.free_c_str(resultPointer);
    return result;
  }

  /// Sets the numeric font weight.
  ///
  /// - `value`: OpenType/CSS weight in 100..900 (400 regular, 700 bold); 0 restores the platform default weight.
  set fontWeight(int value) {
    c.native_button_set_font_weight(nativeHandle, value);
  }

  /// Gets the numeric font weight.
  ///
  /// Returns: The weight in 100..900, or 0 while at the platform default.
  int get fontWeight {
    return c.native_button_get_font_weight(nativeHandle);
  }
}

/// Text entry. Emits TextFieldChangedEvent as the user types and TextFieldSubmittedEvent on Enter (single-line only).
///
/// **See also:** View for tree, geometry, layout and platform availability.
class TextField extends View {
  /// Adopts a handle returned by the C API and releases it when this
  /// object becomes unreachable.
  TextField.fromHandle(super.nativeHandle) : super.fromHandle();

  /// Wraps a handle owned elsewhere; releasing it stays the owner's job.
  TextField.borrowed(super.nativeHandle) : super.borrowed();

  /// Creates a text field.
  ///
  /// - `text`: Initial text.
  ///
  /// Returns `null` if the native side failed.
  static TextField? create(String text) {
    final textNative = text.toNativeUtf8().cast<ffi.Char>();
    final handle = c.native_text_field_create(textNative);
    pkg_ffi.calloc.free(textNative);
    if (handle == 0) return null;
    return TextField.fromHandle(handle);
  }

  /// Sets the text. Does not emit TextFieldChangedEvent.
  ///
  /// - `value`: The text.
  set text(String value) {
    final valueNative = value.toNativeUtf8().cast<ffi.Char>();
    c.native_text_field_set_text(nativeHandle, valueNative);
    pkg_ffi.calloc.free(valueNative);
  }

  /// Gets the text.
  ///
  /// Returns: The current text, including what the user has typed.
  String? get text {
    final resultPointer = c.native_text_field_get_text(nativeHandle);
    if (resultPointer == ffi.nullptr) return null;
    final result = resultPointer.cast<pkg_ffi.Utf8>().toDartString();
    c.free_c_str(resultPointer);
    return result;
  }

  /// Sets the text colour.
  ///
  /// - `value`: The colour; a zero alpha restores the platform default.
  set textColor(Color value) {
    final valuePointer = value.allocNative();
    c.native_text_field_set_text_color(nativeHandle, valuePointer.ref);
    Color.freeNative(valuePointer);
  }

  /// Gets the text colour.
  ///
  /// Returns: The colour set by SetTextColor(); transparent when at the default.
  Color get textColor {
    final raw = c.native_text_field_get_text_color(nativeHandle);
    return Color.fromNative(raw);
  }

  /// Sets the font size.
  ///
  /// - `value`: Size in points; 0 restores the platform default.
  set fontSize(double value) {
    c.native_text_field_set_font_size(nativeHandle, value);
  }

  /// Gets the font size.
  ///
  /// Returns: The size in points; 0 while at the platform default.
  double get fontSize {
    return c.native_text_field_get_font_size(nativeHandle);
  }

  /// Sets the font family name.
  ///
  /// - `value`: Family name (for example "Menlo" or "monospace"), or std::nullopt to restore the platform UI font.
  set fontFamily(String? value) {
    final valueNative = value == null
        ? ffi.nullptr
        : value.toNativeUtf8().cast<ffi.Char>();
    c.native_text_field_set_font_family(nativeHandle, valueNative);
    if (valueNative != ffi.nullptr) pkg_ffi.calloc.free(valueNative);
  }

  /// Gets the font family name.
  ///
  /// Returns: The family set by SetFontFamily(), or std::nullopt for the default.
  String? get fontFamily {
    final resultPointer = c.native_text_field_get_font_family(nativeHandle);
    if (resultPointer == ffi.nullptr) return null;
    final result = resultPointer.cast<pkg_ffi.Utf8>().toDartString();
    c.free_c_str(resultPointer);
    return result;
  }

  /// Sets the numeric font weight.
  ///
  /// - `value`: OpenType/CSS weight in 100..900 (400 regular, 700 bold); 0 restores the platform default weight.
  set fontWeight(int value) {
    c.native_text_field_set_font_weight(nativeHandle, value);
  }

  /// Gets the numeric font weight.
  ///
  /// Returns: The weight in 100..900, or 0 while at the platform default.
  int get fontWeight {
    return c.native_text_field_get_font_weight(nativeHandle);
  }

  /// Sets the horizontal placement of the text.
  ///
  /// - `value`: Start by default.
  set textAlignment(TextAlignment value) {
    c.native_text_field_set_text_alignment(nativeHandle, value.raw);
  }

  /// Gets the horizontal placement of the text.
  ///
  /// Returns: The alignment set by SetTextAlignment().
  TextAlignment get textAlignment {
    final raw = c.native_text_field_get_text_alignment(nativeHandle);
    return TextAlignment.fromValue(raw.value);
  }

  /// Sets the hint shown while the field is empty.
  ///
  /// - `value`: The hint, or std::nullopt for none.
  set placeholder(String? value) {
    final valueNative = value == null
        ? ffi.nullptr
        : value.toNativeUtf8().cast<ffi.Char>();
    c.native_text_field_set_placeholder(nativeHandle, valueNative);
    if (valueNative != ffi.nullptr) pkg_ffi.calloc.free(valueNative);
  }

  /// Gets the hint shown while the field is empty.
  ///
  /// Returns: The hint set by SetPlaceholder(), or std::nullopt.
  String? get placeholder {
    final resultPointer = c.native_text_field_get_placeholder(nativeHandle);
    if (resultPointer == ffi.nullptr) return null;
    final result = resultPointer.cast<pkg_ffi.Utf8>().toDartString();
    c.free_c_str(resultPointer);
    return result;
  }

  /// Sets whether the user can change the text.
  ///
  /// - `value`: false makes the field read-only but still selectable.
  set isEditable(bool value) {
    c.native_text_field_set_editable(nativeHandle, value);
  }

  /// Checks if the user can change the text.
  ///
  /// Returns: true unless SetEditable(false) was called.
  bool get isEditable {
    return c.native_text_field_is_editable(nativeHandle);
  }

  /// Sets password entry: the glyphs are masked.
  ///
  /// - `value`: true to mask the text.
  ///
  /// **Note:** OpenHarmony ignores this call on a multi-line field; its public TextArea input types do not include password entry.
  set isSecure(bool value) {
    c.native_text_field_set_secure(nativeHandle, value);
  }

  /// Checks if the text is masked.
  ///
  /// Returns: true after SetSecure(true).
  bool get isSecure {
    return c.native_text_field_is_secure(nativeHandle);
  }

  /// Sets multi-line editing. Enter then inserts a newline instead of emitting TextFieldSubmittedEvent.
  ///
  /// - `value`: true for a multi-line field.
  ///
  /// **Note:** OpenHarmony ignores enabling multi-line while secure input is active. Otherwise it replaces the native input node, preserving the View id, text, appearance and tree position. Native focus and selection reset.
  set isMultiline(bool value) {
    c.native_text_field_set_multiline(nativeHandle, value);
  }

  /// Checks if the field is multi-line.
  ///
  /// Returns: true after SetMultiline(true).
  bool get isMultiline {
    return c.native_text_field_is_multiline(nativeHandle);
  }

  /// Sets whether the field draws its standard system border and bezel.
  ///
  /// - `value`: true for the standard border (the default), false for a chromeless field embedded inside custom host drawing.
  set isBordered(bool value) {
    c.native_text_field_set_bordered(nativeHandle, value);
  }

  /// Checks if the field draws its standard system border.
  ///
  /// Returns: true unless SetBordered(false) was called.
  bool get isBordered {
    return c.native_text_field_is_bordered(nativeHandle);
  }

  /// Sets the text selection or caret position in UTF-16 code units.
  ///
  /// Out-of-bounds offsets are clamped to the current text length.
  ///
  /// - `value`: Start offset and selection length in UTF-16 code units.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Supported while the field is being edited (has an active field editor).
  /// - Windows: ✅ Fully supported on Win32 and WinUI 3.
  /// - Linux: ✅ Fully supported on single-line and multi-line fields.
  /// - Android: ❌ Not applicable - Ignored.
  /// - iOS: ❌ Not applicable - Ignored.
  /// - OpenHarmony: ❌ Not implemented - Ignored.
  set selection(TextRange value) {
    final valuePointer = value.allocNative();
    c.native_text_field_set_selection(nativeHandle, valuePointer.ref);
    TextRange.freeNative(valuePointer);
  }

  /// Gets the current text selection or caret range in UTF-16 code units.
  ///
  /// Returns: The selected range, or `{0, 0}` when unavailable.
  ///
  /// **See also:** SetSelection() for platform availability.
  TextRange get selection {
    final raw = c.native_text_field_get_selection(nativeHandle);
    return TextRange.fromNative(raw);
  }

  /// Checks if an input method (IME) composition is currently active.
  ///
  /// Returns: true while uncommitted IME preedit text is present, false otherwise.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Checks NSTextInputClient hasMarkedText on the active field editor.
  /// - Windows: ✅ Checks IMM32 composition string on Win32; false on WinUI 3.
  /// - Linux: ⚠️ Tracks GTK preedit state on single-line entries.
  /// - Android: ❌ Always false.
  /// - iOS: ❌ Always false.
  /// - OpenHarmony: ❌ Always false.
  bool get isComposing {
    return c.native_text_field_is_composing(nativeHandle);
  }
}

/// Shows an Image, scaled to fit while keeping its aspect ratio.
///
/// **See also:** View for tree, geometry, layout and platform availability.
class ImageView extends View {
  /// Adopts a handle returned by the C API and releases it when this
  /// object becomes unreachable.
  ImageView.fromHandle(super.nativeHandle) : super.fromHandle();

  /// Wraps a handle owned elsewhere; releasing it stays the owner's job.
  ImageView.borrowed(super.nativeHandle) : super.borrowed();

  /// Creates an empty image view.
  ///
  /// Returns `null` if the native side failed.
  static ImageView? create() {
    final handle = c.native_image_view_create();
    if (handle == 0) return null;
    return ImageView.fromHandle(handle);
  }

  /// Sets the image to show.
  ///
  /// - `value`: The image, or nullptr to show nothing.
  set image(Image? value) {
    c.native_image_view_set_image(nativeHandle, value?.nativeHandle ?? 0);
  }

  /// Gets the image shown.
  ///
  /// Returns: The image set by SetImage(), or nullptr.
  Image? get image {
    final handle = c.native_image_view_get_image(nativeHandle);
    if (handle == 0) return null;
    return Image.fromHandle(handle);
  }
}
