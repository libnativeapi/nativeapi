// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

// ignore_for_file: unused_import, unnecessary_import

import 'dart:async';
import 'dart:ffi' as ffi;

import 'package:cnativeapi/cnativeapi.dart' as c;
import 'package:ffi/ffi.dart' as pkg_ffi;

import 'foundation/geometry.dart';
import 'image.dart';
import 'menu.dart';
import 'view.dart';

import 'support.dart';

import 'callbacks.dart';

typedef TrayIconId = int;

/// Defines how the context menu is triggered for a tray icon.
///
/// This enum specifies which mouse interactions should display the tray icon's context menu. The values align with tray icon event types for consistency.
enum ContextMenuTrigger {
  /// Context menu is not automatically triggered by mouse events.
  ///
  /// The application must call OpenContextMenu() explicitly to display the menu. Use this when you want full control over when the menu appears. On Linux this requires X11 and a host that reports right clicks (KDE); GNOME's AppIndicator extension never does. Native Wayland apps, and any app that wants its menu on GNOME, must use Clicked or RightClicked.
  none(0),

  /// Context menu is triggered on TrayIconClickedEvent.
  ///
  /// Automatically opens the context menu when the tray icon is left-clicked. This is common on some Linux desktop environments.
  clicked(1),

  /// Context menu is triggered on TrayIconRightClickedEvent.
  ///
  /// Automatically opens the context menu when the tray icon is right-clicked. This follows the convention on Windows and most desktop environments.
  rightClicked(2),

  /// Context menu is triggered on TrayIconDoubleClickedEvent.
  ///
  /// Automatically opens the context menu when the tray icon is double-clicked. Less common but useful for applications that use single-click for another action. On Linux this requires X11 and a host that delivers activation events.
  doubleClicked(3);

  /// Creates a [ContextMenuTrigger] with its native integer [value].
  const ContextMenuTrigger(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [ContextMenuTrigger] matching [value], falling back to [ContextMenuTrigger.none].
  static ContextMenuTrigger fromValue(int value) => switch (value) {
    0 => ContextMenuTrigger.none,
    1 => ContextMenuTrigger.clicked,
    2 => ContextMenuTrigger.rightClicked,
    3 => ContextMenuTrigger.doubleClicked,
    _ => ContextMenuTrigger.none,
  };

  /// The corresponding raw C enum value.
  c.native_context_menu_trigger_t get raw =>
      c.native_context_menu_trigger_t.fromValue(value);
}

/// Where a tray icon's image sits relative to its title.
///
/// Only meaningful where a tray icon can show an image and a title side by side, which today is the macOS menu bar.
enum TrayIconPosition {
  /// The image is drawn before (to the left of) the title. The default.
  left(0),

  /// The image is drawn after (to the right of) the title.
  right(1);

  /// Creates a [TrayIconPosition] with its native integer [value].
  const TrayIconPosition(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [TrayIconPosition] matching [value], falling back to [TrayIconPosition.left].
  static TrayIconPosition fromValue(int value) => switch (value) {
    0 => TrayIconPosition.left,
    1 => TrayIconPosition.right,
    _ => TrayIconPosition.left,
  };

  /// The corresponding raw C enum value.
  c.native_tray_icon_position_t get raw =>
      c.native_tray_icon_position_t.fromValue(value);
}

/// Base class for all tray icon-related events.
///
/// This class provides common functionality for tray icon events.
sealed class TrayIconEvent {
  /// Creates a [TrayIconEvent].
  const TrayIconEvent();

  /// Reads the event out of its C form. Returns null for a variant this
  /// binding does not know about.
  static TrayIconEvent? fromNative(c.native_tray_icon_event_t raw) {
    if (raw.typeAsInt ==
        c
            .native_tray_icon_event_type_t
            .NATIVE_TRAY_ICON_EVENT_TYPE_CLICKED
            .value) {
      return TrayIconClickedEvent(trayIconId: raw.data.clicked.tray_icon_id);
    }
    if (raw.typeAsInt ==
        c
            .native_tray_icon_event_type_t
            .NATIVE_TRAY_ICON_EVENT_TYPE_RIGHT_CLICKED
            .value) {
      return TrayIconRightClickedEvent(
        trayIconId: raw.data.right_clicked.tray_icon_id,
      );
    }
    if (raw.typeAsInt ==
        c
            .native_tray_icon_event_type_t
            .NATIVE_TRAY_ICON_EVENT_TYPE_DOUBLE_CLICKED
            .value) {
      return TrayIconDoubleClickedEvent(
        trayIconId: raw.data.double_clicked.tray_icon_id,
      );
    }
    return null;
  }
}

/// Tray icon clicked event.
///
/// This event is fired when a tray icon is clicked (left-clicked).
final class TrayIconClickedEvent extends TrayIconEvent {
  /// Creates a [TrayIconClickedEvent].
  const TrayIconClickedEvent({required this.trayIconId});

  final TrayIconId trayIconId;
}

/// Tray icon right-clicked event.
///
/// This event is fired when a tray icon is right-clicked.
final class TrayIconRightClickedEvent extends TrayIconEvent {
  /// Creates a [TrayIconRightClickedEvent].
  const TrayIconRightClickedEvent({required this.trayIconId});

  final TrayIconId trayIconId;
}

/// Tray icon double-clicked event.
///
/// This event is fired when a tray icon is double-clicked.
final class TrayIconDoubleClickedEvent extends TrayIconEvent {
  /// Creates a [TrayIconDoubleClickedEvent].
  const TrayIconDoubleClickedEvent({required this.trayIconId});

  final TrayIconId trayIconId;
}

/// TrayIcon represents a system tray icon (notification area icon).
///
/// This class provides a cross-platform interface for creating and managing system tray icons. System tray icons appear in the notification area of the desktop and provide quick access to application functionality through context menus and click events.
///
/// The class supports:
/// - Setting custom icons (including base64-encoded images)
/// - Displaying text titles and tooltips
/// - Context menus for user interaction
/// - Event emission for mouse clicks (TrayIconClickedEvent, TrayIconRightClickedEvent, TrayIconDoubleClickedEvent)
/// - Visibility control
///
/// **Example**
///
/// ```cpp
/// // Create a tray icon
/// auto tray_icon = std::make_shared<TrayIcon>();
/// tray_icon->SetIcon("path/to/icon.png");
/// tray_icon->SetTooltip("My Application");
///
/// // Set up event listeners
/// tray_icon->AddListener<TrayIconClickedEvent>([](const TrayIconClickedEvent&
/// event) {
///     // Handle left click - show/hide main window
///     main_window->IsVisible() ? main_window->Hide() : main_window->Show();
/// });
///
/// // Attach the context menu up front and let a trigger open it. Replace the
/// // menu with SetContextMenu() when its contents change.
/// auto menu = std::make_shared<Menu>();
/// menu->AddItem(std::make_shared<MenuItem>("Exit"));
/// tray_icon->SetContextMenu(menu);
/// tray_icon->SetContextMenuTrigger(ContextMenuTrigger::RightClicked);
///
/// // Show the tray icon
/// tray_icon->SetVisible(true);
/// ```
///
/// **Note:** Platform availability:
/// - macOS: ✅ Native status items
/// - Windows: ✅ Native notification-area items
/// - Linux: ⚠️ Requires a compatible tray host
/// - Android: ❌ System tray API unavailable
/// - iOS: ❌ System tray API unavailable
/// - OpenHarmony: ⚠️ HMS desktop status service required; see the limits below
///
/// **Note:** HarmonyOS desktop uses public HMS StatusBarManager after the owning UI environment/context is attached. At most one item is visible per app. Visibility, icon, template and hover-text changes are asynchronous: getters change only after SDK success; setters issued while a request is pending are coalesced. SetVisible returns submission status and rejects a pending request. A missing service (including the phone profile) rejects registration. Destroying the last wrapper requests removal; HMS may refuse removal without a foreground window, in which case cleanup retries on actual owning-Ability activation. Only left-click events are available. Bounds are unavailable (empty rectangle). Right-click menus use the native SDK (20 top-level items, two levels, 20 children, grouped separators, icons and selected states). Disabled items, mixed states, accelerators, item tooltips and deeper/submenu separators cannot be represented: an initial incompatible menu rejects registration; an incompatible live update clears the native menu. The SDK may append its own Exit command. Clicked/DoubleClicked triggers are ignored. Native menu lifecycle/right/double-click events and programmatic Open/Close are unavailable. Title/size/position/content view are configuration metadata only on HarmonyOS.
///
/// **Note:** This class uses the PIMPL idiom to hide platform-specific implementation details and ensure binary compatibility across different platforms.
///
/// **Note:** Do not attach the menu in a TrayIconRightClickedEvent listener and open it with OpenContextMenu(): on Linux the tray host renders the menu itself. GNOME's AppIndicator extension never reports a right click, and Wayland has no local popup, so such an icon does nothing when clicked.
class TrayIcon implements ffi.Finalizable {
  /// Adopts a handle returned by the C API and releases it when this
  /// object becomes unreachable.
  TrayIcon.fromHandle(this.nativeHandle) : _owned = true {
    if (ffi.sizeOf<ffi.IntPtr>() >= 8) {
      _finalizer.attach(
        this,
        ffi.Pointer<ffi.Void>.fromAddress(nativeHandle),
        detach: this,
      );
    } else {
      final box = c.native_handle_box(nativeHandle);
      if (box != ffi.nullptr) {
        _finalizerBox = box;
        _boxedFinalizer.attach(this, box, detach: this);
      }
    }
  }

  /// Wraps a handle owned elsewhere; releasing it stays the owner's job.
  TrayIcon.borrowed(this.nativeHandle) : _owned = false;

  /// The underlying handle-table entry.
  final int nativeHandle;
  final bool _owned;
  bool _disposed = false;
  ffi.Pointer<ffi.Void>? _finalizerBox;

  static final _finalizer = ffi.NativeFinalizer(
    ffi.Native.addressOf<
      ffi.NativeFunction<ffi.Void Function(ffi.Pointer<ffi.Void>)>
    >(c.native_handle_finalize),
  );

  static final _boxedFinalizer = ffi.NativeFinalizer(
    ffi.Native.addressOf<
      ffi.NativeFunction<ffi.Void Function(ffi.Pointer<ffi.Void>)>
    >(c.native_handle_finalize_box),
  );

  /// Releases the Dart wrapper handle now instead of waiting for garbage
  /// collection.
  ///
  /// When wrapping an existing native object owned by the host (such as a
  /// Flutter window), this releases only the wrapper and its listeners and
  /// does not close or destroy the underlying native object.
  void dispose() {
    if (!_owned || _disposed) return;
    _disposed = true;
    if (ffi.sizeOf<ffi.IntPtr>() >= 8) {
      _finalizer.detach(this);
    } else {
      _boxedFinalizer.detach(this);
      final box = _finalizerBox;
      _finalizerBox = null;
      if (box != null && box != ffi.nullptr) {
        c.native_handle_box_free(box);
      }
    }
    c.native_tray_icon_free(nativeHandle);
  }

  /// Default constructor for TrayIcon.
  ///
  /// Creates a new tray icon instance with platform-specific initialization. The icon will not be visible until SetVisible(true) is called. This constructor handles all platform-specific setup internally. Uses the default persistent host identifier described by TrayIcon(const std::string&).
  ///
  /// Returns `null` if the native side failed.
  static TrayIcon? create() {
    final handle = c.native_tray_icon_create();
    if (handle == 0) return null;
    return TrayIcon.fromHandle(handle);
  }

  /// Creates a tray icon with a persistent host identifier.
  ///
  /// This name is fixed before registration and cannot be changed afterwards. It lets the tray host remember an icon's position and visibility across sessions. It is separate from GetId(), the process-local numeric object ID.
  ///
  /// On Linux the default is the default GApplication's application ID, falling back to the executable basename, then GLib's program name. The first live icon uses that name; additional icons use -2, -3, etc. Released names can be reused, and creating another icon never renames an existing one. Specify names explicitly when icon creation order can vary between sessions.
  ///
  /// - `identifier`: Stable UTF-8 name without embedded NULs. Empty selects the platform default. Use a different name for each logical icon.
  ///
  /// Returns `null` if the native side failed.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported - Maps to NSStatusItem.autosaveName; empty leaves it unset
  /// - Windows: ⚠️ Recorded only - The notification area uses its own identity
  /// - Linux: ✅ Fully supported - Maps to the immutable StatusNotifierItem Id
  /// - Android: ❌ Not applicable - Always ignored
  /// - iOS: ❌ Not applicable - Always ignored
  /// - OpenHarmony: ⚠️ Recorded only - HarmonyOS status items use the application identity
  static TrayIcon? createWithIdentifier(String identifier) {
    final identifierNative = identifier.toNativeUtf8().cast<ffi.Char>();
    final handle = c.native_tray_icon_create_with_identifier(identifierNative);
    pkg_ffi.calloc.free(identifierNative);
    if (handle == 0) return null;
    return TrayIcon.fromHandle(handle);
  }

  /// Constructor that wraps an existing platform-specific tray icon.
  ///
  /// This constructor is typically used internally by the TrayManager to wrap existing system tray icons.
  ///
  /// - `tray`: Pointer to the platform-specific tray icon object
  ///
  /// Returns `null` if the native side failed.
  static TrayIcon? createWithTray(ffi.Pointer<ffi.Void> tray) {
    final handle = c.native_tray_icon_create_with_tray(tray);
    if (handle == 0) return null;
    return TrayIcon.fromHandle(handle);
  }

  /// Get the unique identifier for this tray icon.
  ///
  /// Returns: The unique identifier for this tray icon
  TrayIconId getId() {
    return c.native_tray_icon_get_id(nativeHandle);
  }

  /// Gets the persistent host identifier.
  ///
  /// Returns: The name used by the host, or an empty string if unset or unsupported.
  ///
  /// **See also:** TrayIcon(const std::string&) for platform availability.
  String? get identifier {
    final resultPointer = c.native_tray_icon_get_identifier(nativeHandle);
    if (resultPointer == ffi.nullptr) return null;
    final result = resultPointer.cast<pkg_ffi.Utf8>().toDartString();
    c.free_c_str(resultPointer);
    return result;
  }

  /// Set the icon image for the tray icon using an Image object.
  ///
  /// This is the preferred method for setting the tray icon image as it provides type safety and better control over image handling.
  ///
  /// **Example**
  ///
  /// ```cpp
  /// // Using file path
  /// auto icon = Image::FromFile("/path/to/icon.png");
  /// trayIcon->SetIcon(icon);
  ///
  /// // Using base64 data
  /// auto icon = Image::FromBase64("data:image/png;base64,iVBORw0KGgo...");
  /// trayIcon->SetIcon(icon);
  ///
  /// // Using raw RGBA data
  /// std::vector<uint8_t> pixels = {...};
  /// auto icon = Image::FromRawData(pixels.data(), 32, 32, ImagePixelFormat::RGBA32);
  /// trayIcon->SetIcon(icon);
  ///
  /// // Clear icon
  /// trayIcon->SetIcon(nullptr);
  /// ```
  ///
  /// - `value`: Shared pointer to an Image object, or nullptr to clear the icon
  set icon(Image? value) {
    c.native_tray_icon_set_icon(nativeHandle, value?.nativeHandle ?? 0);
  }

  /// Get the current icon image of the tray icon.
  ///
  /// Returns: A shared pointer to the current Image object, or nullptr if no icon is set
  Image? get icon {
    final handle = c.native_tray_icon_get_icon(nativeHandle);
    if (handle == 0) return null;
    return Image.fromHandle(handle);
  }

  /// Sets whether the icon is drawn as a template image.
  ///
  /// A template image contributes only its alpha channel; the system paints it in the system tray's foreground colour, following appearance changes. macOS also handles highlighting while the menu is open. Turn it on for monochrome glyphs, leave it off for icons that carry their own colours. Off by default.
  ///
  /// Takes effect immediately, also for an icon that is already set. The Image passed to SetIcon() is never modified.
  ///
  /// - `value`: true to draw the icon as a template image
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported - Maps to NSImage.template
  /// - Windows: ✅ Uses the taskbar light/dark setting or high-contrast text colour
  /// - Linux: ⚠️ Uses the desktop portal colour scheme, GTK fallback, or Omarchy foreground; independently themed panels may differ
  /// - Android: ❌ Not applicable - Always ignored
  /// - iOS: ❌ Not applicable - Always ignored
  /// - OpenHarmony: ⚠️ HarmonyOS desktop - HMS selects white/black alpha masks; updates are asynchronous
  set isIconTemplate(bool value) {
    c.native_tray_icon_set_icon_template(nativeHandle, value);
  }

  /// Checks if the icon is drawn as a template image.
  ///
  /// Returns: true if the icon is drawn as a template image
  ///
  /// **See also:** SetIconTemplate() for platform availability.
  bool get isIconTemplate {
    return c.native_tray_icon_is_icon_template(nativeHandle);
  }

  /// Sets the size the icon is drawn at.
  ///
  /// The default is 18 x 18 points, the conventional size of a menu bar icon. A size with a zero or negative dimension draws the icon at the image's own size, which is how a wide icon keeps its aspect ratio.
  ///
  /// Takes effect immediately, also for an icon that is already set. The Image passed to SetIcon() is never modified.
  ///
  /// - `value`: Icon size in points
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported
  /// - Windows: ⚠️ Recorded only - The notification area dictates the icon size
  /// - Linux: ⚠️ Recorded only - The panel dictates the icon size
  /// - Android: ❌ Not applicable - Always ignored
  /// - iOS: ❌ Not applicable - Always ignored
  /// - OpenHarmony: ⚠️ Recorded only - HMS controls size; non-finite/non-positive requests are ignored
  set iconSize(Size value) {
    final valuePointer = value.allocNative();
    c.native_tray_icon_set_icon_size(nativeHandle, valuePointer.ref);
    Size.freeNative(valuePointer);
  }

  /// Gets the size the icon is drawn at.
  ///
  /// Returns: The size passed to SetIconSize(), or 18 x 18 if it was never called
  ///
  /// **See also:** SetIconSize() for platform availability.
  Size get iconSize {
    final raw = c.native_tray_icon_get_icon_size(nativeHandle);
    return Size.fromNative(raw);
  }

  /// Sets where the icon sits relative to the title.
  ///
  /// - `value`: Side of the title the icon is drawn on
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported - Maps to NSButton.imagePosition
  /// - Windows: ⚠️ Recorded only - Tray icons have no title
  /// - Linux: ⚠️ Recorded only - The panel decides the layout
  /// - Android: ❌ Not applicable - Always ignored
  /// - iOS: ❌ Not applicable - Always ignored
  /// - OpenHarmony: ⚠️ Recorded only - HMS controls layout and has no inline tray title
  set iconPosition(TrayIconPosition value) {
    c.native_tray_icon_set_icon_position(nativeHandle, value.raw);
  }

  /// Gets where the icon sits relative to the title.
  ///
  /// Returns: The position passed to SetIconPosition(), TrayIconPosition::Left by default
  ///
  /// **See also:** SetIconPosition() for platform availability.
  TrayIconPosition get iconPosition {
    final raw = c.native_tray_icon_get_icon_position(nativeHandle);
    return TrayIconPosition.fromValue(raw.value);
  }

  /// Set the title text for the tray icon.
  ///
  /// On platforms that support it (primarily macOS), the title text is displayed next to the icon in the status bar. On other platforms, this may be used internally for identification purposes.
  ///
  /// - `title`: The title text to display, or std::nullopt to clear the title
  ///
  /// **Note:** On Windows and most Linux desktop environments, tray icons do not display title text directly.
  void setTitle(String? title) {
    final titleNative = title == null
        ? ffi.nullptr
        : title.toNativeUtf8().cast<ffi.Char>();
    c.native_tray_icon_set_title(nativeHandle, titleNative);
    if (titleNative != ffi.nullptr) pkg_ffi.calloc.free(titleNative);
  }

  /// Get the current title text of the tray icon.
  ///
  /// Returns: The current title text as an optional string, or std::nullopt if no title is set
  String? getTitle() {
    final resultPointer = c.native_tray_icon_get_title(nativeHandle);
    if (resultPointer == ffi.nullptr) return null;
    final result = resultPointer.cast<pkg_ffi.Utf8>().toDartString();
    c.free_c_str(resultPointer);
    return result;
  }

  /// Set the tooltip text for the tray icon.
  ///
  /// The tooltip appears when the user hovers the mouse over the tray icon. This is supported on all platforms and is useful for providing additional context about the application's current state.
  ///
  /// **Example**
  ///
  /// ```cpp
  /// tray_icon->SetTooltip("MyApp - Status: Connected");
  /// tray_icon->SetTooltip(std::nullopt); // Clear tooltip
  /// ```
  ///
  /// - `tooltip`: The tooltip text to display on hover, or std::nullopt to clear the tooltip
  void setTooltip(String? tooltip) {
    final tooltipNative = tooltip == null
        ? ffi.nullptr
        : tooltip.toNativeUtf8().cast<ffi.Char>();
    c.native_tray_icon_set_tooltip(nativeHandle, tooltipNative);
    if (tooltipNative != ffi.nullptr) pkg_ffi.calloc.free(tooltipNative);
  }

  /// Get the current tooltip text of the tray icon.
  ///
  /// Returns: The current tooltip text as an optional string, or std::nullopt if no tooltip is set
  String? getTooltip() {
    final resultPointer = c.native_tray_icon_get_tooltip(nativeHandle);
    if (resultPointer == ffi.nullptr) return null;
    final result = resultPointer.cast<pkg_ffi.Utf8>().toDartString();
    c.free_c_str(resultPointer);
    return result;
  }

  /// Sets a view that replaces the icon and title with custom content.
  ///
  /// The view becomes the root of its own tree, like a window's content view: build it with any View, Label, Button, ImageView or other control, or wrap a native view (a Flutter view, say) with View(void*). While a content view is set, the icon and title are not drawn; they are kept and come back once the content view is cleared.
  ///
  /// The item is as wide as the view's preferred width, or its intrinsic width where the preferred width is 0 (a Row or Column sizes to its content), and follows it when either changes. The height is the menu bar's thickness unless a preferred height is set; the view is centred vertically and clipped to the menu bar. SetFrame() on the view is ignored.
  ///
  /// Clicks on containers, labels and image views fall through to the tray icon and emit its events as usual; interactive controls (a Button, a TextField, a wrapped native view) receive their own input.
  ///
  /// - `value`: The view to show, or nullptr to go back to the icon and title. A view that has a parent is removed from it first. Do not add the view to another parent while it is the content view.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported - Fills the NSStatusItem's whole window, padding included
  /// - Windows: ⚠️ Recorded only - The notification area shows only an icon
  /// - Linux: ⚠️ Recorded only - StatusNotifierItem shows only an icon
  /// - Android: ❌ Not applicable - Always ignored
  /// - iOS: ❌ Not applicable - Always ignored
  /// - OpenHarmony: ⚠️ Recorded only - HMS status items do not host custom views
  set contentView(View? value) {
    c.native_tray_icon_set_content_view(nativeHandle, value?.nativeHandle ?? 0);
  }

  /// Gets the custom content view.
  ///
  /// Returns: The view passed to SetContentView(), or nullptr if none is set.
  ///
  /// **See also:** SetContentView() for platform availability.
  View? get contentView {
    final handle = c.native_tray_icon_get_content_view(nativeHandle);
    if (handle == 0) return null;
    return View.fromHandle(handle);
  }

  /// Set the context menu for the tray icon.
  ///
  /// The context menu is displayed when the user right-clicks (or equivalent platform-specific action) on the tray icon. The menu provides the primary interface for user interaction with the application.
  ///
  /// **Example**
  ///
  /// ```cpp
  /// Menu context_menu;
  /// context_menu.AddItem(context_menu.CreateItem("Show Window"));
  /// context_menu.AddSeparator();
  /// context_menu.AddItem(context_menu.CreateItem("Exit"));
  /// tray_icon->SetContextMenu(context_menu);
  /// ```
  ///
  /// - `menu`: The Menu object containing the context menu items
  ///
  /// **Note:** The Menu object is copied internally, so the original menu object's lifetime doesn't need to extend beyond this call.
  void setContextMenu(Menu? menu) {
    c.native_tray_icon_set_context_menu(nativeHandle, menu?.nativeHandle ?? 0);
  }

  /// Get the current context menu of the tray icon.
  ///
  /// Returns: A copy of the current context Menu object
  Menu? getContextMenu() {
    final handle = c.native_tray_icon_get_context_menu(nativeHandle);
    if (handle == 0) return null;
    return Menu.fromHandle(handle);
  }

  /// Set the context menu trigger behavior.
  ///
  /// Determines which mouse interactions will automatically display the context menu. By default, the trigger is set to None, requiring explicit control via OpenContextMenu() or by setting a trigger mode.
  ///
  /// On Linux, Clicked and RightClicked export a menu for the tray host to render. None and DoubleClicked use a local popup and require X11. Native Wayland applications must use Clicked or RightClicked. GNOME AppIndicators reserves single clicks for host menus and sends activation only on a double click. It never reports a right click either, so with None (or DoubleClicked) and no exported menu, single clicks and right clicks on GNOME do nothing.
  ///
  /// **Example**
  ///
  /// ```cpp
  /// // Right click shows menu (common on Windows/Linux)
  /// tray_icon->SetContextMenuTrigger(ContextMenuTrigger::RightClicked);
  ///
  /// // Left click shows menu (common on some Linux environments and macOS)
  /// tray_icon->SetContextMenuTrigger(ContextMenuTrigger::Clicked);
  ///
  /// // Double click shows menu
  /// tray_icon->SetContextMenuTrigger(ContextMenuTrigger::DoubleClicked);
  ///
  /// // Manual control (default) - handle events yourself. Not portable: on
  /// // Linux it needs X11 and a host that reports right clicks (not GNOME).
  /// tray_icon->SetContextMenuTrigger(ContextMenuTrigger::None);
  /// tray_icon->AddListener<TrayIconRightClickedEvent>([&](const auto& e) {
  ///   // Custom logic before showing menu
  ///   tray_icon->OpenContextMenu();
  /// });
  /// ```
  ///
  /// - `trigger`: The desired trigger behavior
  ///
  /// **Note:** When set to ContextMenuTrigger::None (default), the context menu will only appear when OpenContextMenu() is called explicitly, giving you full control over menu display through event listeners.
  void setContextMenuTrigger(ContextMenuTrigger trigger) {
    c.native_tray_icon_set_context_menu_trigger(nativeHandle, trigger.raw);
  }

  /// Get the current context menu trigger behavior.
  ///
  /// Returns: The current ContextMenuTrigger setting
  ContextMenuTrigger getContextMenuTrigger() {
    final raw = c.native_tray_icon_get_context_menu_trigger(nativeHandle);
    return ContextMenuTrigger.fromValue(raw.value);
  }

  /// Get the screen coordinates and dimensions of the tray icon.
  ///
  /// Returns the bounding rectangle of the tray icon in screen coordinates. This can be useful for positioning popup windows or dialogs relative to the tray icon.
  ///
  /// Returns: Rectangle containing the screen position and size of the tray icon
  ///
  /// **Note:** The accuracy of this information varies by platform:
  /// - macOS: Precise bounds of the status item
  /// - Windows: Approximate location of the notification area
  /// - Linux: Depends on the desktop environment and system tray implementation
  Rectangle getBounds() {
    final raw = c.native_tray_icon_get_bounds(nativeHandle);
    return Rectangle.fromNative(raw);
  }

  /// Set the visibility of the tray icon in the system tray.
  ///
  /// Controls whether the tray icon is visible in the system notification area. This method replaces the previous Show() and Hide() methods for a more unified interface.
  ///
  /// **Example**
  ///
  /// ```cpp
  /// // Show the tray icon
  /// tray_icon->SetVisible(true);
  ///
  /// // Hide the tray icon
  /// tray_icon->SetVisible(false);
  /// ```
  ///
  /// - `visible`: true to make the icon visible, false to hide it
  ///
  /// Returns: true if the visibility was successfully changed, false otherwise
  ///
  /// **Note:** On some platforms, showing a tray icon may fail if the system tray is not available or if there are too many icons.
  bool setVisible(bool visible) {
    return c.native_tray_icon_set_visible(nativeHandle, visible);
  }

  /// Check if the tray icon is currently visible.
  ///
  /// Returns: true if the icon is visible in the system tray, false otherwise
  bool isVisible() {
    return c.native_tray_icon_is_visible(nativeHandle);
  }

  /// Display the context menu at the tray icon's location.
  ///
  /// Opens the context menu at a default position near the tray icon. This is a convenience method that automatically determines an appropriate position based on the tray icon's current location.
  ///
  /// **Example**
  ///
  /// ```cpp
  /// // Open context menu at default location
  /// tray_icon->OpenContextMenu();
  /// ```
  ///
  /// Returns: true if the menu was successfully opened, false otherwise
  ///
  /// **Note:** The exact positioning behavior may vary by platform:
  /// - macOS: Menu appears below the status item
  /// - Windows: Menu appears near the notification area
  /// - Linux: X11 menus appear at the cursor. Native Wayland returns false with a warning; use Clicked or RightClicked for a host-rendered menu.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Supported - Appears below the status item
  /// - Windows: ✅ Supported - Appears near the notification area
  /// - Linux: ⚠️ X11 only - No parent surface/input serial is available on Wayland
  /// - Android: ❌ Not supported - Returns false
  /// - iOS: ❌ Not supported - Returns false
  /// - OpenHarmony: ❌ Not supported - Returns false
  bool openContextMenu() {
    return c.native_tray_icon_open_context_menu(nativeHandle);
  }

  /// Close the currently displayed context menu.
  ///
  /// Closes the tray icon's context menu if it is currently visible. This allows for programmatic dismissal of the menu. On Linux, only a local X11 popup can be dismissed; returns false while a host-rendered dbusmenu is reported open because SNI has no close operation.
  ///
  /// **Example**
  ///
  /// ```cpp
  /// // Close the context menu programmatically
  /// tray_icon->CloseContextMenu();
  /// ```
  ///
  /// Returns: true if the menu was successfully closed or wasn't visible, false on error
  ///
  /// **Note:** This method is useful for keyboard shortcuts or programmatic control that needs to dismiss the context menu without user interaction.
  bool closeContextMenu() {
    return c.native_tray_icon_close_context_menu(nativeHandle);
  }

  /// Platform-specific native object behind this handle.
  ffi.Pointer<ffi.Void> get nativeObject =>
      c.native_tray_icon_get_native_object(nativeHandle);

  /// Registers [callback] for every `TrayIconEvent` this `TrayIcon` emits.
  ///
  /// Delivered on the registering isolate, including events from native UI threads.
  /// The callback may return a Future; borrowed handles stay valid until it completes.
  /// Events queued before removal are skipped if their callback has not started.
  ListenerId addListener(FutureOr<void> Function(TrayIconEvent) callback) {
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
                  : TrayIconEvent.fromNative(
                      event.cast<c.native_tray_icon_event_t>().ref,
                    ),
              callback,
            ),
          );
        });
    return c.native_tray_icon_add_listener_async(
      nativeHandle,
      callable.nativeFunction.cast(),
      NativeCallbacks.userData(callable),
      NativeCallbacks.release,
    );
  }

  /// Unregisters a listener. Returns false if unknown.
  bool removeListener(ListenerId listenerId) =>
      c.native_tray_icon_remove_listener(nativeHandle, listenerId);
}
