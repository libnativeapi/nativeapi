// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

// ignore_for_file: unused_import, unnecessary_import

import 'dart:async';
import 'dart:ffi' as ffi;

import 'package:cnativeapi/cnativeapi.dart' as c;
import 'package:ffi/ffi.dart' as pkg_ffi;

import 'foundation/keyboard.dart';
import 'image.dart';
import 'placement.dart';
import 'positioning_strategy.dart';

import 'support.dart';

import 'callbacks.dart';

typedef MenuId = int;

typedef MenuItemId = int;

/// Standard actions and system submenus. Labels and shortcuts remain customizable.
enum MenuItemRole {
  /// Custom action.
  none(0),

  /// Show the application About panel.
  about(1),

  /// Register the attached Services submenu.
  services(2),

  /// Hide this application.
  hide(3),

  /// Hide other applications.
  hideOthers(4),

  /// Unhide other applications.
  showAll(5),

  /// Request termination.
  quit(6),

  /// Undo the last edit.
  undo(7),

  /// Redo the last undone edit.
  redo(8),

  /// Cut the selection.
  cut(9),

  /// Copy the selection.
  copy(10),

  /// Paste the clipboard.
  paste(11),

  /// Paste using the destination style.
  pasteAndMatchStyle(12),

  /// Delete the selection.
  delete(13),

  /// Select all content.
  selectAll(14),

  /// Show the text finder.
  find(15),

  /// Find the next occurrence.
  findNext(16),

  /// Find the previous occurrence.
  findPrevious(17),

  /// Use the selection as the search string.
  useSelectionForFind(18),

  /// Show spelling and grammar.
  spelling(19),

  /// Check spelling.
  checkSpelling(20),

  /// Toggle continuous spell checking.
  checkSpellingWhileTyping(21),

  /// Close the current window.
  closeWindow(22),

  /// Minimize the current window.
  minimize(23),

  /// Zoom the current window.
  zoom(24),

  /// Toggle full screen.
  toggleFullScreen(25),

  /// Bring application windows to the front.
  bringAllToFront(26),

  /// Register the attached Window submenu.
  windows(27),

  /// Register the attached Help submenu.
  help(28);

  /// Creates a [MenuItemRole] with its native integer [value].
  const MenuItemRole(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [MenuItemRole] matching [value], falling back to [MenuItemRole.none].
  static MenuItemRole fromValue(int value) => switch (value) {
    0 => MenuItemRole.none,
    1 => MenuItemRole.about,
    2 => MenuItemRole.services,
    3 => MenuItemRole.hide,
    4 => MenuItemRole.hideOthers,
    5 => MenuItemRole.showAll,
    6 => MenuItemRole.quit,
    7 => MenuItemRole.undo,
    8 => MenuItemRole.redo,
    9 => MenuItemRole.cut,
    10 => MenuItemRole.copy,
    11 => MenuItemRole.paste,
    12 => MenuItemRole.pasteAndMatchStyle,
    13 => MenuItemRole.delete,
    14 => MenuItemRole.selectAll,
    15 => MenuItemRole.find,
    16 => MenuItemRole.findNext,
    17 => MenuItemRole.findPrevious,
    18 => MenuItemRole.useSelectionForFind,
    19 => MenuItemRole.spelling,
    20 => MenuItemRole.checkSpelling,
    21 => MenuItemRole.checkSpellingWhileTyping,
    22 => MenuItemRole.closeWindow,
    23 => MenuItemRole.minimize,
    24 => MenuItemRole.zoom,
    25 => MenuItemRole.toggleFullScreen,
    26 => MenuItemRole.bringAllToFront,
    27 => MenuItemRole.windows,
    28 => MenuItemRole.help,
    _ => MenuItemRole.none,
  };

  /// The corresponding raw C enum value.
  c.native_menu_item_role_t get raw =>
      c.native_menu_item_role_t.fromValue(value);
}

/// Presentation backend. WinUI3 is the Windows default when enabled at build time.
enum MenuBackend {
  native(0),
  winUi3(1);

  /// Creates a [MenuBackend] with its native integer [value].
  const MenuBackend(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [MenuBackend] matching [value], falling back to [MenuBackend.native].
  static MenuBackend fromValue(int value) => switch (value) {
    0 => MenuBackend.native,
    1 => MenuBackend.winUi3,
    _ => MenuBackend.native,
  };

  /// The corresponding raw C enum value.
  c.native_menu_backend_t get raw => c.native_menu_backend_t.fromValue(value);
}

/// Enumeration of different menu item types.
///
/// Defines the various types of menu items that can be created, each with different behavior and appearance characteristics.
enum MenuItemType {
  /// Normal clickable menu item with text and optional icon.
  normal(0),

  /// Checkable menu item that can be toggled on/off.
  checkbox(1),

  /// Radio button menu item, part of a mutually exclusive group.
  radio(2),

  /// Separator line between menu items.
  separator(3),

  /// Submenu item that expands to show child items.
  submenu(4);

  /// Creates a [MenuItemType] with its native integer [value].
  const MenuItemType(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [MenuItemType] matching [value], falling back to [MenuItemType.normal].
  static MenuItemType fromValue(int value) => switch (value) {
    0 => MenuItemType.normal,
    1 => MenuItemType.checkbox,
    2 => MenuItemType.radio,
    3 => MenuItemType.separator,
    4 => MenuItemType.submenu,
    _ => MenuItemType.normal,
  };

  /// The corresponding raw C enum value.
  c.native_menu_item_type_t get raw =>
      c.native_menu_item_type_t.fromValue(value);
}

/// State of a menu item (for checkboxes and radio buttons).
///
/// Defines the possible states for checkable menu items. Mixed state is typically used for checkboxes to indicate a partially selected or indeterminate state.
enum MenuItemState {
  /// Item is not checked/selected.
  unchecked(0),

  /// Item is checked/selected.
  checked(1),

  /// Item is in mixed/indeterminate state (checkboxes only). Typically shown as a dash (-) or special symbol.
  mixed(2);

  /// Creates a [MenuItemState] with its native integer [value].
  const MenuItemState(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [MenuItemState] matching [value], falling back to [MenuItemState.unchecked].
  static MenuItemState fromValue(int value) => switch (value) {
    0 => MenuItemState.unchecked,
    1 => MenuItemState.checked,
    2 => MenuItemState.mixed,
    _ => MenuItemState.unchecked,
  };

  /// The corresponding raw C enum value.
  c.native_menu_item_state_t get raw =>
      c.native_menu_item_state_t.fromValue(value);
}

/// Base class for all menu-related events.
///
/// This class provides common functionality for menu events.
sealed class MenuEvent {
  /// Creates a [MenuEvent].
  const MenuEvent();

  /// Reads the event out of its C form. Returns null for a variant this
  /// binding does not know about.
  static MenuEvent? fromNative(c.native_menu_event_t raw) {
    if (raw.typeAsInt ==
        c.native_menu_event_type_t.NATIVE_MENU_EVENT_TYPE_OPENED.value) {
      return MenuOpenedEvent(menuId: raw.data.opened.menu_id);
    }
    if (raw.typeAsInt ==
        c.native_menu_event_type_t.NATIVE_MENU_EVENT_TYPE_CLOSED.value) {
      return MenuClosedEvent(menuId: raw.data.closed.menu_id);
    }
    if (raw.typeAsInt ==
        c.native_menu_event_type_t.NATIVE_MENU_EVENT_TYPE_ITEM_CLICKED.value) {
      return MenuItemClickedEvent(itemId: raw.data.item_clicked.item_id);
    }
    if (raw.typeAsInt ==
        c
            .native_menu_event_type_t
            .NATIVE_MENU_EVENT_TYPE_ITEM_SUBMENU_OPENED
            .value) {
      return MenuItemSubmenuOpenedEvent(
        itemId: raw.data.item_submenu_opened.item_id,
      );
    }
    if (raw.typeAsInt ==
        c
            .native_menu_event_type_t
            .NATIVE_MENU_EVENT_TYPE_ITEM_SUBMENU_CLOSED
            .value) {
      return MenuItemSubmenuClosedEvent(
        itemId: raw.data.item_submenu_closed.item_id,
      );
    }
    if (raw.typeAsInt ==
        c
            .native_menu_event_type_t
            .NATIVE_MENU_EVENT_TYPE_ITEM_VALIDATING
            .value) {
      return MenuItemValidatingEvent(itemId: raw.data.item_validating.item_id);
    }
    return null;
  }
}

/// Menu opened event.
///
/// This event is fired when a menu has been displayed.
final class MenuOpenedEvent extends MenuEvent {
  /// Creates a [MenuOpenedEvent].
  const MenuOpenedEvent({required this.menuId});

  final MenuId menuId;
}

/// Menu closed event.
///
/// This event is fired when a menu has been hidden or closed.
final class MenuClosedEvent extends MenuEvent {
  /// Creates a [MenuClosedEvent].
  const MenuClosedEvent({required this.menuId});

  final MenuId menuId;
}

/// Menu item clicked event.
///
/// This event is fired when a menu item is clicked or activated. Contains information about which menu item was clicked.
final class MenuItemClickedEvent extends MenuEvent {
  /// Creates a [MenuItemClickedEvent].
  const MenuItemClickedEvent({required this.itemId});

  final MenuItemId itemId;
}

/// Menu item submenu opened event.
///
/// This event is fired when a menu item's submenu has been displayed.
final class MenuItemSubmenuOpenedEvent extends MenuEvent {
  /// Creates a [MenuItemSubmenuOpenedEvent].
  const MenuItemSubmenuOpenedEvent({required this.itemId});

  final MenuItemId itemId;
}

/// Menu item submenu closed event.
///
/// This event is fired when a menu item's submenu has been hidden or closed.
final class MenuItemSubmenuClosedEvent extends MenuEvent {
  /// Creates a [MenuItemSubmenuClosedEvent].
  const MenuItemSubmenuClosedEvent({required this.itemId});

  final MenuItemId itemId;
}

/// A menu item is about to be validated. Synchronous listeners can update SetEnabled here. Asynchronous hosts should push changes as their context changes, before the menu opens or a shortcut is pressed.
final class MenuItemValidatingEvent extends MenuEvent {
  /// Creates a [MenuItemValidatingEvent].
  const MenuItemValidatingEvent({required this.itemId});

  /// Returns the item being validated.
  final MenuItemId itemId;
}

/// MenuItem represents a single item in a menu.
///
/// This class provides a cross-platform interface for creating and managing menu items. Menu items can be simple clickable items, checkboxes, radio buttons, separators, or submenu containers.
///
/// The class supports:
/// - Different item types (normal, checkbox, radio, separator, submenu)
/// - Custom text, icons, and tooltips
/// - Keyboard shortcuts/accelerators
/// - Enable/disable state
/// - Event emission for user interaction
/// - Submenu nesting
///
/// **Example**
///
/// ```cpp
/// // Create a normal menu item
/// auto item = std::make_shared<MenuItem>("Open File", MenuItemType::Normal);
/// item->SetIcon(Image::FromBase64("data:image/png;base64,..."));
/// item->SetAccelerator(KeyboardAccelerator("O", ModifierKey::Ctrl));
/// item->AddListener<MenuItemClickedEvent>([](const MenuItemClickedEvent& event)
/// {
///     // Handle menu item click
///     std::cout << "Opening file..." << std::endl;
/// });
///
/// // Create a checkbox item
/// auto checkbox = std::make_shared<MenuItem>("Show Toolbar", MenuItemType::Checkbox);
/// checkbox->SetState(MenuItemState::Checked);
/// checkbox->AddListener<MenuItemClickedEvent>([](const MenuItemClickedEvent&
/// event) { std::cout << "Toolbar clicked, handle state change manually" <<
/// std::endl;
/// });
/// ```
///
/// **Note:** This class uses the PIMPL idiom to hide platform-specific implementation details and ensure binary compatibility across different platforms. It also inherits from EventEmitter to provide event-driven interaction handling.
///
/// **Note:** On OpenHarmony, use on the initialized ArkTS UI thread. Presentation requires the companion NativeMenuHost attached to the owning window. State changes are application-controlled; native clicks do not toggle the model. Ctrl/Shift/Alt accelerators are bound while the menu exists; other modifier combinations are displayed without binding. Mixed state displays a dash. Native object tokens are opaque bridge identities, not ArkUI_NodeHandles.
class MenuItem implements ffi.Finalizable {
  /// Adopts a handle returned by the C API and releases it when this
  /// object becomes unreachable.
  MenuItem.fromHandle(this.nativeHandle) : _owned = true {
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
  MenuItem.borrowed(this.nativeHandle) : _owned = false;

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
    c.native_menu_item_free(nativeHandle);
  }

  /// Constructor to create a new menu item.
  ///
  /// Creates a menu item of the specified type with the given text.
  ///
  /// **Example**
  ///
  /// ```cpp
  /// auto item = std::make_shared<MenuItem>("File", MenuItemType::Normal);
  /// auto separator = std::make_shared<MenuItem>("", MenuItemType::Separator);
  /// auto checkbox = std::make_shared<MenuItem>("Word Wrap", MenuItemType::Checkbox);
  /// ```
  ///
  /// - `label`: The display text for the menu item
  /// - `type`: The type of menu item to create
  ///
  /// Returns `null` if the native side failed.
  static MenuItem? createWithLabelAndType(String label, MenuItemType type) {
    final labelNative = label.toNativeUtf8().cast<ffi.Char>();
    final handle = c.native_menu_item_create_with_label_and_type(
      labelNative,
      type.raw,
    );
    pkg_ffi.calloc.free(labelNative);
    if (handle == 0) return null;
    return MenuItem.fromHandle(handle);
  }

  /// Constructor that wraps an existing platform-specific menu item.
  ///
  /// This constructor is typically used internally by platform-specific implementations to wrap existing menu items.
  ///
  /// - `nativeItem`: Pointer to the platform-specific menu item object
  ///
  /// Returns `null` if the native side failed.
  static MenuItem? createWithNativeItem(ffi.Pointer<ffi.Void> nativeItem) {
    final handle = c.native_menu_item_create_with_native_item(nativeItem);
    if (handle == 0) return null;
    return MenuItem.fromHandle(handle);
  }

  /// Get the unique identifier for this menu item.
  ///
  /// This ID is assigned when the item is created and can be used to reference the item in event handlers and other operations.
  ///
  /// Returns: The unique identifier for this menu item
  MenuItemId get id {
    return c.native_menu_item_get_id(nativeHandle);
  }

  /// Get the type of this menu item.
  ///
  /// Returns: The MenuItemType of this item
  MenuItemType get type {
    final raw = c.native_menu_item_get_type(nativeHandle);
    return MenuItemType.fromValue(raw.value);
  }

  /// Set the display label for the menu item.
  ///
  /// The label is what appears in the menu. On some platforms, ampersand characters (&) can be used to indicate mnemonics (keyboard navigation keys).
  ///
  /// **Example**
  ///
  /// ```cpp
  /// item->SetLabel("&File");  // 'F' becomes the mnemonic on Windows/Linux
  /// item->SetLabel("Open Recent");
  /// item->SetLabel(std::nullopt);  // Clear the label
  /// ```
  ///
  /// - `value`: The label to display (optional)
  set label(String? value) {
    final valueNative = value == null
        ? ffi.nullptr
        : value.toNativeUtf8().cast<ffi.Char>();
    c.native_menu_item_set_label(nativeHandle, valueNative);
    if (valueNative != ffi.nullptr) pkg_ffi.calloc.free(valueNative);
  }

  /// Get the current display label of the menu item.
  ///
  /// Returns: The current label as an optional string
  String? get label {
    final resultPointer = c.native_menu_item_get_label(nativeHandle);
    if (resultPointer == ffi.nullptr) return null;
    final result = resultPointer.cast<pkg_ffi.Utf8>().toDartString();
    c.free_c_str(resultPointer);
    return result;
  }

  /// Set the icon for the menu item using an Image object.
  ///
  /// This is the preferred method for setting the menu item icon as it provides type safety and better control over image handling.
  ///
  /// **Example**
  ///
  /// ```cpp
  /// // Using file path
  /// auto icon = Image::FromFile("/path/to/icon.png");
  /// item->SetIcon(icon);
  ///
  /// // Using base64 data
  /// auto icon = Image::FromBase64("data:image/png;base64,iVBORw0KGgo...");
  /// item->SetIcon(icon);
  ///
  /// // Clear icon
  /// item->SetIcon(nullptr);
  /// ```
  ///
  /// - `value`: Shared pointer to an Image object, or nullptr to clear the icon
  set icon(Image? value) {
    c.native_menu_item_set_icon(nativeHandle, value?.nativeHandle ?? 0);
  }

  /// Get the current icon image of the menu item.
  ///
  /// Returns: A shared pointer to the current Image object, or nullptr if no icon is set
  Image? get icon {
    final handle = c.native_menu_item_get_icon(nativeHandle);
    if (handle == 0) return null;
    return Image.fromHandle(handle);
  }

  /// Set the tooltip text for the menu item.
  ///
  /// The tooltip may appear when the user hovers over the menu item, depending on the platform and menu context.
  ///
  /// - `value`: The tooltip text to display (optional)
  set tooltip(String? value) {
    final valueNative = value == null
        ? ffi.nullptr
        : value.toNativeUtf8().cast<ffi.Char>();
    c.native_menu_item_set_tooltip(nativeHandle, valueNative);
    if (valueNative != ffi.nullptr) pkg_ffi.calloc.free(valueNative);
  }

  /// Get the current tooltip text of the menu item.
  ///
  /// Returns: The current tooltip text as an optional string
  String? get tooltip {
    final resultPointer = c.native_menu_item_get_tooltip(nativeHandle);
    if (resultPointer == ffi.nullptr) return null;
    final result = resultPointer.cast<pkg_ffi.Utf8>().toDartString();
    c.free_c_str(resultPointer);
    return result;
  }

  /// Set the keyboard accelerator for the menu item.
  ///
  /// The accelerator allows users to trigger the menu item using keyboard shortcuts. The accelerator is typically displayed next to the menu item label.
  ///
  /// **Example**
  ///
  /// ```cpp
  /// // Set Ctrl+S as accelerator
  /// item->SetAccelerator(KeyboardAccelerator("S", ModifierKey::Ctrl));
  ///
  /// // Set F1 as accelerator
  /// item->SetAccelerator(KeyboardAccelerator("F1"));
  ///
  /// // Set Alt+F4 as accelerator
  /// item->SetAccelerator(KeyboardAccelerator("F4", ModifierKey::Alt));
  ///
  /// // Remove accelerator
  /// item->SetAccelerator(std::nullopt);
  /// ```
  ///
  /// - `value`: The keyboard accelerator to set, or std::nullopt to remove
  set accelerator(KeyboardAccelerator? value) {
    final valuePointer = value?.allocNative() ?? ffi.nullptr;
    c.native_menu_item_set_accelerator(nativeHandle, valuePointer.cast());
    if (valuePointer != ffi.nullptr) {
      KeyboardAccelerator.freeNative(valuePointer.cast());
    }
  }

  /// Get the current keyboard accelerator of the menu item.
  ///
  /// Returns: The current KeyboardAccelerator, or an empty accelerator if none is set
  KeyboardAccelerator get accelerator {
    final raw = c.native_menu_item_get_accelerator(nativeHandle);
    return KeyboardAccelerator.fromNative(raw);
  }

  /// Enable or disable the menu item.
  ///
  /// Disabled menu items are typically grayed out and cannot be clicked.
  ///
  /// - `value`: true to enable the item, false to disable it
  set isEnabled(bool value) {
    c.native_menu_item_set_enabled(nativeHandle, value);
  }

  /// Check if the menu item is currently enabled.
  ///
  /// Returns: true if the item is enabled, false if disabled
  bool get isEnabled {
    return c.native_menu_item_is_enabled(nativeHandle);
  }

  /// Sets a system action or registers a special submenu. None restores custom clicks.
  ///
  /// - `role`: Use Services, Windows or Help on items with an attached submenu.
  ///
  /// Returns: false if unsupported or AppKit still owns the installed Windows submenu. Use a separate item for each system submenu. Unsupported platforms keep custom clicks.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ AppKit validates standard actions via the responder chain and emits MenuItemValidatingEvent for custom actions before dispatch.
  /// - Windows: ⚠️ Custom clicks and menu opening validation only.
  /// - Linux: ⚠️ Custom clicks and menu opening validation only.
  /// - Android: ❌ No standard actions.
  /// - iOS: ❌ No standard actions.
  /// - OpenHarmony: ❌ No standard actions.
  bool setRole(MenuItemRole role) {
    return c.native_menu_item_set_role(nativeHandle, role.raw);
  }

  /// Returns the active role, or None for custom actions.
  ///
  /// **See also:** SetRole() for platform availability.
  MenuItemRole get role {
    final raw = c.native_menu_item_get_role(nativeHandle);
    return MenuItemRole.fromValue(raw.value);
  }

  /// Set the state of a checkbox or radio menu item.
  ///
  /// This method allows you to set the checked state, including you to set mixed/indeterminate state for checkboxes. For radio items, only Unchecked and Checked states are valid.
  ///
  /// - `value`: The desired state (Unchecked, Checked, or Mixed)
  set state(MenuItemState value) {
    c.native_menu_item_set_state(nativeHandle, value.raw);
  }

  /// Get the current state of a checkbox or radio menu item.
  ///
  /// Returns: The current state (Unchecked, Checked, or Mixed)
  MenuItemState get state {
    final raw = c.native_menu_item_get_state(nativeHandle);
    return MenuItemState.fromValue(raw.value);
  }

  /// Set the radio group ID for radio menu items.
  ///
  /// Radio items with the same group ID are mutually exclusive - only one item in the group can be checked at a time.
  ///
  /// - `value`: The radio group identifier
  set radioGroup(int value) {
    c.native_menu_item_set_radio_group(nativeHandle, value);
  }

  /// Get the radio group ID of this menu item.
  ///
  /// Returns: The radio group ID, or -1 if not a radio item or no group set
  int get radioGroup {
    return c.native_menu_item_get_radio_group(nativeHandle);
  }

  /// Set the submenu for this menu item.
  ///
  /// This converts the item into a submenu item that expands to show the provided menu when hovered or clicked.
  ///
  /// - `value`: Shared pointer to the submenu to attach
  set submenu(Menu? value) {
    c.native_menu_item_set_submenu(nativeHandle, value?.nativeHandle ?? 0);
  }

  /// Get the submenu attached to this menu item.
  ///
  /// Returns: Shared pointer to the submenu, or nullptr if no submenu is attached
  Menu? get submenu {
    final handle = c.native_menu_item_get_submenu(nativeHandle);
    if (handle == 0) return null;
    return Menu.fromHandle(handle);
  }

  /// Platform-specific native object behind this handle.
  ffi.Pointer<ffi.Void> get nativeObject =>
      c.native_menu_item_get_native_object(nativeHandle);

  /// Registers [callback] for every `MenuEvent` this `MenuItem` emits.
  ///
  /// Delivered on the registering isolate, including events from native UI threads.
  /// The callback may return a Future; borrowed handles stay valid until it completes.
  /// Events queued before removal are skipped if their callback has not started.
  ListenerId addListener(FutureOr<void> Function(MenuEvent) callback) {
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
                  : MenuEvent.fromNative(
                      event.cast<c.native_menu_event_t>().ref,
                    ),
              callback,
            ),
          );
        });
    return c.native_menu_item_add_listener_async(
      nativeHandle,
      callable.nativeFunction.cast(),
      NativeCallbacks.userData(callable),
      NativeCallbacks.release,
    );
  }

  /// Unregisters a listener. Returns false if unknown.
  bool removeListener(ListenerId listenerId) =>
      c.native_menu_item_remove_listener(nativeHandle, listenerId);
}

/// Menu represents a collection of menu items.
///
/// This class provides a cross-platform interface for creating and managing menus. Menus can contain various types of items including normal items, checkboxes, radio buttons, separators, and submenus.
///
/// The class supports:
/// - Adding, removing, and organizing menu items
/// - Displaying as context menus or application menus
/// - Event emission for menu interactions
/// - Hierarchical submenu structures
/// - Dynamic menu modification
///
/// **Example**
///
/// ```cpp
/// // Create a file menu
/// auto file_menu = std::make_shared<Menu>();
///
/// // Add items to the menu
/// auto new_item = std::make_shared<MenuItem>("New", MenuItemType::Normal);
/// new_item->SetAccelerator(KeyboardAccelerator("N", ModifierKey::Ctrl));
/// file_menu->AddItem(new_item);
///
/// auto open_item = std::make_shared<MenuItem>("Open", MenuItemType::Normal);
/// open_item->SetAccelerator(KeyboardAccelerator("O",
/// ModifierKey::Ctrl)); file_menu->AddItem(open_item);
///
/// file_menu->AddSeparator();
///
/// auto exit_item = std::make_shared<MenuItem>("Exit", MenuItemType::Normal);
/// file_menu->AddItem(exit_item);
///
/// // Listen to menu events
/// file_menu->AddListener<MenuOpenedEvent>([](const MenuOpenedEvent& event) {
///     std::cout << "Menu opened" << std::endl;
/// });
///
/// // Open as context menu
/// file_menu->Open(PositioningStrategy::Absolute({100, 100}));
/// ```
///
/// **Note:** This class uses the PIMPL idiom to hide platform-specific implementation details and ensure binary compatibility across different platforms. It also inherits from EventEmitter to provide event-driven interaction handling.
///
/// **Note:** Platform availability:
/// - macOS: ✅ Native AppKit menus.
/// - Windows: ✅ Native Win32 menus or the optional WinUI3 backend.
/// - Linux: ✅ Native GTK menus.
/// - Android: ❌ Menu presentation is not implemented.
/// - iOS: ❌ Menu presentation is not implemented.
/// - OpenHarmony: ⚠️ Native ArkUI Menu/MenuItem components through the companion host adapter, on the initialized ArkTS UI thread. Absolute and rectangle / window-relative anchors are supported. Cursor-position queries remain open.
class Menu implements ffi.Finalizable {
  /// Adopts a handle returned by the C API and releases it when this
  /// object becomes unreachable.
  Menu.fromHandle(this.nativeHandle) : _owned = true {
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
  Menu.borrowed(this.nativeHandle) : _owned = false;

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
    c.native_menu_free(nativeHandle);
  }

  /// Constructor to create a new menu.
  ///
  /// Creates an empty menu that can be populated with menu items.
  ///
  /// Returns `null` if the native side failed.
  static Menu? create() {
    final handle = c.native_menu_create();
    if (handle == 0) return null;
    return Menu.fromHandle(handle);
  }

  /// Constructor that wraps an existing platform-specific menu.
  ///
  /// This constructor is typically used internally by platform-specific implementations to wrap existing menus.
  ///
  /// - `nativeMenu`: Pointer to the platform-specific menu object
  ///
  /// Returns `null` if the native side failed.
  static Menu? createWithNativeMenu(ffi.Pointer<ffi.Void> nativeMenu) {
    final handle = c.native_menu_create_with_native_menu(nativeMenu);
    if (handle == 0) return null;
    return Menu.fromHandle(handle);
  }

  /// Get the unique identifier for this menu.
  ///
  /// This ID is assigned when the menu is created and can be used to reference the menu in various operations.
  ///
  /// Returns: The unique identifier for this menu
  MenuId get id {
    return c.native_menu_get_id(nativeHandle);
  }

  /// Select the presentation backend. Returns false without changing the selection if unavailable, wrapping an existing native menu, or currently open. WinUI3 requires the optional Windows build feature and an STA UI thread. Runtime initialization errors are reported by Open() returning false. The root menu's backend controls all of its submenus.
  bool setBackend(MenuBackend backend) {
    return c.native_menu_set_backend(nativeHandle, backend.raw);
  }

  MenuBackend get backend {
    final raw = c.native_menu_get_backend(nativeHandle);
    return MenuBackend.fromValue(raw.value);
  }

  /// Reports build support, not whether the optional runtime is installed.
  static bool isBackendSupported(MenuBackend backend) {
    return c.native_menu_is_backend_supported(backend.raw);
  }

  /// Add a menu item to the end of the menu.
  ///
  /// The item is added to the bottom of the menu's item list.
  ///
  /// **Example**
  ///
  /// ```cpp
  /// auto item = std::make_shared<MenuItem>("Save");
  /// menu->AddItem(item);
  /// ```
  ///
  /// - `item`: Shared pointer to the menu item to add
  void addItem(MenuItem? item) {
    c.native_menu_add_item(nativeHandle, item?.nativeHandle ?? 0);
  }

  /// Insert a menu item at a specific position.
  ///
  /// Inserts the item at the specified index, shifting existing items to make room. If the index is out of bounds, the item is added to the end.
  ///
  /// - `index`: The position where to insert the item (0-based)
  /// - `item`: Shared pointer to the menu item to insert
  void insertItem(int index, MenuItem? item) {
    c.native_menu_insert_item(nativeHandle, index, item?.nativeHandle ?? 0);
  }

  /// Remove a menu item from the menu.
  ///
  /// Removes the specified item from the menu if it exists.
  ///
  /// - `item`: Shared pointer to the menu item to remove
  ///
  /// Returns: true if the item was found and removed, false otherwise
  bool removeItem(MenuItem? item) {
    return c.native_menu_remove_item(nativeHandle, item?.nativeHandle ?? 0);
  }

  /// Remove a menu item by its ID.
  ///
  /// Removes the menu item with the specified ID from the menu.
  ///
  /// - `itemId`: The ID of the menu item to remove
  ///
  /// Returns: true if the item was found and removed, false otherwise
  bool removeItemById(MenuItemId itemId) {
    return c.native_menu_remove_item_by_id(nativeHandle, itemId);
  }

  /// Remove a menu item at a specific position.
  ///
  /// Removes the menu item at the specified index.
  ///
  /// - `index`: The position of the item to remove (0-based)
  ///
  /// Returns: true if the item was removed, false if index was out of bounds
  bool removeItemAt(int index) {
    return c.native_menu_remove_item_at(nativeHandle, index);
  }

  /// Remove all menu items from the menu.
  ///
  /// Clears the entire menu, removing all items.
  void clear() {
    c.native_menu_clear(nativeHandle);
  }

  /// Add a separator line to the menu.
  ///
  /// Separators are used to visually group related menu items. This is a convenience method equivalent to adding a separator MenuItem.
  void addSeparator() {
    c.native_menu_add_separator(nativeHandle);
  }

  /// Insert a separator at a specific position.
  ///
  /// - `index`: The position where to insert the separator (0-based)
  void insertSeparator(int index) {
    c.native_menu_insert_separator(nativeHandle, index);
  }

  /// Get the number of items in the menu.
  ///
  /// Returns: The total number of menu items (including separators)
  int get itemCount {
    return c.native_menu_get_item_count(nativeHandle);
  }

  /// Get a menu item by its position.
  ///
  /// Returns the menu item at the specified index.
  ///
  /// - `index`: The position of the item to retrieve (0-based)
  ///
  /// Returns: Shared pointer to the menu item, or nullptr if index is out of bounds
  MenuItem? getItemAt(int index) {
    final handle = c.native_menu_get_item_at(nativeHandle, index);
    if (handle == 0) return null;
    return MenuItem.fromHandle(handle);
  }

  /// Get a menu item by its ID.
  ///
  /// Searches for and returns the menu item with the specified ID.
  ///
  /// - `itemId`: The ID of the menu item to find
  ///
  /// Returns: Shared pointer to the menu item, or nullptr if not found
  MenuItem? getItemById(MenuItemId itemId) {
    final handle = c.native_menu_get_item_by_id(nativeHandle, itemId);
    if (handle == 0) return null;
    return MenuItem.fromHandle(handle);
  }

  /// Get all menu items in the menu.
  ///
  /// Returns a vector containing all menu items in order.
  ///
  /// Returns: Vector of shared pointers to all menu items
  List<MenuItem> get allItems {
    final list = c.native_menu_get_all_items(nativeHandle);
    final items = <MenuItem>[];
    if (list.menu_items != ffi.nullptr) {
      for (var i = 0; i < list.count; i++) {
        final handle = list.menu_items[i];
        if (handle != 0) items.add(MenuItem.fromHandle(handle));
      }
    }
    final listPointer = pkg_ffi.calloc<c.native_menu_item_list_t>();
    listPointer.ref = list;
    // The handles now belong to `items`; free just the array.
    c.native_menu_item_list_release(listPointer);
    pkg_ffi.calloc.free(listPointer);
    return items;
  }

  /// Display the menu as a context menu using the specified positioning strategy.
  ///
  /// Shows the menu according to the provided positioning strategy and waits for user interaction. The menu will close when the user clicks outside of it or selects an item.
  ///
  /// **Example**
  ///
  /// ```cpp
  /// // Open context menu at cursor position, below the cursor
  /// menu->Open(PositioningStrategy::CursorPosition(), Placement::BottomStart);
  ///
  /// // Open context menu at specific coordinates, above and centered
  /// menu->Open(PositioningStrategy::Absolute({100, 200}), Placement::Top);
  ///
  /// // Open context menu relative to a button with offset, to the right
  /// Rectangle buttonRect = button->GetBounds();
  /// menu->Open(PositioningStrategy::Relative(buttonRect, {0, 10}), Placement::Right);
  ///
  /// // Use default placement (BottomStart)
  /// menu->Open(PositioningStrategy::CursorPosition());
  /// ```
  ///
  /// - `strategy`: The positioning strategy determining where to display the menu
  /// - `placement`: The placement option determining how the menu is positioned relative to the reference point (default: BottomStart)
  ///
  /// Returns: true if the menu was successfully opened, false otherwise
  ///
  /// **Note:** OpenHarmony returns true when presentation is submitted; it does not block the UI thread. MenuOpenedEvent reports actual native appearance. Missing host attachment, invalid anchors, cursor positioning and duplicate presentation return false. Placement may flip or clamp at native bounds.
  bool open(PositioningStrategy strategy, Placement placement) {
    return c.native_menu_open(
      nativeHandle,
      strategy.nativeHandle,
      placement.raw,
    );
  }

  /// Programmatically close the menu if it's currently showing.
  ///
  /// Returns: true if the menu was successfully closed, false otherwise
  ///
  /// **Note:** OpenHarmony returns true when closure is submitted. Native disappearance produces MenuClosedEvent; an already closed/closing menu returns false. Closing a visible submenu closes its native popup hierarchy.
  bool close() {
    return c.native_menu_close(nativeHandle);
  }

  /// Platform-specific native object behind this handle.
  ffi.Pointer<ffi.Void> get nativeObject =>
      c.native_menu_get_native_object(nativeHandle);

  /// Registers [callback] for every `MenuEvent` this `Menu` emits.
  ///
  /// Delivered on the registering isolate, including events from native UI threads.
  /// The callback may return a Future; borrowed handles stay valid until it completes.
  /// Events queued before removal are skipped if their callback has not started.
  ListenerId addListener(FutureOr<void> Function(MenuEvent) callback) {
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
                  : MenuEvent.fromNative(
                      event.cast<c.native_menu_event_t>().ref,
                    ),
              callback,
            ),
          );
        });
    return c.native_menu_add_listener_async(
      nativeHandle,
      callable.nativeFunction.cast(),
      NativeCallbacks.userData(callable),
      NativeCallbacks.release,
    );
  }

  /// Unregisters a listener. Returns false if unknown.
  bool removeListener(ListenerId listenerId) =>
      c.native_menu_remove_listener(nativeHandle, listenerId);
}
