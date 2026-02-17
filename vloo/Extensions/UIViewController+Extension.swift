//
//  UIViewController+Extension.swift
//  FirstFaceApp
//
//  Created by Maroofff  on 23/02/24.
//

import UIKit
import AVKit
import Foundation

extension UIViewController {

    var statusBarHeight: CGFloat {
        return UIApplication.shared.isStatusBarHidden ? CGFloat(0) : UIApplication.shared.statusBarFrame.height
    }
    var topDistanceForPotrait: CGFloat {
        let barHeight: CGFloat = 44//self.navigationController?.navigationBar.height ?? 0
        return barHeight + statusBarHeight
    }
 
    //-----------------------------------------------------------

    func addLeftImgView() {
        let titleImg = UIImageView(frame: CGRect(x: 0, y: 0, width: view.frame.width - 100, height: view.frame.height))
        titleImg.contentMode = .left
        titleImg.image = UIImage(named: "oppsHeaderLogo")
        navigationItem.titleView = titleImg
    }

    //-----------------------------------------------------------
    
    func setNavigationBarHidden(shouldHide: Bool) {
        if shouldHide {
            self.navigationController?.setNavigationBarHidden(true, animated: false)
        } else {
            self.navigationController?.setNavigationBarHidden(false, animated: false)
        }
    }
    
    //------------------------------------------------------
    
//    func setStatusBarThemeColor() {
//        UIApplication.shared.statusBarUIView?.backgroundColor = UIColor.white
//    }
//
//    //------------------------------------------------------
//
//    func setStatusbarClearColor() {
//        UIApplication.shared.statusBarUIView?.backgroundColor = UIColor.clear
//    }
    
    //------------------------------------------------------
    
    func showAlert(_ strTitle: String = CONSTANT.STRING.AppName, message: String , buttonType : CONSTANT.AlertButtonType = .OnlyOk, completion: ((_ respon: Bool) -> Void)? = nil) {
        
        let alert     : UIAlertController   = UIAlertController(title: strTitle as String, message: message as String, preferredStyle: .alert)
        alert.message                       = message as String
        alert.title                         = strTitle as String
        let action_Yes                      = UIAlertAction(title: CONSTANT.STRING.Yes, style: .default) { (UIAlertAction) in
            if let _ = completion { completion!(true)    }
        }
        let action_No                       = UIAlertAction(title: CONSTANT.STRING.No, style: .default) { (UIAlertAction) in
            if let _ = completion { completion!(false)   }
        }
        let action_OK                       = UIAlertAction(title: CONSTANT.STRING.Ok, style: .default) { (UIAlertAction) in
            if let _ = completion { completion!(true)    }
        }
        let action_Cancel                   = UIAlertAction(title: CONSTANT.STRING.Cancel, style: .cancel) { (UIAlertAction) in
            if let _ = completion { completion!(false)   }
        }
        
        let action_Confirm                  = UIAlertAction(title: CONSTANT.STRING.Confirm, style: .default) { (UIAlertAction) in
            if let _ = completion { completion!(true)    }
        }
        
        let action_Enable                  = UIAlertAction(title: CONSTANT.STRING.Enable, style: .default) { (UIAlertAction) in
            if let _ = completion { completion!(true)    }
        }
        
        switch buttonType {
            case .OnlyOk:
                alert.addAction(action_OK)
                
            case .YesNo:
                alert.addAction(action_Yes)
                alert.addAction(action_No)
                
            case .OkCancel:
                alert.addAction(action_OK)
                alert.addAction(action_Cancel)
            case .ConfirmCancel:
                alert.addAction(action_Cancel)
                alert.addAction(action_Confirm)
            case .EnableCancel:
                alert.addAction(action_Cancel)
                alert.addAction(action_Enable)
        }
        
        self.present(alert, animated: true, completion: nil)
    }
    
    //-----------------------------------------------------------
    
//    func imgPickerOpen(this: UIViewController,imagePicker: UIImagePickerController, sourceControl:
//        UIView){
//        this.view.endEditing(true)
//        imagePicker.allowsEditing = false
//        let actionSheet = UIAlertController(title: nil, message: nil, preferredStyle: .actionSheet)
//        
//        actionSheet.addAction(UIAlertAction(title: "Camera", style: .default, handler: { (UIAlertAction) in
//            
//            if TARGET_OS_SIMULATOR == 1{
//                if UIImagePickerController.isSourceTypeAvailable(.photoLibrary) {
//                    imagePicker.sourceType = .photoLibrary
//                    OperationQueue.main.addOperation({() -> Void in
//                        this.present(imagePicker, animated: true, completion: nil)
//                    })
//                }
//                //return
//            }else{
//                if UIImagePickerController.isSourceTypeAvailable(.camera) {
//                    imagePicker.sourceType = .camera
//                    OperationQueue.main.addOperation({() -> Void in
//                        this.present(imagePicker, animated: true, completion: nil)
//                    })
//                }
//            }
//        }))
//        
//        actionSheet.addAction(UIAlertAction(title: "Gallery", style: .default, handler: { (UIAlertAction) in
//            if UIImagePickerController.isSourceTypeAvailable(.photoLibrary) {
//                imagePicker.sourceType = .photoLibrary
//                OperationQueue.main.addOperation({() -> Void in
//                    this.present(imagePicker, animated: true, completion: nil)
//                })
//            }
//            else {
//                // GFunction.sharedInstance.alert("Gallery is not available")
//            }
//        }))
//        
//        actionSheet.addAction(UIAlertAction(title: "CANCEL", style: .cancel, handler: { (UIAlertAction) in
//            
//        }))
//        this.present(actionSheet, animated: true, completion: nil)
//    }
    
    //-----------------------------------------------------------
    
    func openImagePicker(imagePicker: UIImagePickerController) {
        self.view.endEditing(true)
        imagePicker.allowsEditing = false
        imagePicker.isToolbarHidden = false
        let actionSheet = UIAlertController(title: nil, message: nil, preferredStyle: .actionSheet)
        actionSheet.addAction(UIAlertAction(title: "Camera", style: .default, handler: { (UIAlertAction) in
            if UIImagePickerController.isSourceTypeAvailable(.camera) {
                DispatchQueue.main.async {
                    imagePicker.sourceType = .camera
                    self.present(imagePicker, animated: true, completion: nil)
                }
            } else {
                self.showAlert(message: "Camera not found")
            }
            
        }))
        
        actionSheet.addAction(UIAlertAction(title: "Gallery", style: .default, handler: { (UIAlertAction) in
            if UIImagePickerController.isSourceTypeAvailable(.photoLibrary) {
                imagePicker.sourceType = .photoLibrary
                self.present(imagePicker, animated: true, completion: nil)
            }
        }))
        
        actionSheet.addAction(UIAlertAction(title: "Cancel", style: .cancel, handler: { (UIAlertAction) in
            
        }))
        self.present(actionSheet, animated: true, completion: nil)
    }
    
    //-----------------------------------------------------------
    
    class var storyboardID: String {
        return "\(self)"
    }
    
    static func instantiate(fromAppStoryboard appStoryboard: AppStoryboard) -> Self {
        return appStoryboard.viewController(viewControllerClass: self)
    }
    
    //-----------------------------------------------------------
    
    func isLogin() -> Bool {
        if defaults.value(forKey: CONSTANT.USERDEFAULTS.user_info) == nil {
//            let controller = LoginVC.instantiate(fromAppStoryboard: .auth)
//            controller.hidesBottomBarWhenPushed = true
//            self.navigationController?.pushViewController(controller, animated: true)
            return false
            
        } else {
            return true
        }
    }

    //------------------------------------------------------
    
    func moveToVC(_ viewController: UIViewController) {
        let transition = CATransition()
        transition.duration = 0.5
        transition.timingFunction = CAMediaTimingFunction(name: CAMediaTimingFunctionName.easeInEaseOut)
        transition.type = CATransitionType.fade
//        transition.subtype = CATransitionSubtype.fromRight

        self.navigationController?.view.layer.add(transition, forKey: nil)

        // Check if the view controller is already in the navigation stack
        if let existingVC = self.navigationController?.viewControllers.first(where: { $0.isKind(of: type(of: viewController)) }) {
            // Pop to the existing view controller
            self.navigationController?.popToViewController(existingVC, animated: false)
        } else {
            // Create a new instance and push it onto the navigation stack
            self.navigationController?.pushViewController(viewController, animated: true)
        }
    }
    
    // Helper function to get the topmost view controller
    func topMostViewController() -> UIViewController? {
        var topController = UIApplication.shared.windows.first(where: { $0.isKeyWindow })?.rootViewController
        while let presentedViewController = topController?.presentedViewController {
            topController = presentedViewController
        }
        return topController
    }
    
    //------------------------------------------------------
    
    func popVC() {
        let transition:CATransition = CATransition()
                transition.duration = 0.5
                transition.timingFunction = CAMediaTimingFunction(name:CAMediaTimingFunctionName.easeInEaseOut)
                transition.type = CATransitionType.fade
                transition.subtype = CATransitionSubtype.fromBottom
                self.navigationController?.view.layer.add(transition, forKey: kCATransition)
                self.navigationController?.popViewController(animated: false)
    }
    
    func presentTextInputSheet(title: String,message: String,placeholderText: String,defaultText: String? = nil,completionHandler: @escaping (String) -> Void) {
            let alertController = UIAlertController(title: title, message: message, preferredStyle: .alert)
            
            // Add a text field to the alert controller
            alertController.addTextField { (textField) in
                textField.placeholderColor = UIColor(named: "custom_grey")
                textField.placeholder = placeholderText
                if !(defaultText == nil)  {
                    textField.text = defaultText!
                }
            }
            
            // Add a done action
            let doneAction = UIAlertAction(title: "Done", style: .default) { (action) in
                if let textField = alertController.textFields?.first, let text = textField.text {
                    if text != "" {
                        completionHandler(text)
                    }
                }
            }
            alertController.addAction(doneAction)
            
            // Present the alert controller
            present(alertController, animated: true, completion: nil)
        }
//    func show() {
//        kProgressHUD
//            .set(style: .custom(background: .white, text: .clear, icon: UIColor(named: "button_bg")))
//            .set(maskType: .white)
//            .show()
//    }
}


