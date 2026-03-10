import UIKit
import Flutter

@main
@objc class AppDelegate: FlutterAppDelegate {

  private var secureScreenChannel: FlutterMethodChannel?

  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {

    // 🔹 Keep Flutter default registration
    GeneratedPluginRegistrant.register(with: self)

    // 🔐 Setup MethodChannel for screenshot detection
    if let controller = window?.rootViewController as? FlutterViewController {
      secureScreenChannel = FlutterMethodChannel(
        name: "secure_screen",
        binaryMessenger: controller.binaryMessenger
      )

      secureScreenChannel?.setMethodCallHandler { [weak self] call, result in
        switch call.method {
        case "startListening":
          NotificationCenter.default.addObserver(
            self as Any,
            selector: #selector(self?.screenshotTaken),
            name: UIApplication.userDidTakeScreenshotNotification,
            object: nil
          )
          result(nil)

        case "stopListening":
          NotificationCenter.default.removeObserver(
            self as Any,
            name: UIApplication.userDidTakeScreenshotNotification,
            object: nil
          )
          result(nil)

        default:
          result(FlutterMethodNotImplemented)
        }
      }
    }

    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }

  // 📸 Screenshot callback
  @objc private func screenshotTaken() {
    secureScreenChannel?.invokeMethod("screenshotTaken", arguments: nil)
  }
}
