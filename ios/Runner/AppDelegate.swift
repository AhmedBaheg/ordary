import Flutter
import UIKit

@main
@objc class AppDelegate: FlutterAppDelegate, FlutterImplicitEngineDelegate {
  private static let channelName = "com.example.ordary/seasonal_icon"
  private static let iconDefault = "default"
  private static let iconHappyNewYear = "happy_new_year"
  private static let iosHappyNewYearIconName = "HappyNewYearIcon"

  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }

  func didInitializeImplicitFlutterEngine(_ engineBridge: FlutterImplicitEngineBridge) {
    GeneratedPluginRegistrant.register(with: engineBridge.pluginRegistry)
    let channel = FlutterMethodChannel(
      name: Self.channelName,
      binaryMessenger: engineBridge.applicationRegistrar.messenger()
    )
    channel.setMethodCallHandler { [weak self] call, result in
      self?.handleIconMethodCall(call: call, result: result)
    }
  }

  private func handleIconMethodCall(call: FlutterMethodCall, result: @escaping FlutterResult) {
    switch call.method {
    case "getCurrentIcon":
      let active = UIApplication.shared.alternateIconName
      result(active == Self.iosHappyNewYearIconName ? Self.iconHappyNewYear : Self.iconDefault)
    case "setAppIcon":
      let args = call.arguments as? [String: Any]
      let rawKey = args?["icon"] as? String ?? Self.iconDefault
      applyAppIcon(iconKey: rawKey, result: result)
    default:
      result(FlutterMethodNotImplemented)
    }
  }

  private func applyAppIcon(iconKey: String, result: @escaping FlutterResult) {
    DispatchQueue.main.async {
      guard UIApplication.shared.supportsAlternateIcons else {
        result(false)
        return
      }
      let targetName: String? =
        (iconKey == Self.iconHappyNewYear) ? Self.iosHappyNewYearIconName : nil
      if UIApplication.shared.alternateIconName == targetName {
        result(false)
        return
      }
      UIApplication.shared.setAlternateIconName(targetName) { error in
        if let error = error {
          result(
            FlutterError(
              code: "ICON_SWITCH_FAILED",
              message: error.localizedDescription,
              details: nil
            )
          )
        } else {
          result(true)
        }
      }
    }
  }
}
