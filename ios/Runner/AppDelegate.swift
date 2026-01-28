import Flutter
import UIKit
import flutter_local_notifications 
import GoogleMaps

@main
@objc class AppDelegate: FlutterAppDelegate {
    
    override func application(
        _ application: UIApplication,
        didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
    ) -> Bool {
        GMSServices.provideAPIKey("4408c22f-8c5d-4800-a946-b741ddf7fee0")
        
        // Register the plugin
        FlutterLocalNotificationsPlugin.setPluginRegistrantCallback { registry in
            GeneratedPluginRegistrant.register(with: registry)
        }
        GeneratedPluginRegistrant.register(with: self)

        // Set the notification center delegate
        if #available(iOS 10.0, *) {
            UNUserNotificationCenter.current().delegate = self
        }
        
        return super.application(application, didFinishLaunchingWithOptions: launchOptions)
    }

    // Handle notifications when the app is in the foreground
    @available(iOS 10.0, *)
    override func userNotificationCenter(
        _ center: UNUserNotificationCenter,
        willPresent notification: UNNotification,
        withCompletionHandler completionHandler: @escaping (UNNotificationPresentationOptions) -> Void
    ) {
        completionHandler([.alert, .badge, .sound])
    }

    // ✅ Handle URL schemes (deep links)
    override func application(_ app: UIApplication, open url: URL,
                              options: [UIApplication.OpenURLOptionsKey : Any] = [:]) -> Bool {
        print("Deep link received: \(url.absoluteString)")
        
        // Let Flutter plugins handle the URL
        if let flutterVC = window?.rootViewController as? FlutterViewController {
            // UniLinks or AppLinks plugin will catch it automatically
            // Nothing else needed here
        }
        
        return true
    }
}
