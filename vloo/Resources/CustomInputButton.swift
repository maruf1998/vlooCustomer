//
//  CustomInputButton.swift
//  FirstFaceApp
//
//  Created by Maroofff  on 16/04/24.
//

import UIKit

class CustomInputButton: UIButton {
    // Create a custom input view property
    private var customInputView: UIView?
    var customInputAccessoryView: UIView? // Custom input accessory view
        
        
    // Override inputAccessoryView property
    override var inputAccessoryView: UIView? {
        return customInputAccessoryView
    }

    // Override the inputView property to return the custom input view
    override var inputView: UIView? {
        get {
            return customInputView
        }
        set {
            // Assign the custom input view
            customInputView = newValue
        }
    }
}
