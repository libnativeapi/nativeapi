// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

// Pulled into lib.rs with `include!("modules.rs");`.

pub mod accessibility_manager;
pub mod app_info;
pub mod application;
pub mod clipboard;
pub mod color;
pub mod device_info;
pub mod dialog;
pub mod display;
pub mod display_manager;
pub mod drag_source;
pub mod drop_target;
pub mod event_request;
pub mod file_dialog;
pub mod file_manager;
pub mod geometry;
pub mod image;
pub mod keyboard;
pub mod keyboard_monitor;
pub mod launch_at_login;
pub mod menu;
pub mod message_dialog;
pub mod notification_manager;
pub mod placement;
pub mod positioning_strategy;
pub mod preferences;
pub mod protocol_handler;
pub mod secure_storage;
pub mod shortcut;
pub mod shortcut_manager;
pub mod tray_icon;
pub mod tray_manager;
pub mod url_opener;
pub mod view;
pub mod window;
pub mod window_drag_session;
pub mod window_manager;
pub mod window_shadow;
pub mod window_shape;
pub mod window_taskbar;

// Flat re-exports, so `use nativeapi::Display;` works alongside
// `use nativeapi::display::Display;`.
pub use accessibility_manager::{AccessibilityManager};
pub use app_info::{AppInfo};
pub use application::{Brightness, ApplicationEvent, Application};
pub use clipboard::{ClipboardData, ClipboardEvent, Clipboard};
pub use color::{Color};
pub use device_info::{DeviceInfo};
pub use dialog::{DialogModality};
pub use display::{DisplayId, DisplayOrientation, DisplayEvent, Display, DisplayRef};
pub use display_manager::{DisplayManager};
pub use drag_source::{DragOperation, DragSourceEvent, DragSource, DragSourceRef};
pub use drop_target::{DropTargetEvent, DropTarget, DropTargetRef};
pub use event_request::{EventDecision, EventDecisionRef, EventRequest, EventRequestRef};
pub use file_dialog::{FileDialogMode, FileDialogResult, FileDialog, FileDialogRef};
pub use file_manager::{FileManager};
pub use geometry::{Point, Size, Rectangle, EdgeInsets};
pub use image::{Image, ImageRef};
pub use keyboard::{ModifierKey, KeyboardAccelerator, KeyboardEvent};
pub use keyboard_monitor::{KeyboardMonitor, KeyboardMonitorRef};
pub use launch_at_login::{LaunchAtLogin, LaunchAtLoginRef};
pub use menu::{MenuId, MenuItemId, MenuBackend, MenuItemType, MenuItemState, MenuEvent, MenuItem, MenuItemRef, Menu, MenuRef};
pub use message_dialog::{MessageDialogResult, MessageDialog, MessageDialogRef};
pub use notification_manager::{NotificationEvent, NotificationManager};
pub use placement::{Placement};
pub use positioning_strategy::{PositioningStrategyType, PositioningStrategy, PositioningStrategyRef};
pub use preferences::{Preferences, PreferencesRef};
pub use protocol_handler::{ProtocolHandlerEvent, ProtocolHandler};
pub use secure_storage::{SecureStorage, SecureStorageRef};
pub use shortcut::{ShortcutId, ShortcutScope, ShortcutOptions, ShortcutEvent, Shortcut, ShortcutRef};
pub use shortcut_manager::{ShortcutManager};
pub use tray_icon::{TrayIconId, ContextMenuTrigger, TrayIconPosition, TrayIconEvent, TrayIcon, TrayIconRef};
pub use tray_manager::{TrayManager};
pub use url_opener::{UrlOpenErrorCode, UrlOpenResult, UrlOpener};
pub use view::{ViewId, ViewLayout, ViewAlignment, TextAlignment, ViewBackend, TextRange, ViewEvent, View, ViewRef, Label, LabelRef, Button, ButtonRef, TextField, TextFieldRef, ImageView, ImageViewRef};
pub use window::{WindowId, WindowNumber, TitleBarStyle, WindowDockSide, WindowCornerPreference, WindowProperty, WindowOcclusionState, VisualEffect, ResizeEdge, WindowEvent, Window, WindowRef};
pub use window_drag_session::{WindowDragEvent, WindowDragSession, WindowDragSessionRef};
pub use window_manager::{WindowManager};
pub use window_shadow::{WindowShadow, WindowShadowRef};
pub use window_shape::{WindowShape, WindowShapeRef};
pub use window_taskbar::{TaskbarThumbnailButtonId, TaskbarProgressState, TaskbarFlashTarget, TaskbarFlashOptions, TaskbarEvent, TaskbarThumbnailButton, TaskbarThumbnailButtonRef, WindowTaskbar, WindowTaskbarRef};
