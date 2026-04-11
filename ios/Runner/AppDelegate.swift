import Flutter
import UIKit
import flutter_local_notifications 
import GoogleMaps
import Firebase

@main
@objc class AppDelegate: FlutterAppDelegate {
    
    override func application(
        _ application: UIApplication,
        didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
    ) -> Bool {
           GMSServices.provideAPIKey("AIzaSyDF2eJmZGwryak5Pj53sVq3L3gO_S2vy88")
        application.registerForRemoteNotifications()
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
    // This manually passes the Apple Token to Firebase
    // This is the "Safety Net" that prevents the 'null' token error.
    override func application(_ application: UIApplication, didRegisterForRemoteNotificationsWithDeviceToken deviceToken: Data) {
        Messaging.messaging().apnsToken = deviceToken
        super.application(application, didRegisterForRemoteNotificationsWithDeviceToken: deviceToken)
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
        
        if let flutterVC = window?.rootViewController as? FlutterViewController {
        }
        
        return true
    }
}
