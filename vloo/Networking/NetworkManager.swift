//
//  NetworkManager.swift
//  FirstFaceApp
//
//  Created by Maroofff  on 13/09/24.
//

import UIKit
import Alamofire

//class NetworkManager {
//    static let shared = NetworkManager()
//    
//    // Array to store ongoing requests
//    var ongoingRequests: [Request] = []
//    
//    private init() {
//        // Observe when the app enters the background
//        NotificationCenter.default.addObserver(self, selector: #selector(appDidEnterBackground), name: UIApplication.didEnterBackgroundNotification, object: nil)
//        
//        // Observe when the app enters the foreground
//        NotificationCenter.default.addObserver(self, selector: #selector(appWillEnterForeground), name: UIApplication.willEnterForegroundNotification, object: nil)
//    }
//    
//    // Function to start a network request
//    func startRequest(url: String,method: HTTPMethod) {
//        let request = AF.request(url,method: method)
//        // Store the request in the ongoingRequests array
//        ongoingRequests.append(request)
//        
//        // Start the request
//        request.response { response in
//            // Handle response here
//            print("Response received")
//            
//            // Remove the request from the ongoingRequests array once it's completed
//            if let index = self.ongoingRequests.firstIndex(where: { $0.id == request.id }) {
//                self.ongoingRequests.remove(at: index)
//            }
//        }
//    }
//    
//    // Function to cancel all ongoing requests
//    func cancelAllRequests() {
//        for request in ongoingRequests {
//            request.cancel()
//        }
//        ongoingRequests.removeAll() // Clear the array
//    }
//    
//    @objc private func appDidEnterBackground() {
//        print("App entered background. Cancelling all network requests.")
//        cancelAllRequests()
//    }
//    
//    @objc private func appWillEnterForeground() {
//        print("App will enter foreground.")
//        // If needed, you can restart or resume network requests here
//    }
//}


//MARK: NETWORK ------------->
class NetworkManager {
    
    //shared instance
    static let shared = NetworkManager()
    let appDelegate = UIApplication.shared.delegate as! AppDelegate
    let reachabilityManager = Alamofire.NetworkReachabilityManager(host: "www.google.com")
    
    func startNetworkReachabilityObserver() {
        
        self.reachabilityManager?.startListening { status in
            switch status {
                
            case .notReachable:
                print("The network is not reachable")
                
            case .unknown :
                print("The network is not reachable")
                
            case .reachable(.ethernetOrWiFi):
                print("")
                
            case .reachable(.cellular):
                print("")
            }
        }
    }
}

class ConnectionManager {
    
    static let sharedInstance = ConnectionManager()
    private var reachability : Reachability!
    
    func observeReachability(){
        NotificationCenter.default.addObserver(self, selector:#selector(self.reachabilityChanged), name: NSNotification.Name.reachabilityChanged, object: nil)
        do {
            try self.reachability = Reachability()
            try self.reachability.startNotifier()
        }
        catch(let error) {
            print("Error occured while starting reachability notifications : \(error.localizedDescription)")
        }
    }
    
    @objc func reachabilityChanged(note: Notification) {
        guard let currentReachability = note.object as? Reachability else { return }

        let appDelegate = UIApplication.shared.delegate as! AppDelegate
        guard let window = appDelegate.window,
              let rootVC = window.rootViewController else {
            return
        }

        let currentVC = getTopViewController(from: rootVC)

        switch currentReachability.connection {
        case .cellular, .wifi:
            print("Network available via \(currentReachability.connection == .cellular ? "Cellular Data" : "WiFi").")
            isFromNetworkScene = true
            currentVC.dismiss(animated: true, completion: nil)

        case .none:
            print("Network is not available.")
            presentNoInternetVC(on: currentVC, storyboardName: "Auth")

        case .unavailable:
            print("Network is unavailable.")
            presentNoInternetVC(on: currentVC, storyboardName: "Auth")
        }
    }

    // MARK: - Helper Methods
    private func getTopViewController(from rootViewController: UIViewController) -> UIViewController {
        var topVC = rootViewController
        while let presented = topVC.presentedViewController {
            topVC = presented
        }
        return topVC
    }

    private func presentNoInternetVC(on viewController: UIViewController, storyboardName: String) {
        let storyboard = UIStoryboard(name: storyboardName, bundle: nil)
        guard let noInternetVC = storyboard.instantiateViewController(withIdentifier: "NoInternetVC") as? NoInternetVC else {
            return
        }
        noInternetVC.modalPresentationStyle = .fullScreen
        viewController.present(noInternetVC, animated: true, completion: nil)
        NetworkManager.shared.startNetworkReachabilityObserver()
    }

    
}
