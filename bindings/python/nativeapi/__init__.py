# AUTO-GENERATED. DO NOT EDIT.
# Any manual changes WILL BE LOST when this file is regenerated.
"""Native desktop APIs (windows, tray icons, menus, displays, shortcuts,
dialogs, storage) for Python, over the libnativeapi C ABI."""

from ._runtime import (
    NativeApiError,
    NativeObject,
    is_event_loop_running,
)
from .accessibility_manager import (
    AccessibilityManager,
)
from .app_info import (
    AppInfo,
)
from .application import (
    Application,
    ApplicationActivatedEvent,
    ApplicationDeactivatedEvent,
    ApplicationEvent,
    ApplicationExitingEvent,
    ApplicationQuitRequestedEvent,
    ApplicationSecondInstanceEvent,
    ApplicationStartedEvent,
    ApplicationSystemBrightnessChangedEvent,
    Brightness,
    LogLevel,
)
from .capture_source import (
    CaptureSource,
    CaptureSourceType,
)
from .clipboard import (
    Clipboard,
    ClipboardChangedEvent,
    ClipboardData,
    ClipboardEvent,
)
from .color import (
    Color,
)
from .device_info import (
    DeviceInfo,
)
from .dialog import (
    DialogModality,
)
from .display import (
    Display,
    DisplayAddedEvent,
    DisplayChangedEvent,
    DisplayEvent,
    DisplayId,
    DisplayOrientation,
    DisplayRemovedEvent,
)
from .display_manager import (
    DisplayManager,
)
from .drag_source import (
    DragOperation,
    DragSource,
    DragSourceEndedEvent,
    DragSourceEvent,
)
from .drop_target import (
    DropTarget,
    DropTargetDroppedEvent,
    DropTargetEnteredEvent,
    DropTargetEvent,
    DropTargetExitedEvent,
    DropTargetMovedEvent,
)
from .event_request import (
    EventDecision,
    EventRequest,
)
from .file_dialog import (
    FileDialog,
    FileDialogMode,
    FileDialogResult,
)
from .file_manager import (
    FileManager,
)
from .geometry import (
    EdgeInsets,
    Point,
    Rectangle,
    Size,
)
from .image import (
    Image,
)
from .keyboard import (
    KeyboardAccelerator,
    KeyboardEvent,
    KeyPressedEvent,
    KeyReleasedEvent,
    ModifierKey,
    ModifierKeysChangedEvent,
)
from .keyboard_monitor import (
    KeyboardMonitor,
)
from .launch_at_login import (
    LaunchAtLogin,
)
from .menu import (
    Menu,
    MenuBackend,
    MenuClosedEvent,
    MenuEvent,
    MenuId,
    MenuItem,
    MenuItemClickedEvent,
    MenuItemId,
    MenuItemState,
    MenuItemSubmenuClosedEvent,
    MenuItemSubmenuOpenedEvent,
    MenuItemType,
    MenuOpenedEvent,
)
from .message_dialog import (
    MessageDialog,
    MessageDialogResult,
)
from .notification_manager import (
    NotificationActivatedEvent,
    NotificationEvent,
    NotificationManager,
)
from .placement import (
    Placement,
)
from .positioning_strategy import (
    PositioningStrategy,
    PositioningStrategyType,
)
from .preferences import (
    Preferences,
)
from .protocol_handler import (
    ProtocolHandler,
    ProtocolHandlerEvent,
    ProtocolUrlReceivedEvent,
)
from .screen_capturer import (
    CaptureSourceSelectionOptions,
    ScreenCaptureOptions,
    ScreenCapturer,
)
from .screen_recorder import (
    ScreenRecorder,
    ScreenRecordingCancelledEvent,
    ScreenRecordingCompletedEvent,
    ScreenRecordingEvent,
    ScreenRecordingFailedEvent,
    ScreenRecordingOptions,
    ScreenRecordingStartedEvent,
    ScreenRecordingState,
)
from .secure_storage import (
    SecureStorage,
)
from .shortcut import (
    Shortcut,
    ShortcutActivatedEvent,
    ShortcutEvent,
    ShortcutId,
    ShortcutOptions,
    ShortcutRegisteredEvent,
    ShortcutRegistrationFailedEvent,
    ShortcutReleasedEvent,
    ShortcutScope,
    ShortcutUnregisteredEvent,
)
from .shortcut_manager import (
    ShortcutManager,
)
from .tray_icon import (
    ContextMenuTrigger,
    TrayIcon,
    TrayIconClickedEvent,
    TrayIconDoubleClickedEvent,
    TrayIconEvent,
    TrayIconId,
    TrayIconPosition,
    TrayIconRightClickedEvent,
)
from .tray_manager import (
    TrayManager,
)
from .url_opener import (
    UrlOpener,
    UrlOpenErrorCode,
    UrlOpenResult,
)
from .view import (
    Button,
    ButtonClickedEvent,
    ImageView,
    Label,
    TextAlignment,
    TextField,
    TextFieldChangedEvent,
    TextFieldSubmittedEvent,
    TextRange,
    View,
    ViewAlignment,
    ViewBackend,
    ViewBlurredEvent,
    ViewEvent,
    ViewFocusedEvent,
    ViewId,
    ViewLayout,
    ViewResizedEvent,
    ViewUpdatingEvent,
)
from .window import (
    ResizeEdge,
    TitleBarStyle,
    VisualEffect,
    Window,
    WindowBlurredEvent,
    WindowClosedEvent,
    WindowCloseRequestedEvent,
    WindowCornerPreference,
    WindowCreatedEvent,
    WindowDockedEvent,
    WindowDockSide,
    WindowEnteredFullScreenEvent,
    WindowEvent,
    WindowExitedFullScreenEvent,
    WindowFocusedEvent,
    WindowId,
    WindowLevel,
    WindowMaximizedEvent,
    WindowMinimizedEvent,
    WindowMovedEvent,
    WindowNumber,
    WindowOcclusionChangedEvent,
    WindowOcclusionState,
    WindowProperty,
    WindowPropertyChangedEvent,
    WindowResizedEvent,
    WindowRestoredEvent,
    WindowScaleFactorChangedEvent,
    WindowUndockedEvent,
)
from .window_drag_session import (
    WindowDragCancelledEvent,
    WindowDragEndedEvent,
    WindowDragEvent,
    WindowDragMovedEvent,
    WindowDragSession,
)
from .window_manager import (
    WindowManager,
)
from .window_shadow import (
    WindowShadow,
)
from .window_shape import (
    WindowShape,
)
from .window_taskbar import (
    TaskbarEvent,
    TaskbarFlashOptions,
    TaskbarFlashTarget,
    TaskbarProgressState,
    TaskbarThumbnailButton,
    TaskbarThumbnailButtonClickedEvent,
    TaskbarThumbnailButtonId,
    WindowTaskbar,
)

__all__ = [
    "AccessibilityManager",
    "AppInfo",
    "Application",
    "ApplicationActivatedEvent",
    "ApplicationDeactivatedEvent",
    "ApplicationEvent",
    "ApplicationExitingEvent",
    "ApplicationQuitRequestedEvent",
    "ApplicationSecondInstanceEvent",
    "ApplicationStartedEvent",
    "ApplicationSystemBrightnessChangedEvent",
    "Brightness",
    "Button",
    "ButtonClickedEvent",
    "CaptureSource",
    "CaptureSourceSelectionOptions",
    "CaptureSourceType",
    "Clipboard",
    "ClipboardChangedEvent",
    "ClipboardData",
    "ClipboardEvent",
    "Color",
    "ContextMenuTrigger",
    "DeviceInfo",
    "DialogModality",
    "Display",
    "DisplayAddedEvent",
    "DisplayChangedEvent",
    "DisplayEvent",
    "DisplayId",
    "DisplayManager",
    "DisplayOrientation",
    "DisplayRemovedEvent",
    "DragOperation",
    "DragSource",
    "DragSourceEndedEvent",
    "DragSourceEvent",
    "DropTarget",
    "DropTargetDroppedEvent",
    "DropTargetEnteredEvent",
    "DropTargetEvent",
    "DropTargetExitedEvent",
    "DropTargetMovedEvent",
    "EdgeInsets",
    "EventDecision",
    "EventRequest",
    "FileDialog",
    "FileDialogMode",
    "FileDialogResult",
    "FileManager",
    "Image",
    "ImageView",
    "KeyPressedEvent",
    "KeyReleasedEvent",
    "KeyboardAccelerator",
    "KeyboardEvent",
    "KeyboardMonitor",
    "Label",
    "LaunchAtLogin",
    "LogLevel",
    "Menu",
    "MenuBackend",
    "MenuClosedEvent",
    "MenuEvent",
    "MenuId",
    "MenuItem",
    "MenuItemClickedEvent",
    "MenuItemId",
    "MenuItemState",
    "MenuItemSubmenuClosedEvent",
    "MenuItemSubmenuOpenedEvent",
    "MenuItemType",
    "MenuOpenedEvent",
    "MessageDialog",
    "MessageDialogResult",
    "ModifierKey",
    "ModifierKeysChangedEvent",
    "NativeApiError",
    "NativeObject",
    "NotificationActivatedEvent",
    "NotificationEvent",
    "NotificationManager",
    "Placement",
    "Point",
    "PositioningStrategy",
    "PositioningStrategyType",
    "Preferences",
    "ProtocolHandler",
    "ProtocolHandlerEvent",
    "ProtocolUrlReceivedEvent",
    "Rectangle",
    "ResizeEdge",
    "ScreenCaptureOptions",
    "ScreenCapturer",
    "ScreenRecorder",
    "ScreenRecordingCancelledEvent",
    "ScreenRecordingCompletedEvent",
    "ScreenRecordingEvent",
    "ScreenRecordingFailedEvent",
    "ScreenRecordingOptions",
    "ScreenRecordingStartedEvent",
    "ScreenRecordingState",
    "SecureStorage",
    "Shortcut",
    "ShortcutActivatedEvent",
    "ShortcutEvent",
    "ShortcutId",
    "ShortcutManager",
    "ShortcutOptions",
    "ShortcutRegisteredEvent",
    "ShortcutRegistrationFailedEvent",
    "ShortcutReleasedEvent",
    "ShortcutScope",
    "ShortcutUnregisteredEvent",
    "Size",
    "TaskbarEvent",
    "TaskbarFlashOptions",
    "TaskbarFlashTarget",
    "TaskbarProgressState",
    "TaskbarThumbnailButton",
    "TaskbarThumbnailButtonClickedEvent",
    "TaskbarThumbnailButtonId",
    "TextAlignment",
    "TextField",
    "TextFieldChangedEvent",
    "TextFieldSubmittedEvent",
    "TextRange",
    "TitleBarStyle",
    "TrayIcon",
    "TrayIconClickedEvent",
    "TrayIconDoubleClickedEvent",
    "TrayIconEvent",
    "TrayIconId",
    "TrayIconPosition",
    "TrayIconRightClickedEvent",
    "TrayManager",
    "UrlOpenErrorCode",
    "UrlOpenResult",
    "UrlOpener",
    "View",
    "ViewAlignment",
    "ViewBackend",
    "ViewBlurredEvent",
    "ViewEvent",
    "ViewFocusedEvent",
    "ViewId",
    "ViewLayout",
    "ViewResizedEvent",
    "ViewUpdatingEvent",
    "VisualEffect",
    "Window",
    "WindowBlurredEvent",
    "WindowCloseRequestedEvent",
    "WindowClosedEvent",
    "WindowCornerPreference",
    "WindowCreatedEvent",
    "WindowDockSide",
    "WindowDockedEvent",
    "WindowDragCancelledEvent",
    "WindowDragEndedEvent",
    "WindowDragEvent",
    "WindowDragMovedEvent",
    "WindowDragSession",
    "WindowEnteredFullScreenEvent",
    "WindowEvent",
    "WindowExitedFullScreenEvent",
    "WindowFocusedEvent",
    "WindowId",
    "WindowLevel",
    "WindowManager",
    "WindowMaximizedEvent",
    "WindowMinimizedEvent",
    "WindowMovedEvent",
    "WindowNumber",
    "WindowOcclusionChangedEvent",
    "WindowOcclusionState",
    "WindowProperty",
    "WindowPropertyChangedEvent",
    "WindowResizedEvent",
    "WindowRestoredEvent",
    "WindowScaleFactorChangedEvent",
    "WindowShadow",
    "WindowShape",
    "WindowTaskbar",
    "WindowUndockedEvent",
    "is_event_loop_running",
]
