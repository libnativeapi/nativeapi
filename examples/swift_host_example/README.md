# SwiftUI window and menu example

From the workspace root, with the pinned Core submodule checked out, run

```sh
swift run --package-path examples/swift_host_example
swift test --package-path bindings/swift --filter SwiftUIHostHelpersTests
```

[HostExample.swift](Sources/SwiftHostExample/HostExample.swift) is a macOS 11+
SwiftUI app. Each editor owns its anchor and actions. The component imports only
`SwiftUI` and `NativeAPI`. Run UI operations on the main actor. The SwiftUI
helpers are excluded on targets without SwiftUI. The native hosting and
rasterization paths require AppKit. Keep the corresponding window, view,
keyboard and image modules enabled if filtering the Swift package.

## Try the four host features

1. **Find a window (#111).** Open a second editor with File → New Window.
   Click **Hint** in each. The panel should appear below that editor’s controls.
   Move the window between displays and click again. Attach
   `.nativeWindowAnchor(anchor)` to the anchor view and query
   `anchor.screenRect()` at presentation time. Rectangles use top-left logical
   points. Do not multiply them by the display scale. Before mounting or after
   closing, the window and rectangle are nil. For descendants, use
   `.resolveNativeWindow()` and `@Environment(\.nativeWindow)`.
2. **Host an overlay (#112).** Focus the text field, show **Hint**, then click
   **Options**. The same non-activating panel changes from a click-through hint
   to an interactive list. **More…** opens a child. **Close layer** closes
   the innermost layer first. Closing the editor dismisses the entire stack.
   Retain the result of `NativeOverlay.present`, handle nil, and call `close()`
   when finished. For a view-scoped lifetime, use
   `.nativeOverlay(isPresented:configuration:onClose:content:)` instead.
3. **Record a shortcut (#114).** Click **Record shortcut** and try ⌘K,
   Escape to cancel, or Delete to clear. Unhandled keys pass through to the
   window. Switching windows stops recording. The modifier uses the local
   content view and needs no global input permission. For an explicit window,
   retain a `WindowShortcutRecorder` and stop it when the control disappears.
4. **Share a menu icon (#129).** **Menu** uses a single SwiftUI star for
   **Favorites** and **Pin note**. Try light and dark appearance. A 16-point
   icon has 16 pixels at 1× and 32 at 2×. Invalid input or a failed render
   returns nil and the text action still works. Keep the image, menu and item
   handles alive until the menu emits `.closed`, or release them immediately
   if opening fails. Rendering uses ImageRenderer on macOS 13+ and an offscreen
   hosting view on macOS 11–12.

```swift
let recorder = WindowShortcutRecorder()  // Store on the editor's owner.
let started = recorder.start(in: window) { action in
  switch action {
  case .cancel, .clear: return .consume
  case let .recorded(key) where !key.modifiers.isEmpty:
    print(key.toString() ?? "")
    return .consume
  default: return .passThrough
  }
}
// If started is false, leave the control idle. On dismissal call recorder.stop().
```

## Related host calls (#110)

These are entry points for the other capabilities used by SwiftUI components.
Keep each listener ID and pass it to the same object's `removeListener(_:)`
on teardown. Optional handles returned by factories and getters carry their own
reference. Call `dispose()` on the UI thread when finished with an owned reference.

| Task | Swift usage and failure handling |
| --- | --- |
| Modifiers and cursor (#113, #115) | Read `ModifierKey(rawValue: window.currentModifiers)` or `window.isCapsLockOn`. Observe `.modifiersChanged` on the window. Save `view.cursor` before `view.setCursor(.pointer)` and restore the saved value on exit. |
| Editor state (#116, #117) | Check `window.isTextComposing` before taking focus. Save `let token = window.saveFocus()`. Zero means no target. Consume a nonzero token once with `window.restoreFocus(token)` or `window.discardSavedFocus(token)`. Restoration can fail when the editor has gone away. |
| Typography (#118–120) | Read `SystemTypography.shared.getSnapshot()` and `getControlSizing(.regular)`. Use `FontManager.shared.getFamilies()` for family names. Observe both managers to refresh cached values. For a body font `f`, use `NativeAPI.View.measureFontMetrics(.init(fontFamily: f.familyName, fontSize: f.size, fontWeight: f.weight, italic: f.italic))` and check `valid` and `isFallback` before layout. |
| Accessibility (#121, #122) | Check `AccessibilityManager.shared.isAnnouncementSupported()` and the result of `announce("Saved", priority: .normal)`. Read `getDisplayPreferences()` and observe `.displayPreferencesChanged`. Treat `.unavailable` separately from `.disabled`. |
| Appearance (#123) | Skip `window.isStatusBarWindow` when applying a theme. Check `window.setBrightness(.dark)` for success. Use `.system` to clear the window override. The application override then takes precedence over system appearance. |
| Multiple directories (#124) | Check `FileDialog.isModeSupported(.selectFolders)`, then create a `FileDialog` with that mode. Read `paths` on acceptance. Check `result` on failure or cancellation. |
| Config and state (#125, #126) | `NativeAPI.FileManager.shared.getUserConfigDirectory()` and `getUserStateDirectory()` return shared roots. Check for nil or empty paths and append the app directory. `readUtf8TextFile(path, maxBytes: 0)` defaults to 1 MiB and caps at 16 MiB. Test `status == .ok` before using `content`, which can be empty. |
| Directory changes (#127) | Keep the nonzero ID from `watchDirectory(path)`. Filter `.changed` events by ID, re-read the path after replacement and marshal UI updates to the main actor. Call `unwatchDirectory(id)` and remove the listener. |
| Isolated clipboard (#128) | Use `ClipboardScope.createUnique()` or `ClipboardScope.fromName("editor")`. A nil result means no scope. Use `release()` to end the scope and `dispose()` to drop the handle. Avoid silently using the system clipboard. |
| Browser host (#130, #131) | The [WASI example](../swift_wasi_example/README.md) includes the browser host. Use `Clipboard.shared.writeTextAsync` and `FileDialog.openAsync` from a user gesture. Handle rejection, cancellation and unsupported hosts. Read the selected file data before clearing it or disposing the dialog. |
