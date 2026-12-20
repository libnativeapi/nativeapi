import SwiftUI
import NativeAPI

@main
struct HostExample: App {
  var body: some Scene {
    WindowGroup("NativeAPI · SwiftUI") {
      Editor()
    }
  }
}

@MainActor
private struct Editor: SwiftUI.View {
  @StateObject private var anchor = HostWindowAnchor()
  @StateObject private var actions = WindowActions()
  @Environment(\.displayScale) private var scale
  @Environment(\.colorScheme) private var scheme
  @State private var note = ""
  @State private var recording = false
  @State private var shortcut = "None"

  var body: some SwiftUI.View {
    VStack(alignment: .leading, spacing: 14) {
      Text("Quick note").font(.title2.bold())
      SwiftUI.TextField("Type here to check editor focus", text: $note)
      HStack {
        Button("Hint") { actions.show(anchor, interactive: false) }
        Button("Options") { actions.show(anchor, interactive: true) }
        Button("Close layer") { actions.closeLayer() }
        Button("Menu") { actions.openMenu(anchor, scale: scale, scheme: scheme) }
      }
      .nativeWindowAnchor(anchor)
      Button(recording ? "Press a shortcut…  Esc cancels" : "Record shortcut · \(shortcut)") {
        recording.toggle()
      }
      .nativeShortcutRecorder(isRecording: $recording) { action in
        switch action {
        case .cancel: break
        case .clear: shortcut = "None"
        case let .recorded(key) where !key.modifiers.isEmpty:
          shortcut = key.toString() ?? "Unknown"
        default: return .passThrough
        }
        recording = false
        return .consume
      }
      Text(actions.status).font(.caption).foregroundColor(.secondary)
    }
    .padding(24)
    .frame(minWidth: 440, minHeight: 220)
    .onDisappear { actions.dismiss() }
  }
}

@MainActor
private final class WindowActions: ObservableObject {
  @Published var status = "Use File → New Window to try a second editor."
  private var layer: NativeOverlay?
  private var closeMenu: (() -> Void)?

  func show(_ anchor: HostWindowAnchor, interactive: Bool) {
    guard let parent = anchor.window, let rect = anchor.screenRect() else { return }
    let config = NativeOverlayConfiguration(
      frame: NativeAPI.Rectangle(
        x: rect.x, y: rect.y + rect.height + 6, width: 200, height: interactive ? 92 : 42),
      ignoresMouseEvents: !interactive)
    if let layer, layer.isPresented {
      layer.childOverlays.forEach { $0.close() }
      layer.update(configuration: config)
      layer.updateContent { panel(interactive) }
    } else {
      layer = NativeOverlay.present(parent: parent, configuration: config) { panel(interactive) }
    }
    if layer == nil { status = "Overlay unavailable" }
  }

  @ViewBuilder private func panel(_ interactive: Bool) -> some SwiftUI.View {
    VStack(spacing: 8) {
      if interactive {
        Button("Pin note") { [weak self] in
          self?.status = "Pinned"
          self?.layer?.close()
        }
        Button("More…") { [weak self] in self?.openChild() }
      } else {
        Text("This hint lets clicks through.").font(.caption)
      }
    }
    .frame(maxWidth: .infinity, maxHeight: .infinity)
    .background(SwiftUI.Color.white)
    .environment(\.colorScheme, .light)
    .cornerRadius(8)
  }

  private func openChild() {
    guard let layer, layer.childOverlays.isEmpty, let frame = layer.window?.bounds else { return }
    let config = NativeOverlayConfiguration(
      frame: NativeAPI.Rectangle(x: frame.x + frame.width, y: frame.y, width: 144, height: 56))
    layer.presentChild(configuration: config) { [weak self] in
      Button("Close submenu") { [weak self] in self?.closeLayer() }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(SwiftUI.Color.white).environment(\.colorScheme, .light)
    }
  }

  func closeLayer() {
    (layer?.childOverlays.last ?? layer)?.close()
  }

  func openMenu(_ anchor: HostWindowAnchor, scale: CGFloat, scheme: ColorScheme) {
    dismiss()
    guard let rect = anchor.screenRect(),
          let position = PositioningStrategy.absolute(Point(x: rect.x, y: rect.y + rect.height)),
          let menu = NativeAPI.Menu.create(), let submenu = NativeAPI.Menu.create(),
          let group = NativeAPI.MenuItem.createWithLabelAndType("Favorites", type: .submenu),
          let pin = NativeAPI.MenuItem.createWithLabelAndType("Pin note", type: .normal)
    else {
      status = "Menu unavailable"
      return
    }
    defer { position.dispose() }
    let icon = NativeAPI.Image.fromSwiftUIView(
      size: CGSize(width: 16, height: 16), scale: scale, colorScheme: scheme
    ) {
      SwiftUI.Image(systemName: "star.fill").foregroundColor(.primary)
    }
    group.setIcon(icon)
    pin.setIcon(icon)  // A nil icon still leaves an actionable label.
    submenu.addItem(pin)
    group.setSubmenu(submenu)
    menu.addItem(group)
    let click = pin.addListener { [weak self] event in
      if case .itemClicked = event { self?.status = "Pinned from the native menu" }
    }
    let closed = menu.addListener { [weak self] event in
      if case .closed = event { self?.dismiss() }
    }
    // open() returns before tracking finishes. Keep the handles until .closed.
    closeMenu = {
      _ = menu.removeListener(closed)
      _ = pin.removeListener(click)
      _ = menu.close()
      pin.dispose()
      group.dispose()
      submenu.dispose()
      menu.dispose()
      icon?.dispose()
    }
    if !menu.open(position, placement: .bottomStart) {
      dismiss()
      status = "Menu unavailable"
    }
  }

  func dismiss() {
    layer?.close()
    layer = nil
    let release = closeMenu
    closeMenu = nil
    release?()
  }
}
