import Cocoa
import CoreServices
import FlutterMacOS

public class DeeplinkXMacosPlugin: NSObject, FlutterPlugin {
  public static func register(with registrar: FlutterPluginRegistrar) {
    let channel = FlutterMethodChannel(
      name: "deeplink_x_macos", binaryMessenger: registrar.messenger)
    let instance = DeeplinkXMacosPlugin()
    registrar.addMethodCallDelegate(instance, channel: channel)
  }

  public func handle(_ call: FlutterMethodCall, result: @escaping FlutterResult) {
    switch call.method {
    case "isBundleIDAvailable":
      guard let arguments = call.arguments as? [String: Any],
        let bundleID = arguments["bundleID"] as? String
      else {
        result(
          FlutterError(
            code: "INVALID_ARGUMENTS", message: "Missing or invalid bundleID parameter",
            details: nil)
        )
        return
      }
      result(checkBundleIDAvailability(bundleID: bundleID))
    case "openApplication", "openMail":
      guard let arguments = call.arguments as? [String: Any],
        let id = arguments["id"] as? String,
        ["com.microsoft.Outlook", "ch.protonmail.desktop"].contains(id),
        let app = NSWorkspace.shared.urlForApplication(withBundleIdentifier: id)
      else {
        result(false)
        return
      }
      let config = NSWorkspace.OpenConfiguration()
      let complete: (NSRunningApplication?, Error?) -> Void = { running, error in
        DispatchQueue.main.async { result(running != nil && error == nil) }
      }
      if call.method == "openApplication" {
        NSWorkspace.shared.openApplication(at: app, configuration: config, completionHandler: complete)
        return
      }
      guard let string = arguments["uri"] as? String,
        let uri = URL(string: string), uri.scheme == "mailto", uri.host == nil,
        uri.fragment == nil
      else {
        result(false)
        return
      }
      NSWorkspace.shared.open([uri], withApplicationAt: app, configuration: config,
                              completionHandler: complete)
    default:
      result(FlutterMethodNotImplemented)
    }
  }

  private func checkBundleIDAvailability(bundleID: String) -> Bool {
    return NSWorkspace.shared.urlForApplication(withBundleIdentifier: bundleID) != nil
  }
}
