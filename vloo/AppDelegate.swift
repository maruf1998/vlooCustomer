//
//  AppDelegate.swift
//  vloo
//
//  Created by Maroofff  on 30/11/24.
//

//import UIKit
//import IQKeyboardManagerSwift
//import FirebaseCore
//import FirebaseAuth
//import ObjectMapper
//import GooglePlaces
//import GoogleMaps
//import FirebaseMessaging
//
//var isFromNetworkScene = false
//
//@main
//class AppDelegate: UIResponder, UIApplicationDelegate {
//
//    var window: UIWindow?
//
//    func application(_ application: UIApplication, didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?) -> Bool {
//        // Override point for customization after application launch.
//        
//        GMSServices.provideAPIKey("AIzaSyCiQeJiR_y-RIOTrq67HRfbrtlwse3nlQs");
//        GMSPlacesClient.provideAPIKey("AIzaSyCiQeJiR_y-RIOTrq67HRfbrtlwse3nlQs")
//        
//        FirebaseApp.configure()
//        Messaging.messaging().delegate = self
//        configurePushNotification(application: application)
//        
//        // Force fetch token manually
//          DispatchQueue.main.asyncAfter(deadline: .now() + 3) {
//              Messaging.messaging().token { token, error in
//                  if let error = error {
//                      print("❌ Error fetching FCM token: \(error)")
//                  } else if let token = token {
//                      print("✅ Manual FCM token: \(token)")
//                      UserDefaults.standard.setValue(token, forKey: "fcmToken")
//                  }
//              }
//          }
//                
//        IQKeyboardManager.shared.isEnabled = true
//        IQKeyboardManager.shared.enableAutoToolbar = true
//        
//        ConnectionManager.sharedInstance.observeReachability()
//        
//        if UserDefaults.standard.value(forKey: CONSTANT.USERDEFAULTS.user_info) != nil
//        {
//            let newData = UserDefaults.standard.object(forKey: CONSTANT.USERDEFAULTS.user_info) as? Data
//            var newDict: [AnyHashable: Any]? = nil
//            if let aData = newData {
//                newDict = NSKeyedUnarchiver.unarchiveObject(with: aData) as? [AnyHashable: Any]
//                RegisterModule = Mapper<RegisterModel>().map(JSONObject: newDict)!
//            }
//        }
//        
//        return true
//    }
//    
//    
//    func application(_ application: UIApplication, didRegisterForRemoteNotificationsWithDeviceToken deviceToken: Data) {
//        print("📱 APNs Token: \(deviceToken)")
//        Messaging.messaging().apnsToken = deviceToken
//    }
//    
//    
//    func application(_ application: UIApplication,
//                     didReceiveRemoteNotification userInfo: [AnyHashable : Any],
//                     fetchCompletionHandler completionHandler: @escaping (UIBackgroundFetchResult) -> Void) {
//
//        if Auth.auth().canHandleNotification(userInfo) {
//            completionHandler(.noData)
//            return
//        }
//
//        completionHandler(.newData)
//    }
//    
//    
//    func application(_ app: UIApplication,
//                     open url: URL,
//                     options: [UIApplication.OpenURLOptionsKey : Any] = [:]) -> Bool {
//        if Auth.auth().canHandle(url) {
//            return true
//        }
//        return false
//    }
//
//    
//}
//
//
////MARK: - Push Notification -
//extension AppDelegate {
//    
//    func configurePushNotification(application:UIApplication){
//        if #available(iOS 10.0, *) {
//            // For iOS 10 display notification (sent via APNS)
//            UNUserNotificationCenter.current().delegate = self
//            
//            let authOptions: UNAuthorizationOptions = [.alert, .badge, .sound]
//            UNUserNotificationCenter.current().requestAuthorization(
//                options: authOptions,
//                completionHandler: { _, _ in }
//            )
//        } else {
//            let settings: UIUserNotificationSettings =
//            UIUserNotificationSettings(types: [.alert, .badge, .sound], categories: nil)
//            application.registerUserNotificationSettings(settings)
//        }
//        
//        application.registerForRemoteNotifications()
//        
//    }
//}
//
//// [START ios_10_message_handling]
//@available(iOS 10, *)
//extension AppDelegate: UNUserNotificationCenterDelegate {
//    // Receive displayed notifications for iOS 10 devices.
//    func userNotificationCenter(_ center: UNUserNotificationCenter,
//                                willPresent notification: UNNotification,
//                                withCompletionHandler completionHandler: @escaping (UNNotificationPresentationOptions)
//                                -> Void) {
//        let userInfo = notification.request.content.userInfo
//        
//        // With swizzling disabled you must let Messaging know about the message, for Analytics
//        Messaging.messaging().appDidReceiveMessage(userInfo)
//        
//        // Print full message.
//        print(userInfo)
//        
//        // Change this to your preferred presentation option
//        completionHandler([[.alert, .sound]])
//    }
//    
//    func userNotificationCenter(_ center: UNUserNotificationCenter,
//                                didReceive response: UNNotificationResponse,
//                                withCompletionHandler completionHandler: @escaping () -> Void) {
//        let userInfo = response.notification.request.content.userInfo
//        // With swizzling disabled you must let Messaging know about the message, for Analytics
//        Messaging.messaging().appDidReceiveMessage(userInfo)
//        // Print full message.
//        print(userInfo)
//        
//        completionHandler()
//    }
//}
//
//// [END ios_10_message_handling]
//extension AppDelegate: MessagingDelegate {
//    // [START refresh_token]
//    func messaging(_ messaging: Messaging, didReceiveRegistrationToken fcmToken: String?) {
//        print("Firebase registration token: \(fcmToken ?? "")")
//        if let token = fcmToken {
//            UserDefaults.standard.setValue(token, forKey: "fcmToken")
//        }
//    }
//}



import UIKit
import IQKeyboardManagerSwift
import FirebaseCore
import FirebaseAuth
import ObjectMapper
import GooglePlaces
import GoogleMaps
import FirebaseMessaging
import UserNotifications

var isFromNetworkScene = false

@main
class AppDelegate: UIResponder, UIApplicationDelegate {

    var window: UIWindow?

    func application(_ application: UIApplication,
                     didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?) -> Bool {

        GMSServices.provideAPIKey("AIzaSyCiQeJiR_y-RIOTrq67HRfbrtlwse3nlQs")
        GMSPlacesClient.provideAPIKey("AIzaSyCiQeJiR_y-RIOTrq67HRfbrtlwse3nlQs")

        FirebaseApp.configure()
        Messaging.messaging().delegate = self
        configurePushNotification(application: application)

        // Force fetch FCM token manually
        DispatchQueue.main.asyncAfter(deadline: .now() + 3) {
            Messaging.messaging().token { token, error in
                if let error = error {
                    print("❌ Error fetching FCM token: \(error)")
                } else if let token = token {
                    print("✅ Manual FCM token: \(token)")
                    UserDefaults.standard.setValue(token, forKey: "fcmToken")
                }
            }
        }

        IQKeyboardManager.shared.isEnabled = true
        IQKeyboardManager.shared.enableAutoToolbar = true

        ConnectionManager.sharedInstance.observeReachability()

        if let newData = UserDefaults.standard.object(forKey: CONSTANT.USERDEFAULTS.user_info) as? Data {
            if let newDict = NSKeyedUnarchiver.unarchiveObject(with: newData) as? [AnyHashable: Any] {
                RegisterModule = Mapper<RegisterModel>().map(JSONObject: newDict)!
            }
        }

        return true
    }

    // MARK: - Device Token
    func application(_ application: UIApplication,
                     didRegisterForRemoteNotificationsWithDeviceToken deviceToken: Data) {
        print("📱 APNs Token: \(deviceToken)")
        Messaging.messaging().apnsToken = deviceToken
    }

    // MARK: - Remote Notification (Handles Silent + Normal Push)
    func application(_ application: UIApplication,
                     didReceiveRemoteNotification userInfo: [AnyHashable : Any],
                     fetchCompletionHandler completionHandler: @escaping (UIBackgroundFetchResult) -> Void) {

        // Let Firebase Auth handle auth-related notifications
        if Auth.auth().canHandleNotification(userInfo) {
            completionHandler(.noData)
            return
        }

        print("📩 Push Received: \(userInfo)")

        // ✅ Silent Push Handling (background fetch)
        if let aps = userInfo["aps"] as? [String: Any],
           aps["content-available"] as? Int == 1 {

            print("🔇 Silent Push Triggered")

            if let orderId = userInfo["order_id"] as? String {
                print("🆔 Order ID: \(orderId)")
            }
            if let serviceName = userInfo["service_name"] as? String {
                print("🔧 Service Name: \(serviceName)")
            }
            if let city = userInfo["city"] as? String {
                print("🏙 City: \(city)")
            }

            // 👉 Do your background task here (API call, save DB, etc.)
            Task {
                try await Task.sleep(nanoseconds: 2_000_000_000) /// DELAYING FOR 2 SECONDS FOR DEMO PURPOSE.
                if #available(iOS 16.2, *) {
                    LiveActivityManager.shared.createLiveActivityRequest()
                } else {
                    // Fallback on earlier versions
                }
            }

            completionHandler(.newData)
            return
        }

        // ✅ Normal Push Handling
        completionHandler(.newData)
    }

    // MARK: - URL Handling (Firebase Auth)
    func application(_ app: UIApplication,
                     open url: URL,
                     options: [UIApplication.OpenURLOptionsKey : Any] = [:]) -> Bool {
        if Auth.auth().canHandle(url) {
            return true
        }
        return false
    }
}

// MARK: - Push Notification Setup
extension AppDelegate {
    func configurePushNotification(application:UIApplication){
        if #available(iOS 10.0, *) {
            UNUserNotificationCenter.current().delegate = self
            let authOptions: UNAuthorizationOptions = [.alert, .badge, .sound]
            UNUserNotificationCenter.current().requestAuthorization(
                options: authOptions,
                completionHandler: { _, _ in }
            )
        } else {
            let settings: UIUserNotificationSettings =
                UIUserNotificationSettings(types: [.alert, .badge, .sound], categories: nil)
            application.registerUserNotificationSettings(settings)
        }
        application.registerForRemoteNotifications()
    }
}

// MARK: - iOS 10+ Notification Handling
@available(iOS 10, *)
extension AppDelegate: UNUserNotificationCenterDelegate {
    // Foreground notification
    func userNotificationCenter(_ center: UNUserNotificationCenter,
                                willPresent notification: UNNotification,
                                withCompletionHandler completionHandler: @escaping (UNNotificationPresentationOptions) -> Void) {
        let userInfo = notification.request.content.userInfo
        Messaging.messaging().appDidReceiveMessage(userInfo)
        print("📩 Foreground Push: \(userInfo)")

        completionHandler([[.alert, .sound]])
    }

    // Tapped notification
    func userNotificationCenter(_ center: UNUserNotificationCenter,
                                didReceive response: UNNotificationResponse,
                                withCompletionHandler completionHandler: @escaping () -> Void) {
        let userInfo = response.notification.request.content.userInfo
        Messaging.messaging().appDidReceiveMessage(userInfo)
        print("📩 Push Opened: \(userInfo)")

        completionHandler()
    }
}

// MARK: - Firebase Messaging Delegate
extension AppDelegate: MessagingDelegate {
    func messaging(_ messaging: Messaging, didReceiveRegistrationToken fcmToken: String?) {
        print("🔥 Firebase registration token: \(fcmToken ?? "")")
        if let token = fcmToken {
            UserDefaults.standard.setValue(token, forKey: "fcmToken")
        }
    }
}





