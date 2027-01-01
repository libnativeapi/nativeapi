import Cocoa
import FlutterMacOS

class MainFlutterWindow: NSWindow {
  static func shouldStartHidden(
    arguments: [String] = Array(CommandLine.arguments.dropFirst())
  ) -> Bool {
    for argument in arguments {
      if argument == "--" {
        break
      }
      if argument == "--start-hidden" {
        return true
      }
    }
    return false
  }

  override func awakeFromNib() {
    let startHidden = Self.shouldStartHidden()
    let flutterViewController = FlutterViewController()
    let windowFrame = self.frame
    self.contentViewController = flutterViewController
    self.setFrame(windowFrame, display: !startHidden)

    RegisterGeneratedPlugins(registry: flutterViewController)

    super.awakeFromNib()

    if startHidden {
      _ = flutterViewController.engine.run(withEntrypoint: nil)
    } else {
      self.makeKeyAndOrderFront(nil)
    }
  }
}
