## Unreleased

- **Breaking change (macOS)**. `SecureStorage` now uses only the Data Protection Keychain (macOS 10.15+). Sign and provision the host with its private app identifier. Existing login keychain entries are neither read nor migrated. Users may need to sign in again.
- Set `native_secure_storage_set_interaction_allowed(handle, false)` on a storage instance to prohibit authentication prompts. Interaction is allowed by default.

## 0.6.4

- Add `include_modules` and `exclude_modules` build hook options and the corresponding `NATIVEAPI_INCLUDE_MODULES` and `NATIVEAPI_EXCLUDE_MODULES` environment variables. The hook resolves source dependencies and platform libraries from the core module manifest.
- Add FFI bindings for screenshots, screen recording, audio capture, file management and watching, system fonts, accessibility preferences, native controls, canvas drawing and virtual lists.
- Extend the C ABI for application and window events, drop validation, asynchronous file dialogs, scoped clipboards, menu validation and local notifications with action buttons and delivery events.
- Windows builds now include GDI+ consistently with and without `NOMINMAX`, including the default Win32 backend ([#105](https://github.com/libnativeapi/nativeapi/issues/105)). Restore tray icons after Explorer restarts and fix frameless shadows during live resize.
- Fix GTK 3 menu updates and GTK 4 popup positioning and shutdown on Linux. Rebind the remaining Wayland portal shortcuts when unregistering a shortcut.

### Breaking changes

- On macOS, the native shortcut manager no longer registers media keys. Ordinary global hotkeys still use Carbon.

## 0.6.3

- Add FFI bindings for cross-platform single-instance locking and IPC (`Application`), Windows `WindowTaskbar` (progress, overlay icons, thumbnail toolbar buttons, and custom thumbnails with Aero Peek live preview), and extended desktop `MessageDialog` options.
- Linux: support both GTK 3 (default for Dart/Flutter) and opt-in GTK 4 via `linux_backend` build hook user define or `NATIVEAPI_LINUX_BACKEND=GTK4`.
- Windows: add opt-in WinUI 3 backend support to the build hook ([#63](https://github.com/libnativeapi/nativeapi/issues/63)), and allow apps to skip building the native library on chosen platforms ([#56](https://github.com/libnativeapi/nativeapi/issues/56)).
- Windows: ensure STA COM initialization in `FileDialog::Open`, fix maximized hidden-title-bar `WM_NCCALCSIZE` monitor lookup ([#53](https://github.com/libnativeapi/nativeapi/issues/53)), only post `WM_QUIT` when the primary `Application::Run` window closes, marshal `DropTarget` registration to the window thread and throttle `DragOver` ([#57](https://github.com/libnativeapi/nativeapi/issues/57)), defer approved `WM_CLOSE` delivery ([#59](https://github.com/libnativeapi/nativeapi/issues/59)), sync fullscreen client size and preserve hidden-title-bar DWM borders ([#60](https://github.com/libnativeapi/nativeapi/issues/60)), and restore window frames before geometry changes ([#69](https://github.com/libnativeapi/nativeapi/pull/69)).

## 0.6.2

- Reduce native library size on Android, iOS, Linux, and macOS by hiding internal C++ symbols and removing unused code.
- Add FFI bindings for system brightness, native view typography and accessibility, text selection and IME state, and rich text and custom clipboard formats.
- **Breaking for raw FFI consumers:** `native_clipboard_data_t` now includes an `rtf` pointer. Use the matching native library when exchanging this struct.
- Windows: resolve the current process window across Dart isolate threads and hidden startup windows, including after a Flutter hot restart ([#49](https://github.com/libnativeapi/nativeapi/issues/49)).
- Windows 11: suppress the DWM border for explicit frameless windows when they gain or lose focus; restore normal frame rendering when frameless mode is disabled ([#50](https://github.com/libnativeapi/nativeapi/issues/50)).

## 0.6.1

- Windows: keep the owning window active while tracking a window-relative popup menu ([nativeapi-core#94](https://github.com/libnativeapi/nativeapi-core/pull/94)).

## 0.6.0

- **Breaking:** requires Flutter 3.50 / Dart 3.14.
- macOS: preserve a pending Flutter quit decision when AppKit acknowledges synchronous cancellation, so approving the later Dart response exits normally ([nativeapi-core#65](https://github.com/libnativeapi/nativeapi-core/issues/65)).
- Linux: implement tray context menu popups and dismissal on X11, including double-click triggers. Document the native Wayland requirement to use host-rendered `Clicked` or `RightClicked` menus ([nativeapi-core#88](https://github.com/libnativeapi/nativeapi-core/issues/88)).
- Windows: closing a window whose close request a listener approved asynchronously no longer crashes the Dart VM with `Dart_EnterIsolate expects there to be no current isolate`. Acknowledging an event now resolves its vote from the main loop, so the approved close no longer runs, and tears down the Flutter engine, inside `native_event_delivery_complete` ([window_manager#593](https://github.com/leanflutter/window_manager/issues/593)).
- Linux: keep the hidden-title-bar shadow gutter transparent when KDE injects high-priority GTK styles ([window_manager#594](https://github.com/leanflutter/window_manager/issues/594)).
- Linux: use the current GTK allocation when updating a shadow input region, so the right and bottom content edges remain clickable after resize ([window_manager#595](https://github.com/leanflutter/window_manager/issues/595)).

## 0.5.10

- Linux: clear the automatically generated shadow input region when restoring the title bar, so enlarged windows receive input beyond their former picture-in-picture bounds. Preserve explicit input shapes and mouse pass-through policies ([nativeapi-core#90](https://github.com/libnativeapi/nativeapi-core/pull/90)).

## 0.5.9

- Windows: keep every tray icon registered with the shell and toggle it with `NIS_HIDDEN` instead of removing and re-adding the entry. An icon added after another one was removed could stay visible but deaf to clicks in an elevated application ([tray_manager#110](https://github.com/leanflutter/tray_manager/issues/110)).

## 0.5.8

- Fix Linux builds with GLib older than 2.74, including Ubuntu 22.04, by avoiding the newer `G_CONNECT_DEFAULT` enum name ([nativeapi-core#89](https://github.com/libnativeapi/nativeapi-core/pull/89)).

## 0.5.7

- Weak-link ServiceManagement on macOS so loading the native library does not require the macOS 13+ `SMAppService` class ([#20](https://github.com/libnativeapi/nativeapi/pull/20), [nativeapi-core#87](https://github.com/libnativeapi/nativeapi-core/pull/87)).

## 0.5.6

- Add asynchronous shortcut registration requests with request IDs, cancellation and scoped pending-request cleanup across interpreter restarts.
- Support native Wayland GlobalShortcuts Portal sessions, desktop-selected binding descriptions, activation/release notifications and resource cleanup on denial, cancellation or service loss. Host application identity and a working desktop provider are required.

- Support macOS Play/Pause and other media shortcuts in global and application scope, with down/up delivery, autorepeat handling, independent scope cleanup, focus recovery and permission-loss cleanup. Global media taps require OS authorization; ordinary Carbon shortcuts retain their existing permission behavior.

## 0.5.5

- Add explicit frameless window mode with alias-shared state and property events; title-bar changes restore the frame while shadow preferences stay independent.
- Expose the macOS native window-server number for interoperability. Keep nativeapi window IDs unchanged.
- Separate macOS zoom policy from resizability and preserve explicit programmatic maximize/restore. Ignore Windows frame dragging/resizing in fullscreen and dispatch it on the native owner thread.

## 0.5.4

- Preserve desktop native shortcut keycodes, Windows native repeat behavior and Linux CapsLock modifiers. Reject conflicting X11 grabs safely and retain overlapping lock-state registrations.

- Implement Windows/Linux native caption-group visibility without changing individual button policies; preserve updates through fullscreen. Disabling the Windows close command keeps the other caption buttons. Keep application content header bars intact on Linux.
- Preserve Linux fullscreen and minimize requests made before the first GTK map, including cancellation and the requested width after leaving initial fullscreen.

- Allow a new close request after a completed veto while its native rejection reply is queued, preserving `onWindowClose` callbacks that call `destroy()`.
- Add native Windows desktop-toolbar docking with shared state, dock/undock events and automatic reservation cleanup, plus reversible vertical maximization.
- Add Linux X11 exclusive keyboard grabs with ownership checks and release on hide or native destruction; Wayland reports the capability as unsupported.
- Add macOS window-frame animation and independent full-screen-space visibility. Preserve other collection-behavior flags when changing workspace visibility.
- Fix macOS restored events after re-subscribing while a window is maximized. Preserve Linux maximize requests made before a GTK window is first mapped.

## 0.5.3

- Windows: an elevated application's tray icon receives clicks again (leanflutter/tray_manager#110); template icons also follow system theme changes while elevated. Window events are delivered on the thread that owns the windows (libnativeapi/nativeapi#18).

- Confirm HarmonyOS immersive-layout requests against the real SDK result and live layout flag on workers, reject overlapping alias requests, and cancel pending work on native destruction. Keep computer floating-main no-op and native-caption inset limits explicit.

- Implement HarmonyOS fullscreen-mode policy with preserved floating/split bits, an explicit host override baseline and primary Stage fallback. Serialize UI/worker requests, keep policies on SDK refusal, and cancel pending requests on native destruction. The SDK couples fullscreen and maximize; unknown child policy queries return false.

- Use native HarmonyOS fullscreen modes for eligible freeform child windows, restore their previous maximized/floating state and report confirmed SDK state through C++/C queries and fullscreen events. Preserve phone SDK layout restrictions.

- Implement HarmonyOS custom title-bar double-click actions through public SDK maximize/recover, including eligible SDK children. Check live free-window support to reject phone SDK no-op success, respect applied maximize policies and invalid modes, reject overlapping requests and cancel pending work on native destruction; UI submissions are asynchronous and workers wait for SDK completion.

- Implement independent HarmonyOS minimize/maximize/close caption-button policies, composed with collective visibility and title-bar styles, with C++/C property events. These affect caption buttons only: native title-bar double-click can still maximize, and primary programmatic Close retains its existing restriction.

- Recover HarmonyOS custom shadows after native helper destruction; verify primary-window rendering and decoration/default restoration on computers, and SDK refusal on phones.

- Implement HarmonyOS custom window shadows through an optional Stage companion: core-rendered colors, blur and offset, copied C++/C configuration, click-through helpers, live geometry and visibility, clipped shapes and native closure cleanup.

- Return transparent colors for malformed hexadecimal input without throwing; preserve combined keyboard modifiers across the C ABI.

- **Breaking (C++):** retain shared windows in relative positioning strategies and expose the owning relative-window getter in all bindings. C++ callers must pass `Relative(window)` instead of `Relative(*window)`.

- Display HarmonyOS native-view tooltips from real hover events through the optional NativeTooltipHost companion. Public SDK popups preserve focus and underlying clicks; updates, clearing, hidden/disabled ancestors, removal, node replacement and ContentSlot lifecycle cancel stale presentations.

- Implement HarmonyOS child-window reparenting through the public SDK. Read actual parent relationships, including embedding-host changes; reject cycles, invalid handles and overlapping requests, and wait for SDK completion on workers. Verify native/C behavior and real parent destruction on phone/computer simulators.

- Query the actual HarmonyOS visible-window stack for window hit testing on workers, with nonblocking completed snapshots on UI and per-display caches. Verify focus-independent child layers, SDK raises, exclusions and destruction through C++/C on phone/computer; restore the device-information test export and rerun storage/metadata acceptance.

- Preserve HarmonyOS Preferences removal semantics for missing keys. Share each scope's native store and serialize compound operations, closing the SDK handle only after the final owner; verify C++/C, SDK interoperability, concurrency, limits and real process persistence on phone/computer simulators.

- Read live HarmonyOS user device names through the public Settings SDK with the documented market-name fallback. Preserve unavailable distribution names as empty, and report the process build ABI independently of the kernel machine. Verify all seven getters through ordinary C++/C UI and worker reads, real restored name changes and process restarts on phone/computer simulators.

- Implement HarmonyOS public-NDK key press/release monitoring with shared native registration, UI delivery, stopped-epoch invalidation and guarded destruction. Both phone/computer system-app debug fixtures pass real input and C++/C lifecycle checks; normal apps remain denied even with the tested ACL. Modifier-state events and remaining permission/teardown audits stay open.

- Read actual HarmonyOS self startup status through the public SDK on workers, with nonblocking last-completed UI snapshots. Resolve default metadata after host attachment; keep programmatic startup controls unavailable and record display names as metadata only.

- Implement HarmonyOS application-local shortcuts through the explicit NativeShortcutHost component adapter, without probing or reserving global chords. Verify phone/computer real input, disabled states, C callback lifetime, worker registration and callback/event self-removal. Additional windows/native-only hosts and repeat/teardown audits remain open.

- Implement HarmonyOS application metadata, native image codecs, ASSET encrypted storage and clipboard image/local-file formats. ArkTS hosts initialize nativeapi and attach UIAbilityContext explicitly.

- Add HarmonyOS window management for initialized ArkTS hosts: main/child window lookup, asynchronous child creation, geometry, focus, visibility, full screen, native events and cancellable child closing. Host integration is explicit; Flutter does not attach WindowStage automatically.

- macOS: add `ShortcutReleasedEvent` for system key-up delivery and accept Fn / CapsLock accelerators (hotkey_manager migration).
- Add core clipboard text, HTML, images, file paths and change notifications on desktop and iOS; Android native hosts support monitoring and text/HTML through C++/JNI (no Flutter auto-initialization).

## 0.5.2

* Built from core with the Windows display name fix listed in nativeapi 0.5.2.

## 0.5.1

* `native_handle_finalize` and `native_user_data_revoke`: the native
  finalizers `nativeapi` attaches to handles and callbacks, which release a
  handle on the main thread and stop the core from calling a callback whose
  isolate group has shut down.

## 0.5.0

* Regenerated against core for the additions listed in nativeapi 0.5.0: window
  close capability, object listeners, close and quit request payloads, event
  decisions, and the new window and tray icon functions.

## 0.4.1

* Event loop shim for plain Dart programs (`src/event_loop*`, bound in
  `lib/src/event_loop.dart`): `cnativeapi_run_ui_thread`,
  `cnativeapi_start_event_loop`, `cnativeapi_pump_event_loop` and
  `cnativeapi_exit`, compiled into the same library as the core. They back
  `runNativeApp()` in `nativeapi`.

## 0.4.0

* `native_view_backend_t` and `native_view_is_backend_supported`,
  `native_view_set_default_backend`, `native_view_get_default_backend`,
  `native_view_get_backend`.
* Raw bindings for the view module (`native_view_*`, `native_label_*`,
  `native_button_*`, `native_text_field_*`, `native_image_view_*`,
  `native_window_get_content_view`) and `native_edge_insets_t`.
* cnativeapi is now a plain Dart package instead of a Flutter FFI plugin, so it
  works in Dart command-line apps as well as Flutter apps. A build hook
  (`hook/build.dart`) compiles the nativeapi core with the target's toolchain
  in place of the per-platform CMake, CocoaPods and SwiftPM projects.
* **Breaking:** the bindings are top-level `@Native` functions. The
  `CNativeApiBindings` class and the `cnativeApiBindings` instance are gone;
  call `native_window_create()` instead of
  `cnativeApiBindings.native_window_create()`. Enum-typed struct fields are
  now also readable as the Dart enum; the raw value is `<field>AsInt`.
* **Breaking:** every function taking a callback, and every struct with a
  callback field, takes a `native_release_user_data_t` after its `user_data`
  (`nullptr` if there is nothing to release). The core calls it exactly once,
  on the main thread, once it can no longer call the callback.
* The WinUI 3 backend on Windows (`NATIVEAPI_ENABLE_WINUI3`) is not built by
  the hook; the Win32 implementations are used.

* `native_window_set_content_under_title_bar`,
  `native_window_is_content_under_title_bar` and
  `native_window_is_content_under_title_bar_supported` are new, and
  `NATIVE_TITLE_BAR_STYLE_HIDDEN` now hides the window control buttons on macOS too.
  See the `nativeapi` changelog.
* `native_window_set_visual_effect` returns whether the effect is in force;
  `native_window_is_visual_effect_supported` is new, and so are the effects `MICA_ALT`,
  `HUD`, `POPOVER` and `MENU`. The effect is read from the native window, shows in a
  Flutter window on macOS, and on Windows Blur is a plain blur-behind that works on
  Windows 10. See the `nativeapi` changelog.
* `LaunchAtLogin` on Windows: an app running from an MSIX package gets a shortcut in the
  user's Startup folder, because the `Run` registry key an MSIX container writes is
  virtualized and never read. `IsEnabled()` also reads Explorer's `StartupApproved\Run`
  flag and `Enable()` clears it, so an entry the user switched off in Task Manager is not
  reported as enabled and enabling it again really enables it. The registry is written
  through the wide API, so a non-ASCII identifier or path survives.
* `LaunchAtLogin` on macOS: `setProgram()` naming the running application registers that
  application whatever the identifier says, instead of failing because the identifier does
  not name a bundled login item helper. Arguments are recorded but never delivered —
  `SMAppService` starts the app bundle, nothing else — where before any argument made
  `enable()` fail.

## 0.3.0

* **Breaking:** requires Flutter 3.47 / Dart 3.13.
* Android: the shared library is linked with 16 KB page alignment, so it loads on the
  Android 15 devices that use 16 KB memory pages.
* Linux: building no longer asks for `libayatana-appindicator3-dev`. The tray icon has been a
  StatusNotifierItem over D-Bus for a while; only the plugin's CMake file still required
  and linked the library.
* Update the embedded core: a translucent window background is see-through on Windows and
  Linux, `native_window_set_has_shadow` works on Linux, Linux hides GTK's header bar for
  `titleBarStyle = hidden` instead of un-decorating the window, and a Linux window's
  content size is measured without the shadow margin.

## 0.2.7

* Same as 0.2.6; released together with nativeapi 0.2.7 (there is no nativeapi 0.2.6).

## 0.2.6

* Update the embedded core and regenerate the C bindings.
* Add `native_tray_icon_set_icon_template` / `_is_icon_template`, `_set_icon_size` /
  `_get_icon_size`, `_set_icon_position` / `_get_icon_position` and
  `native_tray_icon_position_t`. macOS no longer forces tray icons to be template images.
* Add `native_window_set_parent_window` / `native_window_get_parent_window`, and the
  `NATIVE_WINDOW_EVENT_TYPE_CREATED` / `_CLOSED` window events.
* macOS: a window background color with alpha makes the window non-opaque.
* Windows: tray icons are added again when Explorer restarts; menu item clicks are emitted
  before the popup call returns, and its result says whether the menu was shown.
* Linux: one D-Bus connection per tray icon; window geometry measured by frame and content.
* Fix window handlers being called for menus that were already destroyed.

## 0.2.5

* Update the embedded core and regenerate the C bindings.
* Add `native_drag_source_*`, `native_drop_target_*` and `native_window_drag_session_*`
  for dragging files and text in and out of windows and for tear-off window drags, plus
  `native_window_manager_get_window_at_point`.
* Add `native_window_set_visible_in_taskbar` / `native_window_is_visible_in_taskbar`.
* Emit the window resized, moved, minimized, maximized and restored events, which the
  ABI declared the whole way through but never dispatched.
* Windows: track full screen as window state instead of comparing rectangles, fix
  `native_window_set_has_shadow`, the hidden title bar style, `native_window_is_minimized`,
  window hit testing and late drag starts, submenu detach/reattach and Top End placement.
* Linux: fix `native_window_manager_get_current` and `native_window_is_focused`,
  implement `native_window_start_dragging`, keep the application running instead of
  exiting at once, stop crashing on window-relative context menus, and survive monitors
  being replaced.
* macOS: keep the mouse gesture after a native window drag or resize starts.

## 0.2.4

* Windows: compile the C API directly into the plugin DLL to retain exported entry points.
* Compile Apple core sources as separate translation units to avoid duplicate definitions.
* Update the embedded core and generated C bindings.

## 0.2.3

* Add `native_window_set_non_activating` / `native_window_is_non_activating`
* macOS: `native_window_set_focusable` is now implemented (it was a no-op)

## 0.2.2

* Fix macOS build failure in 0.2.1: `redefinition of 'ToStdString'`. The macOS unity
  build compiles every platform `.mm` into one translation unit, and `app_info`,
  `device_info` and `launch_at_login` each defined that helper privately

## 0.2.1

* Update `cxx_impl` to core 5a5afc7
* Add `AppInfo` C bindings (name, identifier, version, build number)
* Add `DeviceInfo` C bindings (name, model, manufacturer, OS, kernel, architecture)
* Fix window focused/blurred events never being dispatched on macOS, Windows and Linux

## 0.2.0

* Regenerate the complete C bindings from the new code generator
* Unify the object identity/lifecycle model with a generational handle table
* Fix tray icon bounds on multi-display setups (macOS)
* Fix macOS global shortcuts never firing
* Rewrite EventEmitter locking and dispatch; add a main-thread dispatcher
* Add `UrlOpener` CanOpen support
* Require C++17 and propagate the requirement to consumers
* Remove the obsolete Python bindgen tooling

## 0.1.4

* Fix macOS menu item disabled state not being respected
* Fix Windows window `SetMinimumSize`/`SetMaximumSize` not working
* Add per-monitor DPI scaling for Windows display and window geometry
* Track menu item enabled state and update flags on Windows
* Adjust Linux tray icon menu trigger handling

## 0.1.3

* Remove duplicate macOS deployment target build setting from the podspec
* Update storage example Darwin integration to use Swift Package Manager

## 0.1.2

* Add LaunchAtLogin C bindings

## 0.1.1

* Add multi-platform FFI C bindings (Android, iOS, Linux, macOS, Windows)
* Migrate iOS and macOS native bindings to SwiftPM
* Add UrlOpener C bindings
* Add autostart and global shortcuts C bindings
* Add window visual effects and color C bindings
* Add title bar style and control button C bindings
* Introduce bindgen code generation toolchain

## 0.1.0

* Initial release
