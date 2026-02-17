//
//  CreateAnAccountVC.swift
//  vloo
//
//  Created by Maroofff  on 10/12/24.
//

import UIKit
import Alamofire
import SVProgressHUD
import ObjectMapper

class CreateAnAccountVC: UIViewController {
    
    @IBOutlet weak var imgProfile: UIImageView!
    @IBOutlet weak var txtEmail: UITextField!
    @IBOutlet weak var txtMobile: UITextField!
    @IBOutlet weak var txtName: UITextField!
    @IBOutlet weak var txtAddress: UITextField!
    @IBOutlet weak var txtPassword: UITextField!
    @IBOutlet weak var txtConfirmPassword: UITextField!
    @IBOutlet weak var btnBack: UIButton!
    
    var isFromRegister = false
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated) // No need for semicolon
        
        customSetup()
    }
    
    //MARK: - Custom Functions
    func customSetup() {
        self.btnBack.isHidden = self.isFromRegister
        self.txtName.text = RegisterModule.data.name
        self.txtMobile.text = RegisterModule.data.countryCode + " " + RegisterModule.data.mobile
        self.txtEmail.text = RegisterModule.data.email
        self.imgProfile.setImage(strImg: RegisterModule.data.image)
    }
    
    @IBAction func btnBackClk(_ sender: UIButton) {
        self.popVC()
    }
    
    @IBAction func btnImagePickerClk(_ sender: UIButton) {
        MediaHandler.shared.showImagePicker(from: self, sourceView: sender)
    }
    
    @IBAction func btnSaveProfile(_ sender: UIButton) {
        if self.txtName.text == ""{
            self.view.makeToast("Please enter name.".localized)
        }
        else if self.txtEmail.text == ""{
            self.view.makeToast("Please enter email.".localized)
        }else if self.isValidEmail(self.txtEmail.text!) == false{
            self.view.makeToast("Please enter valid email.".localized)
        }
        else{
            self.UpdateProfile_API()
        }
    }
    
    
}

extension CreateAnAccountVC: UIImagePickerControllerDelegate, UINavigationControllerDelegate {
    
    func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]) {
        if let image = info[.originalImage] as? UIImage {
            picker.dismiss(animated: false, completion: {
                self.imgProfile.image = image
            })
        }
    }
    
    func imagePickerControllerDidCancel(_ picker: UIImagePickerController) {
        picker.dismiss(animated: true)
    }
}


extension CreateAnAccountVC {
    
    //MARK: --- UpdateProfile_API
    func UpdateProfile_API()
    {
        SVProgressHUD.show()
        let parameters = [ "name":self.txtName.text! ,
                           "email":self.txtEmail.text! ] as [String : Any]
        print(parameters)
        
        let timestamp = NSDate().timeIntervalSince1970
        AF.upload(
            multipartFormData: { multipartFormData in
                
                for (key, value) in parameters {
                    if let temp = value as? String {
                        multipartFormData.append(temp.data(using: .utf8)!, withName: key )
                    }
                }
                
                guard let image1 = self.imgProfile.image  else { return  }
                let imgData1 = image1.jpegData(compressionQuality: 1.0)!
                multipartFormData.append(imgData1, withName:"profile_pic" , fileName:"\(timestamp)image.jpeg", mimeType: "image/jpeg")
            },
            to: "\(CONSTANT.URLS.UPDATE_PROFILE_API)", method: .put , headers: ["Authorization":UserDefaults.standard.string(forKey: CONSTANT.USERDEFAULTS.token)! ])
        .response { resp in
            print(resp)
            guard let data = resp.data else { return }
            do {
                let json = try JSONSerialization.jsonObject(with: data, options: .allowFragments) as! [String:Any]
                print(json)
                SVProgressHUD.dismiss()
                RegisterModule = Mapper<RegisterModel>().map(JSONObject: json)!
                if RegisterModule.status == 1 {
                    let data = NSKeyedArchiver.archivedData(withRootObject: json)
                    userDefaults.set(data, forKey: CONSTANT.USERDEFAULTS.user_info)
                    userDefaults.set(RegisterModule.data.token, forKey: CONSTANT.USERDEFAULTS.token)
                    self.view.makeToast(RegisterModule.message)
                    
                    if self.isFromRegister{
                        let vc = DashboardTabVC.instantiate(fromAppStoryboard: .dashboard)
                        self.navigationController?.pushViewController(vc, animated: true)
                    }else{
                        self.navigationController?.popViewController(animated: true)
                    }
                   
                }else{
                    self.view.makeToast(RegisterModule.message)
                }
            } catch let error as NSError {
                SVProgressHUD.dismiss()
                self.view.makeToast(error.localizedDescription)
                print(error)
            }
          
        }
    }
    
}


extension UIViewController {
    
    //Email-Validation
    func isValidEmail(_ email: String) -> Bool {
        let emailRegEx = "[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,64}"
        
        let emailPred = NSPredicate(format:"SELF MATCHES %@", emailRegEx)
        return emailPred.evaluate(with: email)
    }
 
}

