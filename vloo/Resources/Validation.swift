//
//  Validation.swift
//  FaceApp
//
//  Created by Uzer kagdi on 23/08/22.
//

import Foundation
import UIKit
//import SwiftValidator

extension String {
    public func validateName() -> Bool {
         // Length be 18 characters max and 3 characters minimum, you can always modify.
        let nameRegex = #"^\w{3,18}$"#
         let trimmedString = self.trimmingCharacters(in: .whitespaces)
         let validateName = NSPredicate(format: "SELF MATCHES %@", nameRegex)
         let isValidateName = validateName.evaluate(with: trimmedString)
         return isValidateName
      }
      public func validaPhoneNumber() -> Bool {
         let phoneNumberRegex = #"^[6-9]\d{9}$"#
         let trimmedString = self.trimmingCharacters(in: .whitespaces)
         let validatePhone = NSPredicate(format: "SELF MATCHES %@", phoneNumberRegex)
         let isValidPhone = validatePhone.evaluate(with: trimmedString)
         return isValidPhone
      }
      public func validateEmailId() -> Bool {
         let emailRegEx = #"[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,64}"#
         let trimmedString = self.trimmingCharacters(in: .whitespaces)
         let validateEmail = NSPredicate(format:"SELF MATCHES %@", emailRegEx)
         let isValidateEmail = validateEmail.evaluate(with: trimmedString)
         return isValidateEmail
      }
//    public func validatePassword() -> String {
//        let trimmedString = self.trimmingCharacters(in: .whitespaces)
//        
//            // Check length
//        if trimmedString.count < 8 {
//            return "common.password-length".localized
//        }
//        
//            // Check if it contains at least one letter
//        if !trimmedString.contains(where: { $0.isLetter }) {
//            return "common.password-one-letter".localized
//        }
//        
//            // Check if it contains at least one number
//        if !trimmedString.contains(where: { $0.isNumber }) {
//            return "common.password-one-number".localized
//        }
//        
//            // Check if it contains at least one special character
//        let specialCharacterSet = CharacterSet.punctuationCharacters.union(.symbols)
//        if trimmedString.rangeOfCharacter(from: specialCharacterSet) == nil {
//            return "common.password-one-symbol".localized
//        }
//        
//        return "" // No issues, password is valid
//    }

    public func validateAnyOtherTextField(regexString: String) -> Bool {
         let otherRegexString = regexString
         let trimmedString = self.trimmingCharacters(in: .whitespaces)
         let validateOtherString = NSPredicate(format: "SELF MATCHES %@", otherRegexString)
         let isValidateOtherString = validateOtherString.evaluate(with: trimmedString)
         return isValidateOtherString
      }
    
    public func isValidURL() -> Bool {
//        guard let urlString = self else { return false }
        if let url = URL(string: self), UIApplication.shared.canOpenURL(url) {
            return true
        }
        return false
    }

}

