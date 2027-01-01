#if canImport(Darwin) && canImport(SwiftUI) && !NATIVEAPI_EXCLUDE_WINDOW
  import SwiftUI

  /// Portable desktop interaction capabilities supported by the current Apple SwiftUI host.
  public struct InteractionCapabilities: Equatable, Hashable, Sendable {
    public let isDesktop: Bool
    public let supportsKeyPress: Bool
    public let supportsDirectionalMoveCommands: Bool
    public let supportsEscapeCommand: Bool
    public let supportsKeyboardShortcuts: Bool
    public let supportsPointerHover: Bool
    public let supportsDropDestination: Bool

    public init(
      isDesktop: Bool,
      supportsKeyPress: Bool,
      supportsDirectionalMoveCommands: Bool,
      supportsEscapeCommand: Bool,
      supportsKeyboardShortcuts: Bool,
      supportsPointerHover: Bool,
      supportsDropDestination: Bool
    ) {
      self.isDesktop = isDesktop
      self.supportsKeyPress = supportsKeyPress
      self.supportsDirectionalMoveCommands = supportsDirectionalMoveCommands
      self.supportsEscapeCommand = supportsEscapeCommand
      self.supportsKeyboardShortcuts = supportsKeyboardShortcuts
      self.supportsPointerHover = supportsPointerHover
      self.supportsDropDestination = supportsDropDestination
    }

    /// Capabilities supported by the current Apple SwiftUI platform and OS version.
    public static var current: InteractionCapabilities {
      #if os(macOS)
        let keyPress: Bool
        if #available(macOS 14.0, *) {
          keyPress = true
        } else {
          keyPress = false
        }
        let dropDestination: Bool
        if #available(macOS 13.0, *) {
          dropDestination = true
        } else {
          dropDestination = false
        }
        return InteractionCapabilities(
          isDesktop: true,
          supportsKeyPress: keyPress,
          supportsDirectionalMoveCommands: true,
          supportsEscapeCommand: true,
          supportsKeyboardShortcuts: true,
          supportsPointerHover: true,
          supportsDropDestination: dropDestination
        )
      #elseif os(iOS)
        let keyPress: Bool
        if #available(iOS 17.0, *) {
          keyPress = true
        } else {
          keyPress = false
        }
        let dropDestination: Bool
        if #available(iOS 16.0, *) {
          dropDestination = true
        } else {
          dropDestination = false
        }
        return InteractionCapabilities(
          isDesktop: false,
          supportsKeyPress: keyPress,
          supportsDirectionalMoveCommands: keyPress,
          supportsEscapeCommand: keyPress,
          supportsKeyboardShortcuts: true,
          supportsPointerHover: false,
          supportsDropDestination: dropDestination
        )
      #else
        return InteractionCapabilities(
          isDesktop: false,
          supportsKeyPress: false,
          supportsDirectionalMoveCommands: false,
          supportsEscapeCommand: false,
          supportsKeyboardShortcuts: false,
          supportsPointerHover: false,
          supportsDropDestination: false
        )
      #endif
    }
  }

  /// Portable directional navigation command for keyboard-driven controls.
  public enum DirectionalMoveCommand: Hashable, Sendable {
    case up
    case down
    case left
    case right
  }

  extension SwiftUI.View {
    /// Registers a portable directional navigation handler.
    ///
    /// On macOS this delegates to `SwiftUI.View.onMoveCommand(perform:)`.
    /// On iOS 17+ this delegates to `SwiftUI.View.onKeyPress(keys:action:)` for
    /// hardware arrow keys; on earlier iOS versions it is a no-op.
    @ViewBuilder
    public func onDirectionalMoveCommand(
      perform action: @escaping (DirectionalMoveCommand) -> Void
    ) -> some SwiftUI.View {
      #if os(macOS)
        onMoveCommand { direction in
          switch direction {
          case .up: action(.up)
          case .down: action(.down)
          case .left: action(.left)
          case .right: action(.right)
          @unknown default: break
          }
        }
      #elseif os(iOS)
        if #available(iOS 17.0, *) {
          onKeyPress(keys: [.upArrow, .downArrow, .leftArrow, .rightArrow]) { press in
            switch press.key {
            case .upArrow:
              action(.up)
              return .handled
            case .downArrow:
              action(.down)
              return .handled
            case .leftArrow:
              action(.left)
              return .handled
            case .rightArrow:
              action(.right)
              return .handled
            default:
              return .ignored
            }
          }
        } else {
          self
        }
      #else
        self
      #endif
    }

    /// Registers a portable Escape/cancel command handler.
    ///
    /// On macOS this delegates to `SwiftUI.View.onExitCommand(perform:)`.
    /// On iOS 17+ this delegates to `SwiftUI.View.onKeyPress(_:action:)` for
    /// hardware Escape; on earlier iOS versions it is a no-op.
    @ViewBuilder
    public func onEscapeCommand(
      perform action: @escaping () -> Void
    ) -> some SwiftUI.View {
      #if os(macOS)
        onExitCommand(perform: action)
      #elseif os(iOS)
        if #available(iOS 17.0, *) {
          onKeyPress(.escape) {
            action()
            return .handled
          }
        } else {
          self
        }
      #else
        self
      #endif
    }
  }
#endif
