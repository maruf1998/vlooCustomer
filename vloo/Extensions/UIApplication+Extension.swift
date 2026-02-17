//
//  UIApplication+Extension.swift
//  FirstFaceApp
//
//  Created by Maroofff  on 23/02/24.
//

import UIKit

//extension UIApplication {
//    
//    var statusBarUIView: UIView? {
//        let tag = 44444
////        let keyWin = UIApplication.shared.windows.first
//        
//        if let statusBar = keyWin?.viewWithTag(tag) { // keyWin.viewWithTag(tag) {
//            return statusBar
//        } else {
//            var statusBarView = UIView()
//            if #available(iOS 13.0, *) {
//                statusBarView = UIView(frame: (keyWin?.windowScene?.statusBarManager!.statusBarFrame)!)
//            } else {
//                // Fallback on earlier versions
//                statusBarView = UIView()
//            }
//            statusBarView.tag = tag
//            
//            keyWin?.addSubview(statusBarView)
//            return statusBarView
//        }
//    }
//    
//    //-----------------------------------------------------------
//    
//    class func topViewController(controller: UIViewController? = keyWin?.rootViewController) -> UIViewController? {
//        if let navigationController = controller as? UINavigationController {
//            return topViewController(controller: navigationController.visibleViewController)
//        }
//        if let tabController = controller as? UITabBarController {
//            if let selected = tabController.selectedViewController {
//                return topViewController(controller: selected)
//            }
//        }
//        if let presented = controller?.presentedViewController {
//            return topViewController(controller: presented)
//        }
//        return controller
//    }
//    
//    //-----------------------------------------------------------
//    
//    class var safeArea : UIEdgeInsets {
//        if UIApplication.shared.windows.count > 0{
//            if #available(iOS 11.0, *) {
//                return UIApplication.shared.windows[0].safeAreaInsets
//            } else {
//                return UIEdgeInsets.zero
//                // Fallback on earlier versions
//            }
//        }
//        return UIEdgeInsets.zero
//    }
//}

