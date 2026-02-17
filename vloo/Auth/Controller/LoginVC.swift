    //
    //  LoginVC.swift
    //  vloo
    //
    //  Created by Maroofff  on 30/11/24.
    //

import UIKit
import ObjectMapper
import CountryPickerView
import SVProgressHUD

var RegisterModule: RegisterModel = RegisterModel()

class LoginVC: UIViewController {
    
    //MARK: --- Outlets
    @IBOutlet weak var txtMobileNumber: UITextField!
    @IBOutlet weak var lblCountryCode: UILabel!
    
    let countryPickerView = CountryPickerView()
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        countryPickerView.delegate = self
        countryPickerView.dataSource = self
        countryPickerView.showPhoneCodeInView = true
    }
        
    
    //MARK: --- Actions
    @IBAction func btnLoginClk(_ sender: UIButton) {
//        let vc = MobileVerificationVC.instantiate(fromAppStoryboard: .auth)
//        vc.mobile = self.txtMobileNumber.text!
//        vc.countryCode = self.lblCountryCode.text!
//        self.navigationController?.pushViewController(vc, animated: true)
        
        if txtMobileNumber.text != "" {
            sendOtp()
        } else {
            self.view.makeToast("Please Enter a valid mobile number.".lowercased())
        }
    }
    
    @IBAction func btnSelectCountryCode(_ sender: UIButton) {
        countryPickerView.showCountriesList(from: self)
    }
    
//    func sendOtp() {
//        guard let mobile = txtMobileNumber.text else { return }
//        let phoneLogin = self.lblCountryCode.text! + mobile
//        
//        AuthManager.shared.sendOTP(to: phoneLogin) { result in
//            switch result {
//                case .success(let verificationID):
//                        // OTP sent successfully, handle accordingly
//                    let vc = MobileVerificationVC.instantiate(fromAppStoryboard: .auth)
//                    vc.mobile = self.txtMobileNumber.text!
//                    vc.countryCode = self.lblCountryCode.text!
//                    self.navigationController?.pushViewController(vc, animated: true)
//                    print("Verification ID: \(verificationID)")
//                case .failure(let error):
//                        // Handle error when sending OTP
//                    self.view.makeToast(error.localizedDescription)
//                    print("Error sending OTP: \(error)")
//            }
//        }
//    }
    
    
    func sendOtp() {
        guard let mobile = txtMobileNumber.text else { return }
        let phoneLogin = self.lblCountryCode.text! + mobile
        
        SVProgressHUD.show(withStatus: "Sending OTP...")
        
        AuthManager.shared.sendOTP(to: phoneLogin) { result in
            SVProgressHUD.dismiss()
            
            switch result {
            case .success(let verificationID):
                let vc = MobileVerificationVC.instantiate(fromAppStoryboard: .auth)
                vc.mobile = self.txtMobileNumber.text!
                vc.countryCode = self.lblCountryCode.text!
                self.navigationController?.pushViewController(vc, animated: true)
                print("Verification ID: \(verificationID)")
                
            case .failure(let error):
                self.view.makeToast(error.localizedDescription)
                print("Error sending OTP: \(error)")
            }
        }
    }


}


extension LoginVC : CountryPickerViewDelegate, CountryPickerViewDataSource {
    
    func countryPickerView(_ countryPickerView: CountryPickerView, didSelectCountry country: CPVCountry){
        print(country.code)
        print(country.phoneCode)
        self.lblCountryCode.text = country.phoneCode
    }
}
