    //
    //  MediaHandler.swift
    //  FirstFaceApp
    //
    //  Created by Maroofff  on 11/06/24.
    //

import UIKit
import MobileCoreServices
import Photos
import AVFoundation

class MediaHandler: NSObject {
    static let shared = MediaHandler()
    
    private override init() {}
    
        // Function to show the document picker
    func showDocumentPicker(from viewController: UIViewController,documentTypes: [String], documentPickerAccessibility: String, index: Int,sourceView: UIView) {
        let documentPicker = UIDocumentPickerViewController(documentTypes: documentTypes, in: .import)
        documentPicker.accessibilityHint = documentPickerAccessibility
        documentPicker.accessibilityValue = "\(index)"
        documentPicker.delegate = viewController as? any UIDocumentPickerDelegate
        documentPicker.modalPresentationStyle = .formSheet
        
            // For iPad, configure the popover presentation controller
        if let popoverController = documentPicker.popoverPresentationController {
            popoverController.sourceView = sourceView
            popoverController.sourceRect = sourceView.bounds
            popoverController.permittedArrowDirections = .any
        }
        viewController.present(documentPicker, animated: true, completion: nil)
    }
    
        // Function to show the image picker
    func showPickerForAssets(from viewController: UIViewController,documentTypes: [String], documentPickerAccessibility: String, index: Int,sourceView: UIView) {
        viewController.view.endEditing(true)
        
        let imagePicker = UIImagePickerController()
        imagePicker.accessibilityHint = documentPickerAccessibility
        imagePicker.accessibilityValue = "\(index)"
        imagePicker.delegate = viewController as? any UIImagePickerControllerDelegate & UINavigationControllerDelegate
        imagePicker.allowsEditing = false
        imagePicker.mediaTypes = UIImagePickerController.availableMediaTypes(for: .photoLibrary) ?? ["public.image", "public.movie"]
        
        let actionSheet = UIAlertController(title: nil, message: nil, preferredStyle: .actionSheet)
        
        actionSheet.addAction(UIAlertAction(title: "Camera", style: .default, handler: { (UIAlertAction) in
            self.requestCameraAccess { granted in
                if granted {
                    if UIImagePickerController.isSourceTypeAvailable(.camera) {
                        DispatchQueue.main.async {
                            imagePicker.sourceType = .camera
                            viewController.present(imagePicker, animated: true, completion: nil)
                        }
                    }
                } else {
                    self.showSettingsAlert(from: viewController, message: "Camera access is required to take photos.")
                }
            }
        }))
        
        actionSheet.addAction(UIAlertAction(title: "Gallery", style: .default, handler: { (UIAlertAction) in
            self.requestPhotoLibraryAccess { granted in
                if granted {
                    if UIImagePickerController.isSourceTypeAvailable(.photoLibrary) {
                        DispatchQueue.main.async {
                            imagePicker.sourceType = .photoLibrary
                            viewController.present(imagePicker, animated: true, completion: nil)
                        }
                    }
                } else {
                    self.showSettingsAlert(from: viewController, message: "Photo Library access is required to select photos.")
                }
            }
        }))
        
        actionSheet.addAction(UIAlertAction(title: "Files", style: .default, handler: { (UIAlertAction) in
            self.showDocumentPicker(from: viewController, documentTypes: documentTypes, documentPickerAccessibility: documentPickerAccessibility, index: index, sourceView: sourceView)
        }))
        
        actionSheet.addAction(UIAlertAction(title: "CANCEL", style: .cancel, handler: nil))
        
            // For iPad, configure the popover presentation controller
        if let popoverController = actionSheet.popoverPresentationController {
            popoverController.sourceView = sourceView
            popoverController.sourceRect = sourceView.bounds
            popoverController.permittedArrowDirections = .any
        }
        viewController.present(actionSheet, animated: true, completion: nil)
    }
    
        // Function to show the image picker
    func showImagePicker(from viewController: UIViewController,sourceView: UIView) {
        viewController.view.endEditing(true)
        
        let imagePicker = UIImagePickerController()
        guard let delegate = viewController as? (UIImagePickerControllerDelegate & UINavigationControllerDelegate) else {
            fatalError("viewController must conform to UIImagePickerControllerDelegate & UINavigationControllerDelegate")
        }
        imagePicker.delegate = delegate
        imagePicker.allowsEditing = false
        
        let actionSheet = UIAlertController(title: nil, message: nil, preferredStyle: .actionSheet)
        
        actionSheet.addAction(UIAlertAction(title: "Camera", style: .default, handler: { (UIAlertAction) in
            self.requestCameraAccess { granted in
                if granted {
                    if UIImagePickerController.isSourceTypeAvailable(.camera) {
                        DispatchQueue.main.async {
                            actionSheet.dismiss(animated: false) {
                                imagePicker.sourceType = .camera
                                imagePicker.modalPresentationStyle = .fullScreen
                                viewController.present(imagePicker, animated: true, completion: nil)
                            }
                        }
                    }
                } else {
                    self.showSettingsAlert(from: viewController, message: "Camera access is required to take photos.")
                }
            }
        }))
        
        actionSheet.addAction(UIAlertAction(title: "Gallery", style: .default, handler: { (UIAlertAction) in
            self.requestPhotoLibraryAccess { granted in
                if granted {
                    if UIImagePickerController.isSourceTypeAvailable(.photoLibrary) {
                        DispatchQueue.main.async {
                            imagePicker.sourceType = .photoLibrary
                            viewController.present(imagePicker, animated: true, completion: nil)
                        }
                    }
                } else {
                    self.showSettingsAlert(from: viewController, message: "Photo Library access is required to select photos.")
                }
            }
        }))
        
            //        actionSheet.addAction(UIAlertAction(title: "Files", style: .default, handler: { (UIAlertAction) in
            //            self.showDocumentPicker(from: viewController, documentTypes: [UTType.jpeg.description,UTType.png.description,UTType.image.description,UTType.svg.description] /*[kUTTypeImage as String,kUTTypeJPEG as String,kUTTypePNG as String]*/, documentPickerAccessibility: "", index: 0, sourceView: sourceView)
            //        }))
        
        actionSheet.addAction(UIAlertAction(title: "CANCEL", style: .cancel, handler: nil))
        
            // For iPad, configure the popover presentation controller
        if let popoverController = actionSheet.popoverPresentationController {
            popoverController.sourceView = sourceView
            popoverController.sourceRect = sourceView.bounds
            popoverController.permittedArrowDirections = .any
        }
        viewController.present(actionSheet, animated: true, completion: nil)
    }
    
        //Show photo gallery
        //    func showPhotoGallery(from viewController: UIViewController,sourceView: UIView) {
        //        viewController.view.endEditing(true)
        //        
        //        let imagePicker = UIImagePickerController()
        //        imagePicker.delegate = viewController as? any UIImagePickerControllerDelegate & UINavigationControllerDelegate
        //        imagePicker.allowsEditing = false
        //        
        //        self.requestPhotoLibraryAccess { granted in
        //            if granted {
        //                if UIImagePickerController.isSourceTypeAvailable(.photoLibrary) {
        //                    DispatchQueue.main.async {
        //                        imagePicker.sourceType = .photoLibrary
        //                        viewController.present(imagePicker, animated: true, completion: nil)
        //                    }
        //                }
        //            } else {
        //                self.showSettingsAlert(from: viewController, message: "Photo Library access is required to select photos.")
        //            }
        //        }
        //    }
    
        //Show photo gallery
        //    func showCamera(from viewController: UIViewController,sourceView: UIView) {
        //        viewController.view.endEditing(true)
        //        
        //        let imagePicker = UIImagePickerController()
        //        imagePicker.delegate = viewController as? any UIImagePickerControllerDelegate & UINavigationControllerDelegate
        //        imagePicker.allowsEditing = false
        //        
        //        self.requestCameraAccess { granted in
        //            if granted {
        //                if UIImagePickerController.isSourceTypeAvailable(.camera) {
        //                    DispatchQueue.main.async {
        //                        imagePicker.sourceType = .camera
        //                        viewController.present(imagePicker, animated: true, completion: nil)
        //                    }
        //                }
        //            } else {
        //                self.showSettingsAlert(from: viewController, message: "Camera access is required to take photos.")
        //            }
        //        }
        //    }
    
        // Permission request methods
    func requestCameraAccess(completion: @escaping (Bool) -> Void) {
        switch AVCaptureDevice.authorizationStatus(for: .video) {
            case .authorized:
                completion(true)
            case .notDetermined:
                AVCaptureDevice.requestAccess(for: .video) { granted in
                    DispatchQueue.main.async {
                        completion(granted)
                    }
                }
            case .denied, .restricted:
                completion(false)
            @unknown default:
                completion(false)
        }
    }
    
    func requestPhotoLibraryAccess(completion: @escaping (Bool) -> Void) {
        switch PHPhotoLibrary.authorizationStatus() {
            case .authorized:
                completion(true)
            case .notDetermined:
                PHPhotoLibrary.requestAuthorization { status in
                    DispatchQueue.main.async {
                        completion(status == .authorized)
                    }
                }
            case .denied, .restricted:
                completion(false)
            case .limited:
                completion(true)
            @unknown default:
                completion(false)
        }
    }
    
        // Alert to redirect user to settings
    func showSettingsAlert(from viewController: UIViewController, message: String) {
        let alert = UIAlertController(title: "Permission Required", message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "Settings", style: .default) { _ in
            if let appSettings = URL(string: UIApplication.openSettingsURLString) {
                UIApplication.shared.open(appSettings, options: [:], completionHandler: nil)
            }
        })
        alert.addAction(UIAlertAction(title: "Cancel", style: .cancel, handler: nil))
        viewController.present(alert, animated: true, completion: nil)
    }
}

