import Flutter
import UIKit
import UserNotifications

@main
@objc class AppDelegate: FlutterAppDelegate {
  /// Covers the app while a capture is in progress (Prevent Screenshot, DP-007).
  private var privacyCover: UIView?
  private var screenProtectChannel: FlutterMethodChannel?

  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    GeneratedPluginRegistrant.register(with: self)

    // Prevent Screenshot (DP-007). iOS has no API to block a screen capture, so
    // this reports attempts to Dart (for the CMS warning), hides the content
    // while a recording is running, and blanks the app-switcher snapshot.
    if let controller = window?.rootViewController as? FlutterViewController {
      let channel = FlutterMethodChannel(
        name: "q_screen_protect",
        binaryMessenger: controller.binaryMessenger)
      screenProtectChannel = channel
      channel.setMethodCallHandler { [weak self] call, result in
        switch call.method {
        case "on":
          self?.startScreenProtection()
          result(true)
        case "off":
          self?.stopScreenProtection()
          result(true)
        case "isRecording":
          result(UIScreen.main.isCaptured)
        default:
          result(FlutterMethodNotImplemented)
        }
      }
    }

    // Local Notification (DP-010): let flutter_local_notifications present


    // notifications in the foreground and deliver taps to Dart.


    if #available(iOS 10.0, *) {


      UNUserNotificationCenter.current().delegate = self as? UNUserNotificationCenterDelegate


    }


    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }

  private func startScreenProtection() {
    let center = NotificationCenter.default
    center.addObserver(
      self, selector: #selector(onScreenshotTaken),
      name: UIApplication.userDidTakeScreenshotNotification, object: nil)
    center.addObserver(
      self, selector: #selector(onCaptureChanged),
      name: UIScreen.capturedDidChangeNotification, object: nil)
    center.addObserver(
      self, selector: #selector(onWillResignActive),
      name: UIApplication.willResignActiveNotification, object: nil)
    center.addObserver(
      self, selector: #selector(onDidBecomeActive),
      name: UIApplication.didBecomeActiveNotification, object: nil)
    // A recording already running when protection starts fires no event.
    onCaptureChanged()
  }

  private func stopScreenProtection() {
    NotificationCenter.default.removeObserver(self)
    hideCover()
  }

  @objc private func onScreenshotTaken() {
    screenProtectChannel?.invokeMethod("onScreenshot", arguments: nil)
  }

  @objc private func onCaptureChanged() {
    let capturing = UIScreen.main.isCaptured
    // Recording cannot be blocked, but the content can be withheld from it.
    capturing ? showCover() : hideCover()
    screenProtectChannel?.invokeMethod("onScreenRecord", arguments: capturing)
  }

  @objc private func onWillResignActive() { showCover() }

  @objc private func onDidBecomeActive() {
    if !UIScreen.main.isCaptured { hideCover() }
  }

  private func showCover() {
    guard privacyCover == nil, let window = window else { return }
    let cover = UIView(frame: window.bounds)
    cover.backgroundColor = .black
    cover.autoresizingMask = [.flexibleWidth, .flexibleHeight]
    window.addSubview(cover)
    privacyCover = cover
  }

  private func hideCover() {
    privacyCover?.removeFromSuperview()
    privacyCover = nil
  }
}
