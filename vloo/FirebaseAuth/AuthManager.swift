//
//  AuthManager.swift
//  Gocycpro
//
//  Created by Uzer kagdi on 23/11/22.
//

import Foundation
import Firebase
import FirebaseAuth


class AuthManager {
    static let shared = AuthManager()
    
    private let auth = Auth.auth()
    
    private var verificationID: String?
    
    private init() { }

    // Function to send OTP to the user's phone number
    func sendOTP(to phoneNumber: String, completion: @escaping (Result<String, Error>) -> Void) {
        PhoneAuthProvider.provider().verifyPhoneNumber(phoneNumber, uiDelegate: nil) { [weak self] (verificationID, error) in
            if let error = error {
                completion(.failure(error))
                return
            }
            
            if let verificationID = verificationID {
                self?.verificationID = verificationID
                completion(.success(verificationID))
            }
        }
    }
    
    // Function to verify the OTP entered by the user
    func verifyOTP(otp: String, completion: @escaping (Result<AuthDataResult, Error>) -> Void) {
        guard let verificationID = self.verificationID else {
            completion(.failure(NSError(domain: "com.yourapp", code: 101, userInfo: [NSLocalizedDescriptionKey: "Verification ID not found"])))
            return
        }
        
        let credential = PhoneAuthProvider.provider().credential(withVerificationID: verificationID, verificationCode: otp)
        
        auth.signIn(with: credential) { (authResult, error) in
            if let error = error {
                completion(.failure(error))
                return
            }
            
            if let authResult = authResult {
                completion(.success(authResult))
            }
        }
    }
    
    // Function to sign the user out
    func signOut() {
        do {
            try auth.signOut()
        } catch {
            print("Error signing out: \(error.localizedDescription)")
        }
    }
}


