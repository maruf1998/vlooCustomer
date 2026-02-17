//
//  ReviewServiceVC.swift
//  vloo
//
//  Created by Maroofff  on 09/12/24.
//

import UIKit
import IQTextView
import Alamofire
import SVProgressHUD
import ObjectMapper
import Kingfisher

class ReviewServiceVC: UIViewController , UITextViewDelegate {
    
    @IBOutlet weak var btnHaveIssue: UIButton!
    @IBOutlet weak var descriptionView: UIView!
    @IBOutlet weak var txtDescription: IQTextView!
    
    @IBOutlet weak var imgBefor1: UIImageView!
    @IBOutlet weak var imgBefor2: UIImageView!
    @IBOutlet weak var imgAfter1: UIImageView!
    @IBOutlet weak var imgAfter2: UIImageView!
    
    var main_vc = UIViewController()
    var selectedImageTag = 0
    var imagePicker = UIImagePickerController()
    var Befor1Selected = false
    var Befor2Selected = false
    var After1Selected = false
    var After2Selected = false
    
    var request_obj = RequestListObject()
    var ServiceCompleteModule : SuccessModel = SuccessModel()
    
    var isFromDetailSreen = false
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        self.modalTransitionStyle = .crossDissolve
        self.modalPresentationStyle = .overFullScreen
        imagePicker.delegate = self
        
        self.txtDescription.delegate = self
        self.txtDescription.text = "Write here...".localized
        
        self.imgBefor1.kf.indicatorType = .activity
        self.imgBefor1.kf.setImage(with: URL(string: request_obj.completed_data.before_image_one))
        
        self.imgBefor2.kf.indicatorType = .activity
        self.imgBefor2.kf.setImage(with: URL(string: request_obj.completed_data.before_image_two))
        
        self.imgAfter1.kf.indicatorType = .activity
        self.imgAfter1.kf.setImage(with: URL(string: request_obj.completed_data.after_image_one))
        
        self.imgAfter2.kf.indicatorType = .activity
        self.imgAfter2.kf.setImage(with: URL(string: request_obj.completed_data.after_image_two))
        
        
//        let tapGesture1 = UITapGestureRecognizer(target: self, action: #selector(imageTapped1))
//        imgBefor1.addGestureRecognizer(tapGesture1)
//        
//        let tapGesture2 = UITapGestureRecognizer(target: self, action: #selector(imageTapped2))
//        imgBefor2.addGestureRecognizer(tapGesture2)
//        
//        let tapGesture3 = UITapGestureRecognizer(target: self, action: #selector(imageTapped3))
//        imgAfter1.addGestureRecognizer(tapGesture3)
//        
//        let tapGesture4 = UITapGestureRecognizer(target: self, action: #selector(imageTapped4))
//        imgAfter2.addGestureRecognizer(tapGesture4)
        
    }
    
    override func traitCollectionDidChange(_ previousTraitCollection: UITraitCollection?) {
        super.traitCollectionDidChange(previousTraitCollection)
        
        if self.traitCollection.hasDifferentColorAppearance(comparedTo: previousTraitCollection) {
            btnHaveIssue.borderColor = .get_custom_color(with: .bar_tint)
        }
    }
    
    
    @objc func imageTapped1() {
        print("Image tapped!")
        self.selectedImageTag = 1
        self.SelectMediaOption()
    }
    
    @objc func imageTapped2() {
        print("Image tapped!")
        self.selectedImageTag = 2
        self.SelectMediaOption()
    }
    
    @objc func imageTapped3() {
        print("Image tapped!")
        self.selectedImageTag = 3
        self.SelectMediaOption()
    }
    
    @objc func imageTapped4() {
        print("Image tapped!")
        self.selectedImageTag = 4
        self.SelectMediaOption()
    }
    
    func SelectMediaOption(){
        let alert = UIAlertController(title: "Choose Image".localized, message: nil, preferredStyle: .actionSheet)
        alert.addAction(UIAlertAction(title: "Camera".localized, style: .default, handler: { _ in
            self.openCamera()
        }))
        alert.addAction(UIAlertAction(title: "Gallery".localized, style: .default, handler: { _ in
            self.openGallary()
        }))
        alert.addAction(UIAlertAction.init(title: "Cancel".localized, style: .cancel, handler: nil))
        self.present(alert, animated: true, completion: nil)
    }
    

    @IBAction func btnCompleteClk(_ sender: UIButton) {
        if self.txtDescription.text == "" || self.txtDescription.text == "Write here...".localized {
            self.view.makeToast("Please enter description.".localized)
        } else {
            self.ServiceComplete_API()
        }
        
//        self.dismiss(animated: true) {
//            let vc = GiveReviewVC.instantiate(fromAppStoryboard: .order)
//            vc.main_vc = self.main_vc
//            vc.modalTransitionStyle = .crossDissolve
//            vc.modalPresentationStyle = .overFullScreen
//            self.main_vc.present(vc, animated: true)
//        }
    }
    
    @IBAction func btnClose(_ sender: UIButton) {
        self.dismiss(animated: true)
    }
    
    func textViewDidEndEditing(_ textView: UITextView)  {
        if textView.text == "" {
            textView.text = "Write here...".localized
        }
    }
    
    func textViewDidBeginEditing(_ textView: UITextView)  {
        if textView.text == "Write here...".localized{
            textView.text = ""
        }
    }
    
}


extension ReviewServiceVC :  UIImagePickerControllerDelegate, UINavigationControllerDelegate {
    
    func openCamera()
    {
        if(UIImagePickerController .isSourceTypeAvailable(UIImagePickerController.SourceType.camera))
        {
            imagePicker.sourceType = UIImagePickerController.SourceType.camera
            imagePicker.allowsEditing = true
            self.present(imagePicker, animated: true, completion: nil)
        }
        else
        {
            let alert  = UIAlertController(title: "Warning".localized, message: "You don't have camera".localized, preferredStyle: .alert)
            alert.addAction(UIAlertAction(title: "OK".localized, style: .default, handler: nil))
            self.present(alert, animated: true, completion: nil)
        }
    }
    
    func openGallary()
    {
        imagePicker.sourceType = UIImagePickerController.SourceType.photoLibrary
        imagePicker.allowsEditing = false
        self.present(imagePicker, animated: true, completion: nil)
    }
    
    func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]) {
        if let pickedImage = info[.originalImage] as? UIImage {
            if self.selectedImageTag == 1{
                self.imgBefor1.image = pickedImage
                self.Befor1Selected = true
            }else if self.selectedImageTag == 2{
                self.imgBefor2.image = pickedImage
                self.Befor2Selected = true
            }else if self.selectedImageTag == 3{
                self.imgAfter1.image = pickedImage
                self.After1Selected = true
            }else if self.selectedImageTag == 4{
                self.imgAfter2.image = pickedImage
                self.After2Selected = true
            }
            self.selectedImageTag = 0
        }
        picker.dismiss(animated: true, completion: nil)
    }
    

    //MARK: --- ServiceComplete_API
    func ServiceComplete_API()
    {
        SVProgressHUD.show()
        let parameters = [ "request_id":"\(self.request_obj.id)" ,
                           "description":self.txtDescription.text!,
                           "status":"1" ,
                           "service_complete_id":"\(self.request_obj.completed_data.id)"] as [String : Any]
        print(parameters)
        
        let timestamp = NSDate().timeIntervalSince1970
        AF.upload(
            multipartFormData: { multipartFormData in
                
                for (key, value) in parameters {
                    if let temp = value as? String {
                        multipartFormData.append(temp.data(using: .utf8)!, withName: key )
                    }
                }
               
            },
            to: "\(CONSTANT.URLS.COMPLETE_SERVICE_API)", method: .post , headers: ["Authorization":UserDefaults.standard.string(forKey: CONSTANT.USERDEFAULTS.token)! ])
        .response { resp in
            print(resp)
            guard let data = resp.data else { return }
            do {
                let json = try JSONSerialization.jsonObject(with: data, options: .allowFragments) as! [String:Any]
                print(json)
                SVProgressHUD.dismiss()
                self.ServiceCompleteModule = Mapper<SuccessModel>().map(JSONObject: json)!
                if self.ServiceCompleteModule.status == 1 {
                    self.dismiss(animated: true) {
                        let vc = GiveReviewVC.instantiate(fromAppStoryboard: .order)
                        vc.main_vc = self.main_vc
                        vc.request_obj = self.request_obj
                        vc.isFromDetailSreen = self.isFromDetailSreen
                        vc.modalTransitionStyle = .crossDissolve
                        vc.modalPresentationStyle = .overFullScreen
                        self.main_vc.present(vc, animated: true)
                    }
                }else{
                    self.view.makeToast(self.ServiceCompleteModule.message)
                }
            } catch let error as NSError {
                SVProgressHUD.dismiss()
                self.view.makeToast(error.localizedDescription)
                print(error)
            }
        }
    }
    
    
}
