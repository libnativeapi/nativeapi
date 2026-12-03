import Cocoa
import FlutterMacOS

@main
class AppDelegate: FlutterAppDelegate {
  var engine: FlutterEngine?

  override func applicationShouldTerminateAfterLastWindowClosed(_ sender: NSApplication) -> Bool {
    return true
  }

  override func applicationSupportsSecureRestorableState(_ app: NSApplication) -> Bool {
    return true
  }

  override func applicationDidFinishLaunching(_ notification: Notification) {
    let flutterEngine = FlutterEngine(name: "project", project: nil)
    RegisterGeneratedPlugins(registry: flutterEngine)
    flutterEngine.run(withEntrypoint: nil)
    engine = flutterEngine
  }
}
