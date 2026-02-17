    //
    //  MobileVerificationVC.swift
    //  vloo
    //
    //  Created by Maroofff  on 30/11/24.
    //

import UIKit
import ObjectMapper
import SVProgressHUD

class MobileVerificationVC: UIViewController {
    
        //MARK: --- Outlets
    @IBOutlet weak var viewOtp1: DynamicBorderView!
    @IBOutlet weak var viewOtp2: DynamicBorderView!
    @IBOutlet weak var viewOtp3: DynamicBorderView!
    @IBOutlet weak var viewOtp4: DynamicBorderView!
    @IBOutlet weak var viewOtp5: DynamicBorderView!
    @IBOutlet weak var viewOtp6: DynamicBorderView!
    @IBOutlet weak var txtOtp1: UITextField!
    @IBOutlet weak var txtOtp2: UITextField!
    @IBOutlet weak var txtOtp3: UITextField!
    @IBOutlet weak var txtOtp4: UITextField!
    @IBOutlet weak var txtOtp5: UITextField!
    @IBOutlet weak var txtOtp6: UITextField!
    @IBOutlet weak var lblMobileNumber: UILabel!
    
        //MARK: --- Variables
    var textFields: [UITextField] = []
    var mobile = ""
    var countryCode = ""
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        customSetup()
    }
    
        //MARK: --- Custom Functions
    func customSetup() {
        setupOTPView()
        self.lblMobileNumber.text = "\(self.countryCode)\(self.mobile)"
        viewOtp1.borderColor = UIColor { traitCollection in
            return UIColor(named: "label_color_1") ?? .white/*traitCollection.userInterfaceStyle = */
        }
        viewOtp2.borderColor = UIColor { traitCollection in
            return UIColor(named: "label_color_1") ?? .white/*traitCollection.userInterfaceStyle = */
        }
        viewOtp3.borderColor = UIColor { traitCollection in
            return UIColor(named: "label_color_1") ?? .white/*traitCollection.userInterfaceStyle = */
        }
        viewOtp4.borderColor = UIColor { traitCollection in
            return UIColor(named: "label_color_1") ?? .white/*traitCollection.userInterfaceStyle = */
        }
        viewOtp5.borderColor = UIColor { traitCollection in
            return UIColor(named: "label_color_1") ?? .white/*traitCollection.userInterfaceStyle = */
        }
        viewOtp6.borderColor = UIColor { traitCollection in
            return UIColor(named: "label_color_1") ?? .white/*traitCollection.userInterfaceStyle = */
        }
    }
    
    func setupOTPView() {
        txtOtp1.tag = 0
        txtOtp2.tag = 1
        txtOtp3.tag = 2
        txtOtp4.tag = 3
        txtOtp5.tag = 4
        txtOtp6.tag = 5
        self.textFields = [txtOtp1, txtOtp2, txtOtp3, txtOtp4,  txtOtp5,  txtOtp6]
    }
    
    func validation() -> Bool
    {
        let otpStr =  self.textFields.map({$0.text!}).joined()
        print(otpStr)
        
        if otpStr == ""{
            self.view.makeToast("Enter OTP".localized,duration: 2,position: .bottom)
        }
        else{
            self.verifyOtp(OTP: otpStr)
        }
        
        return false
    }
    
    
    //MARK: --- Actions
    @IBAction func btnVerifyClk(_ sender: UIButton) {
        //self.LoginRegisterAPI()
        
        if validation() {
            defaults.set("login", forKey: CONSTANT.USERDEFAULTS.user_info)
            self.moveToVC(DashboardTabVC.instantiate(fromAppStoryboard: .dashboard))
        }
    }
    
    @IBAction func btnBackClk(_ sender: UIButton) {
        self.popVC()
    }
    
    @IBAction func btnResendClk(_ sender: UIButton) {
        sendOtp()
    }
    
    
//    func sendOtp() {
//        let phoneLogin = self.countryCode + self.mobile
//        AuthManager.shared.sendOTP(to: phoneLogin) { result in
//            switch result {
//                case .success(let verificationID):
//                        // OTP sent successfully, handle accordingly
//                self.view.makeToast("OTP sent successfully.".localized)
//                    print("Verification ID: \(verificationID)")
//                case .failure(let error):
//                        // Handle error when sending OTP
//                    self.view.makeToast(error.localizedDescription)
//                    print("Error sending OTP: \(error.localizedDescription)")
//            }
//        }
//    }
    
    func sendOtp() {
        let phoneLogin = self.countryCode + self.mobile
        
        // Show loader
        SVProgressHUD.show(withStatus: "Sending OTP...")
        
        AuthManager.shared.sendOTP(to: phoneLogin) { result in
            // Hide loader
            SVProgressHUD.dismiss()
            
            switch result {
            case .success(let verificationID):
                self.view.makeToast("OTP sent successfully.".localized)
                print("Verification ID: \(verificationID)")
                
            case .failure(let error):
                self.view.makeToast(error.localizedDescription)
                print("Error sending OTP: \(error.localizedDescription)")
            }
        }
    }

    
//   
//    func verifyOtp(OTP:String) {
//        AuthManager.shared.verifyOTP(otp: OTP) { result in
//            switch result {
//            case .success(let authResult):
//                self.view.makeToast("Phone number verified successfully.".localized)
//                print("User signed in with UID: \(authResult.user.uid)")
//                
//                self.LoginRegisterAPI()
//
//            case .failure(let error):
//                self.view.makeToast("OTP verification failed.".localized)
//                print("Verification error: \(error.localizedDescription)")
//            }
//        }
//    }
//
//    
//    func LoginRegisterAPI() {
//        let param = ["country_code": self.countryCode,
//                     "mobile_number": self.mobile,
//                     "device_token": UserDefaults.standard.string(forKey: "fcmToken") ?? UIDevice.current.identifierForVendor?.uuidString ?? "",
//                     "device_type": CONSTANT.DeviceType.type,
//                     "timezone": TimeZone.current.identifier,
//                     "role":"Customer" ] as [String:AnyObject]
//        
//        AFWrapper.requestPOSTURLWithJson(CONSTANT.URLS.LOGIN_API, params: param, headers: nil, success: { json in
//            print(json.rawValue)
//            RegisterModule = Mapper<RegisterModel>().map(JSONObject: json.rawValue)!
//            if RegisterModule.status == 1 {
//                let data = NSKeyedArchiver.archivedData(withRootObject: json.rawValue)
//                userDefaults.set(data, forKey: CONSTANT.USERDEFAULTS.user_info)
//                userDefaults.set(RegisterModule.data.token, forKey: CONSTANT.USERDEFAULTS.token)
//                
//                if RegisterModule.data.active_language == "ar"{
//                    changeLanguage(RegisterModule.data.active_language)
//                    UIView.appearance().semanticContentAttribute = .forceRightToLeft
//                }else{
//                    changeLanguage(RegisterModule.data.active_language)
//                    UIView.appearance().semanticContentAttribute = .forceLeftToRight
//                }
//                
//                if RegisterModule.data.is_profile_completed {
//                    let vc = DashboardTabVC.instantiate(fromAppStoryboard: .dashboard)
//                    self.navigationController?.pushViewController(vc, animated: true)
//                }else{
//                    let vc = CreateAnAccountVC.instantiate(fromAppStoryboard: .location)
//                    vc.isFromRegister = true
//                    self.navigationController?.pushViewController(vc, animated: true)
//                }
//               
//            } else {
//                self.view.makeToast(RegisterModule.message)
//            }
//        }, failure: { error in
//            self.view.makeToast(error.localizedDescription)
//        })
//    }
    
    
    func verifyOtp(OTP:String) {
        // Show loader when verifying
        SVProgressHUD.show(withStatus: "Verifying OTP...")
        
        AuthManager.shared.verifyOTP(otp: OTP) { result in
            // Hide loader when Firebase responds
            SVProgressHUD.dismiss()
            
            switch result {
            case .success(let authResult):
                self.view.makeToast("Phone number verified successfully.".localized)
                print("User signed in with UID: \(authResult.user.uid)")
                
                // Proceed to login/register API
                self.LoginRegisterAPI()

            case .failure(let error):
                self.view.makeToast("OTP verification failed.".localized)
                print("Verification error: \(error.localizedDescription)")
            }
        }
    }

    
    func LoginRegisterAPI() {
        let param = ["country_code": self.countryCode,
                     "mobile_number": self.mobile,
                     "device_token": UserDefaults.standard.string(forKey: "fcmToken") ?? UIDevice.current.identifierForVendor?.uuidString ?? "",
                     "device_type": CONSTANT.DeviceType.type,
                     "timezone": TimeZone.current.identifier,
                     "role":"Customer" ] as [String:AnyObject]
        
        // Show loader while hitting API
        SVProgressHUD.show(withStatus: "Signing in...")
        
        AFWrapper.requestPOSTURLWithJson(CONSTANT.URLS.LOGIN_API,
                                         params: param,
                                         headers: nil,
                                         success: { json in
            // Hide loader once API succeeds
            SVProgressHUD.dismiss()
            
            print(json.rawValue)
            RegisterModule = Mapper<RegisterModel>().map(JSONObject: json.rawValue)!
            
            if RegisterModule.status == 1 {
                let data = NSKeyedArchiver.archivedData(withRootObject: json.rawValue)
                userDefaults.set(data, forKey: CONSTANT.USERDEFAULTS.user_info)
                userDefaults.set(RegisterModule.data.token, forKey: CONSTANT.USERDEFAULTS.token)
                
                if RegisterModule.data.active_language == "ar" {
                    changeLanguage(RegisterModule.data.active_language)
                    UIView.appearance().semanticContentAttribute = .forceRightToLeft
                } else {
                    changeLanguage(RegisterModule.data.active_language)
                    UIView.appearance().semanticContentAttribute = .forceLeftToRight
                }
                
                if RegisterModule.data.is_profile_completed {
                    let vc = DashboardTabVC.instantiate(fromAppStoryboard: .dashboard)
                    self.navigationController?.pushViewController(vc, animated: true)
                } else {
                    let vc = CreateAnAccountVC.instantiate(fromAppStoryboard: .location)
                    vc.isFromRegister = true
                    self.navigationController?.pushViewController(vc, animated: true)
                }
            } else {
                self.view.makeToast(RegisterModule.message)
            }
        }, failure: { error in
            // Hide loader if API fails
            SVProgressHUD.dismiss()
            self.view.makeToast(error.localizedDescription)
        })
    }

    
}

extension MobileVerificationVC: UITextFieldDelegate {
    
    //switches between OTPTextfields
    func textField(_ textField: UITextField, shouldChangeCharactersIn range:NSRange,
                   replacementString string: String) -> Bool {
        
        if string.count == 0 {
            
            textField.text = ""
            if (textField.tag != 0 && ((textField.tag - 1) < self.textFields.count))  {
                self.textFields[textField.tag - 1].becomeFirstResponder()
            }
            return false
            
        } else if string.count == 1 {
            
            if (range.length == 0){
                if (textField.tag + 1) < (self.textFields.count)  {
                    textField.text = string
                    self.textFields[textField.tag + 1].becomeFirstResponder()
                }else{
                    textField.text = string
                    textField.resignFirstResponder()
                }
                return false
            }
            return true
            
        } else {
            textField.resignFirstResponder()
            return false
        }
    }
    
}
