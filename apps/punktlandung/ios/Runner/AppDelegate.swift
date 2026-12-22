import Flutter
import UIKit
import StoreKit
import Network

@main
@objc class AppDelegate: FlutterAppDelegate, FlutterImplicitEngineDelegate {
  private var monetization: JuxiloMonetizationBridge?

  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }

  func didInitializeImplicitFlutterEngine(_ engineBridge: FlutterImplicitEngineBridge) {
    GeneratedPluginRegistrant.register(with: engineBridge.pluginRegistry)
    monetization = JuxiloMonetizationBridge(
      messenger: engineBridge.applicationRegistrar.messenger()
    )
  }
}

// StoreKit 2 is available on the app's minimum iOS version (15).
// No additional CocoaPods dependencies are needed.
private final class JuxiloMonetizationBridge {
  private static let productID = "de.juxilo.punktlandung.removeads"
  private let channel: FlutterMethodChannel
  private let network = NWPathMonitor()
  private var online = false
  private var updates: Task<Void, Never>?

  init(messenger: FlutterBinaryMessenger) {
    channel = FlutterMethodChannel(
      name: "de.juxilo.punktlandung/monetization", binaryMessenger: messenger
    )
    channel.setMethodCallHandler { [weak self] call, result in
      guard let self = self else {
        result(FlutterError(code: "UNAVAILABLE", message: nil, details: nil))
        return
      }
      Task { @MainActor in
        await self.handle(call, result: result)
      }
    }
    network.pathUpdateHandler = { [weak self] path in
      DispatchQueue.main.async {
        guard let self = self else { return }
        self.online = path.status == .satisfied
        self.channel.invokeMethod("networkChanged", arguments: self.online)
      }
    }
    network.start(queue: DispatchQueue(label: "de.juxilo.punktlandung.network"))
    updates = Task { @MainActor [weak self] in
      for await update in StoreKit.Transaction.updates {
        guard let self = self else { return }
        if case .verified(let transaction) = update,
           transaction.productID == Self.productID {
          let owned = await self.isOwned()
          self.channel.invokeMethod("entitlementChanged", arguments: owned)
          await transaction.finish()
        }
      }
    }
  }

  deinit {
    updates?.cancel()
    network.cancel()
  }

  private func isOwned() async -> Bool {
    for await item in StoreKit.Transaction.currentEntitlements {
      if case .verified(let transaction) = item,
         transaction.productID == Self.productID,
         transaction.revocationDate == nil {
        return true
      }
    }
    return false
  }

  private func product() async throws -> Product? {
    try await Product.products(for: [Self.productID]).first {
      $0.id == Self.productID && $0.type == .nonConsumable
    }
  }

  @MainActor
  private func handle(_ call: FlutterMethodCall, result: @escaping FlutterResult) async {
    do {
      switch call.method {
      case "appVersion":
        var info: [String: String] = [:]
        if let version = Bundle.main.object(forInfoDictionaryKey: "CFBundleShortVersionString") as? String {
          info["version"] = version
        }
        if let build = Bundle.main.object(forInfoDictionaryKey: "CFBundleVersion") as? String {
          info["build"] = build
        }
        result(info)
      case "configuration":
        let appID = Bundle.main.object(forInfoDictionaryKey: "GADApplicationIdentifier") as? String ?? ""
        result([
          "adsConfigured": appID.hasPrefix("ca-app-pub-") &&
            appID.contains("~") &&
            !appID.hasPrefix("ca-app-pub-3940256099942544~"),
          "productionBannerId": Bundle.main.object(forInfoDictionaryKey: "JuxiloProductionBannerID") as? String ?? "",
          "online": online
        ])
      case "isOwned":
        result(await isOwned())
      case "price":
        let item = try await product()
        result(item?.displayPrice)
      case "buy":
        if await isOwned() {
          result("owned")
          return
        }
        guard let item = try await product() else {
          result("unavailable")
          return
        }
        switch try await item.purchase() {
        case .success(let verification):
          guard case .verified(let transaction) = verification,
                transaction.productID == Self.productID,
                transaction.revocationDate == nil else {
            result("unverified")
            return
          }
          channel.invokeMethod("entitlementChanged", arguments: true)
          await transaction.finish()
          result("owned")
        case .pending:
          result("pending")
        case .userCancelled:
          result("cancelled")
        @unknown default:
          result("unavailable")
        }
      case "restore":
        try await AppStore.sync()
        let owned = await isOwned()
        channel.invokeMethod("entitlementChanged", arguments: owned)
        result(owned ? "owned" : "notOwned")
      default:
        result(FlutterMethodNotImplemented)
      }
    } catch {
      result(FlutterError(code: "STORE_ERROR", message: error.localizedDescription, details: nil))
    }
  }
}
