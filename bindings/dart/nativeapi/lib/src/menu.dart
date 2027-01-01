// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

// ignore_for_file: unused_import, unnecessary_import

import 'dart:async' hide Timer;
import 'dart:ffi' as ffi;

import 'package:cnativeapi/cnativeapi.dart' as c;
import 'package:ffi/ffi.dart' as pkg_ffi;

import 'foundation/keyboard.dart';
import 'image.dart';
import 'placement.dart';
import 'positioning_strategy.dart';

import 'shared_types.dart';
import 'callbacks.dart';
import 'support.dart';

/// Raw C enum conversion for [MenuItemRole].
extension MenuItemRoleNativeRaw on MenuItemRole {
  /// The corresponding raw C enum value.
  c.native_menu_item_role_t get raw =>
      c.native_menu_item_role_t.fromValue(value);
}

/// Raw C enum conversion for [MenuBackend].
extension MenuBackendNativeRaw on MenuBackend {
  /// The corresponding raw C enum value.
  c.native_menu_backend_t get raw => c.native_menu_backend_t.fromValue(value);
}

/// Raw C enum conversion for [MenuItemType].
extension MenuItemTypeNativeRaw on MenuItemType {
  /// The corresponding raw C enum value.
  c.native_menu_item_type_t get raw =>
      c.native_menu_item_type_t.fromValue(value);
}

/// Raw C enum conversion for [MenuItemState].
extension MenuItemStateNativeRaw on MenuItemState {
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

/// A menu item is about to be validated. Synchronous listeners (attached to either the item or its owning Menu) can update SetEnabled() and SetState() here. Asynchronous hosts should push changes as their context changes, before the menu opens or a shortcut is pressed.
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
class MenuItem extends NativeHandle {
  /// Adopts a handle returned by the C API and releases it when this
  /// object becomes unreachable.
  MenuItem.fromHandle(int nativeHandle)
    : super.fromHandle(nativeHandle, c.native_menu_item_free);

  /// Wraps a handle owned elsewhere; releasing it stays the owner's job.
  MenuItem.borrowed(super.nativeHandle) : super.borrowed();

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
    return NativeFfi.consumeCString(resultPointer);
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
    return NativeFfi.consumeCString(resultPointer);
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
class Menu extends NativeHandle {
  /// Adopts a handle returned by the C API and releases it when this
  /// object becomes unreachable.
  Menu.fromHandle(int nativeHandle)
    : super.fromHandle(nativeHandle, c.native_menu_free);

  /// Wraps a handle owned elsewhere; releasing it stays the owner's job.
  Menu.borrowed(super.nativeHandle) : super.borrowed();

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
