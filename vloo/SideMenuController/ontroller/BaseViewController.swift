//
//  BaseViewController.swift
//  First Face
//
//  Created by Anas Parekh on 30/08/24.
//  Copyright © 2024 StarkTechnolabs. All rights reserved.
//

import UIKit
import Foundation
//import Alamofire
import ObjectMapper
import Toast_Swift

protocol menuPopupDelegate {
    func finishPassing(indexPath: NSInteger, vc:UIViewController)
}

class BaseViewController: UIViewController,menuPopupDelegate,SlideMenuDelegate {
    
    @IBOutlet weak var bgImg: UIImageView!
    @IBOutlet weak var imgSideMenu: UIImageView!
    @IBOutlet weak var btnSideMenu: UIButton!
    
    var removedViewControllers: [UIViewController] = []
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        // Adding an observer to listen for notifications
//        NotificationCenter.default.addObserver(self, selector: #selector(handleNotification(_:)), name: nil, object: nil)
    }
    
//    deinit {
//        NotificationCenter.default.removeObserver(self, name: NSNotification.Name("YourNotificationName"), object: nil)
//    }

    @objc func handleNotification(_ notification: Notification) {
        // Handle the notification
//        print("Notification received")
//        self.APIGetNotificationIconStatus { completion in
//            if completion {
//                self.imgSideMenu.image = (!self.NotificationIconModule.is_invitation_notification && !self.NotificationIconModule.is_notification) ? UIImage(named: "menu") : UIImage(named: "menu_notify")
//            }
//        }
    }

    // Helper function to check if the tab is already added
    func isTabAlreadyAdded(tag: Int) -> Bool {
        return self.tabBarController?.viewControllers?.contains(where: { $0.tabBarItem.tag == tag }) ?? false
    }

    // Helper function to add the tab back
    func addTabBack(tag: Int) {
        if let removedVC = removedViewControllers.first(where: { $0.tabBarItem.tag == tag }) {
            self.tabBarController?.viewControllers?.append(removedVC)
            // Optionally sort tabs by tag or any other logic to maintain order
            self.tabBarController?.viewControllers?.sort(by: { $0.tabBarItem.tag < $1.tabBarItem.tag })
            // Remove it from the removedViewControllers array after adding it back
            removedViewControllers.removeAll(where: { $0.tabBarItem.tag == tag })
        }
    }

    
    func setNotificationObserver(_ selector: Selector) {
        // Observe when get new notification
        NotificationCenter.default.addObserver(self, selector: selector, name: Notification.Name("NotificationIdentifier"), object: nil)
    }
    
    func removeNotificationObserver() {
        NotificationCenter.default.removeObserver(self, name: Notification.Name("NotificationIdentifier"), object: nil)
    }
    
    func finishPassing(indexPath: NSInteger, vc: UIViewController) {
        vc.dismiss(animated: false, completion: nil)
    }
    
    override func didReceiveMemoryWarning() {
        super.didReceiveMemoryWarning()
        // Dispose of any resources that can be recreated.
    }
    
    func showalert (title: String,message : String)
    {
        let alert = UIAlertController(title: title, message: message, preferredStyle: UIAlertController.Style.alert)
        alert.addAction(UIAlertAction(title: "OK".localized, style: UIAlertAction.Style.default, handler: { (action: UIAlertAction!) in
            print("Handle Ok logic here")
        }))
        self.present(alert, animated: true, completion: nil)
    }
    
    func showAlertWithBack (title: String,message : String)
    {
        let alert = UIAlertController(title: title, message: message, preferredStyle: UIAlertController.Style.alert)
        alert.addAction(UIAlertAction(title: "OK".localized, style: UIAlertAction.Style.default, handler: { (action: UIAlertAction!) in
            self.navigationController?.popViewController(animated: true)
            print("Handle Ok logic here")
        }))
        self.present(alert, animated: true, completion: nil)
    }
    
    func slideMenuItemSelectedAtIndex(_ index: Int32, title: String) {
        
        let topViewController : UIViewController = self.navigationController!.topViewController!
        print("View Controller is : \(topViewController) \n", terminator: "")
        
        if title == "Wallet".localized {
            self.moveToVC(WalletVC.instantiate(fromAppStoryboard: .side_menu))
        } else if title == "Contact Us".localized {
            self.moveToVC(ContactUsVC.instantiate(fromAppStoryboard: .side_menu))
        } else if title == "Help".localized {
            self.moveToVC(HelpVC.instantiate(fromAppStoryboard: .side_menu))
        } else if title == "Privacy and Conditions".localized {
            self.moveToVC(PrivacyPolicyVC.instantiate(fromAppStoryboard: .side_menu))
        } else if title == "Sign Out".localized {
            self.moveToVC(LoginVC.instantiate(fromAppStoryboard: .auth))
            defaults.removeObject(forKey: CONSTANT.USERDEFAULTS.user_info)
        } else if title == "My Orders".localized {
            self.moveToVC(OrderHistoryVC.instantiate(fromAppStoryboard: .side_menu))
        }
    }
    
    func addSlideMenuButton(btnShowMenu: UIButton){
        //   let btnShowMenu = UIButton(type: UIButtonType.system)
        //  btnShowMenu.setImage(self.defaultMenuImage(), for: UIControlState())
        // btnShowMenu.frame = CGRect(x: 0, y: 0, width: 30, height: 30)
        btnShowMenu.addTarget(self, action: #selector(BaseViewController.onSlideMenuButtonPressed(_:)), for: UIControl.Event.touchUpInside)
        // let customBarItem = UIBarButtonItem(customView: btnShowMenu)
        //self.navigationItem.leftBarButtonItem = customBarItem;
    }
    
    func defaultMenuImage() -> UIImage {
        var defaultMenuImage = UIImage()
        
        UIGraphicsBeginImageContextWithOptions(CGSize(width: 30, height: 22), false, 0.0)
        
        UIColor.black.setFill()
        UIBezierPath(rect: CGRect(x: 0, y: 3, width: 30, height: 1)).fill()
        UIBezierPath(rect: CGRect(x: 0, y: 10, width: 30, height: 1)).fill()
        UIBezierPath(rect: CGRect(x: 0, y: 17, width: 30, height: 1)).fill()
        
        UIColor.white.setFill()
        UIBezierPath(rect: CGRect(x: 0, y: 4, width: 30, height: 1)).fill()
        UIBezierPath(rect: CGRect(x: 0, y: 11,  width: 30, height: 1)).fill()
        UIBezierPath(rect: CGRect(x: 0, y: 18, width: 30, height: 1)).fill()
        
        defaultMenuImage = UIGraphicsGetImageFromCurrentImageContext()!
        
        UIGraphicsEndImageContext()
        //   let image = UIImage(named:"menu")
        //  return UIImage.init(named: "menu")!
        return defaultMenuImage;
    }
    
    @objc func onSlideMenuButtonPressed(_ sender : UIButton){
        if (sender.tag == 10)
        {
            // To Hide Menu If it already there
            self.slideMenuItemSelectedAtIndex(-1,title: "");
            
            sender.tag = 0;
            
            let viewMenuBack : UIView = view.subviews.last!
            
            UIView.animate(withDuration: 0.3, animations: { () -> Void in
                var frameMenu : CGRect = viewMenuBack.frame
                frameMenu.origin.x = -1 * UIScreen.main.bounds.size.width
                viewMenuBack.frame = frameMenu
                viewMenuBack.layoutIfNeeded()
                viewMenuBack.backgroundColor = UIColor.clear
            }, completion: { (finished) -> Void in
                viewMenuBack.removeFromSuperview()
            })
            
            return
        }
        
        sender.isEnabled = false
        sender.tag = 10
        
        //MARK: - Check if the current view controller is part of a tab bar controller
        if let tabBarController = self.tabBarController {
            // This means the button is part of a view controller within a tab bar controller
            
            // Option 1: Hide the tab bar when the side menu is opened (when navigating to another view)
            self.hidesBottomBarWhenPushed = true
            
            // Option 2: Temporarily hide the tab bar (to make it disappear while the side menu is visible)
            tabBarController.tabBar.isHidden = true
        }
        
        let menuVC = MenuViewController.instantiate(fromAppStoryboard: .side_menu)
        menuVC.btnMenu = sender
        menuVC.delegate = self
        self.view.addSubview(menuVC.view)
        self.addChild(menuVC)
        menuVC.view.layoutIfNeeded()
        
        
        menuVC.view.frame=CGRect(x: 0 - UIScreen.main.bounds.size.width, y: 0, width: UIScreen.main.bounds.size.width, height: UIScreen.main.bounds.size.height);
        
        UIView.animate(withDuration: 0.3, animations: { () -> Void in
            menuVC.view.frame=CGRect(x: 0, y: 0, width: UIScreen.main.bounds.size.width, height: UIScreen.main.bounds.size.height);
            sender.isEnabled = true
        }, completion:nil)
    }
    
    func ShowBiometricsPopup(vc: UIViewController) {
        self.showAlert("Enable Face/Touch ID", message: "Enable biometric authentication for a faster, more secure login experience. You can update this preference anytime in the settings menu.", buttonType: .EnableCancel, completion: { completion in
            if completion {
//                defaults.set(true, forKey: CONSTANT.USERDEFAULTS.is_app_lock_enabled)
                vc.dismiss(animated: true)
            }
        })
    }
}
