//
//  DesignableExtensions.swift
//  FirstFaceApp
//
//  Created by Maroofff  on 05/09/24.
//

import Foundation
import UIKit
import ObjectiveC

@IBDesignable
class AdaptiveHeightConstraint: NSLayoutConstraint {

    // Explicit height for iPhone
    @IBInspectable var iPhoneHeight: CGFloat = 0.0

    // Explicit height for iPad
    @IBInspectable var iPadHeight: CGFloat = 0.0

    // Optional minimum height, defaults to the original constant if not set
    @IBInspectable var minimumHeight: CGFloat = 0.0

    override func awakeFromNib() {
        super.awakeFromNib()
        
        // If no minimum height is provided, use the original constant
        if minimumHeight == 0 {
            minimumHeight = self.constant
        }

        adjustHeightConstraint()
    }

    private func adjustHeightConstraint() {
        // Determine the height based on the device type
        let newHeight: CGFloat
        if UIDevice.current.userInterfaceIdiom == .pad {
            newHeight = iPadHeight > 0 ? iPadHeight : self.constant
        } else {
            newHeight = iPhoneHeight > 0 ? iPhoneHeight : self.constant
        }

        // Ensure the height is not smaller than the minimum height
        self.constant = max(newHeight, minimumHeight)
    }

//    func layoutSubviews() {
//        self.layoutSubviews()
//        adjustHeightConstraint()
//    }
}


@IBDesignable
class ProportionalHeightConstraint: NSLayoutConstraint {

    // Proportion of the screen height
    @IBInspectable var proportion: CGFloat = 1.0
    
    // Optional minimum height, defaults to the current constant if not set
    @IBInspectable var minimumHeight: CGFloat = 0.0

    override func awakeFromNib() {
        super.awakeFromNib()
        // If no minimum height is provided in Interface Builder, use the current constant
        if minimumHeight == 0 {
            minimumHeight = self.constant
        }
        adjustHeightConstraint()
    }

    private func adjustHeightConstraint() {
        // Access the main window's height
        if let screenHeight = UIApplication.shared.windows.first?.frame.height {
            // Calculate the proportional height
            let proportionalHeight = screenHeight * proportion
            
            // Ensure that the height is not smaller than the minimum height (either set or original constant)
            self.constant = max(proportionalHeight, minimumHeight)
        }
    }
}

@IBDesignable
class ProportionalWidthConstraint: NSLayoutConstraint {

    // Proportion of the screen height
    @IBInspectable var proportion: CGFloat = 1.0

    override func awakeFromNib() {
        super.awakeFromNib()
        adjustHeightConstraint()
    }

    private func adjustHeightConstraint() {
        // Access the main window's height
        if let screenHeight = UIApplication.shared.windows.first?.frame.width {
            // Adjust the constant of the height constraint based on the proportion of the screen's height
            self.constant = screenHeight * proportion
        }
    }
}

@IBDesignable
extension UITextField {

    override open func awakeFromNib() {
        super.awakeFromNib()
        adjustFontSizeForDevice()
    }

    override open func prepareForInterfaceBuilder() {
        super.prepareForInterfaceBuilder()
        adjustFontSizeForDevice()
    }

    private func adjustFontSizeForDevice() {
        if UIDevice.current.userInterfaceIdiom == .pad {
            self.font = self.font?.withSize((self.font?.pointSize ?? 17) * 1.5)
        }
    }
}

@IBDesignable
extension UITextView {

    override open func awakeFromNib() {
        super.awakeFromNib()
        adjustFontSizeForDevice()
    }

    override open func prepareForInterfaceBuilder() {
        super.prepareForInterfaceBuilder()
        adjustFontSizeForDevice()
    }

    private func adjustFontSizeForDevice() {
        if UIDevice.current.userInterfaceIdiom == .pad {
            self.font = self.font?.withSize((self.font?.pointSize ?? 17) * 1.5)
        }
    }
}

@IBDesignable
extension UIButton {

    override open func awakeFromNib() {
        super.awakeFromNib()
        adjustFontSizeForDevice()
    }

    override open func prepareForInterfaceBuilder() {
        super.prepareForInterfaceBuilder()
        adjustFontSizeForDevice()
    }

    private func adjustFontSizeForDevice() {
        if UIDevice.current.userInterfaceIdiom == .pad {
            self.titleLabel?.font = self.titleLabel?.font.withSize((self.titleLabel?.font.pointSize ?? 17) * 1.5)
            print("size-----",titleLabel?.font.pointSize ?? 0.0,"button-size-----")
        } else {
            self.titleLabel?.font = self.titleLabel?.font.withSize(self.titleLabel?.font.pointSize ?? 17.0)
        }
    }
}

@IBDesignable
extension UILabel {

    // Associated keys for custom properties
    private struct AssociatedKeys {
        static var iPadFontSize = "iPadFontSize"
//        static var useDeviceSpecificFont = "useDeviceSpecificFont"
    }

    // Computed property for the iPad font size using associated objects
    @IBInspectable var iPadFontSize: CGFloat {
        get {
            return objc_getAssociatedObject(self, &AssociatedKeys.iPadFontSize) as? CGFloat ?? 0
        }
        set {
            objc_setAssociatedObject(self, &AssociatedKeys.iPadFontSize, newValue, .OBJC_ASSOCIATION_RETAIN_NONATOMIC)
            adjustFontSizeForDevice()
        }
    }

    // Computed property for whether to use device-specific font sizes
//    @IBInspectable var useDeviceSpecificFont: Bool {
//        get {
//            return objc_getAssociatedObject(self, &AssociatedKeys.useDeviceSpecificFont) as? Bool ?? true
//        }
//        set {
//            objc_setAssociatedObject(self, &AssociatedKeys.useDeviceSpecificFont, newValue, .OBJC_ASSOCIATION_RETAIN_NONATOMIC)
//            adjustFontSizeForDevice()
//        }
//    }

    override open func awakeFromNib() {
        super.awakeFromNib()
        adjustFontSizeForDevice()
    }

    override open func prepareForInterfaceBuilder() {
        super.prepareForInterfaceBuilder()
        adjustFontSizeForDevice()
    }

    private func adjustFontSizeForDevice() {
        // If useDeviceSpecificFont is false, do nothing and use the current font size
//        guard useDeviceSpecificFont else { return }

        // If on iPad and useDeviceSpecificFont is true, adjust the font size
        if UIDevice.current.userInterfaceIdiom == .pad {
            // If iPadFontSize is set (greater than 0), use it; otherwise, use 1.5x the default size
            if iPadFontSize > 0 {
                self.font = self.font.withSize(iPadFontSize)
            } else {
                self.font = self.font.withSize(self.font.pointSize * 1.5)
            }
        }
    }
}


@IBDesignable
class ProportionalHeightConstraintWithSuperview: NSLayoutConstraint {

    // This property will allow you to set the proportion in Interface Builder
    @IBInspectable var proportion: CGFloat = 1.0

    override func awakeFromNib() {
        super.awakeFromNib()
        adjustHeightConstraint()
    }

    private func adjustHeightConstraint() {
        guard let firstItem = self.firstItem as? UIView else { return }
        if let superviewHeight = firstItem.superview?.frame.height {
            // Adjust the constant of the height constraint based on the proportion of the superview's height
            self.constant = superviewHeight * proportion
        }
    }
}

@IBDesignable
class RoundedTopCornersView: UIView {
    
    // Corner radius property, configurable in Interface Builder
    @IBInspectable var topCornerRadius: CGFloat = 0 {
        didSet {
            updateCornerRadius()
        }
    }
    
    // MARK: - Initialization
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupView()
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setupView()
    }
    
    override func layoutSubviews() {
        super.layoutSubviews()
        updateCornerRadius()
    }
    
    // MARK: - Setup
    private func setupView() {
        clipsToBounds = true // Ensures subviews respect the rounded corners
    }
    
    private func updateCornerRadius() {
        // Create a rounded path for the top-left and top-right corners
        let path = UIBezierPath(
            roundedRect: bounds,
            byRoundingCorners: [.topLeft, .topRight],
            cornerRadii: CGSize(width: topCornerRadius, height: topCornerRadius)
        )
        
        // Apply the path to the view's layer
        let mask = CAShapeLayer()
        mask.path = path.cgPath
        layer.mask = mask
    }
}

@IBDesignable
class DynamicBorderView: UIView {
    
    @IBInspectable public override var borderWidth: CGFloat {
        didSet {
            self.layer.borderWidth = borderWidth
        }
    }

    @IBInspectable public override var borderColor: UIColor? {
        didSet {
            updateBorderColor()
        }
    }
    
    // Update the border color dynamically based on the current trait collection
    private func updateBorderColor() {
        if let color = borderColor {
            self.layer.borderColor = color.cgColor
        }
    }
    
    override func traitCollectionDidChange(_ previousTraitCollection: UITraitCollection?) {
        super.traitCollectionDidChange(previousTraitCollection)
        
        if self.traitCollection.hasDifferentColorAppearance(comparedTo: previousTraitCollection) {
            if self.traitCollection.userInterfaceStyle == .dark {
                print("Switched to Dark Mode")
                    // Handle dark mode appearance changes
                borderColor = .get_custom_color(with: .label_color_1)
            } else {
                print("Switched to Light Mode")
                    // Handle light mode appearance changes
                borderColor = .get_custom_color(with: .label_color_1)
            }
            updateBorderColor()
        }
//        // Check if the user interface style has changed
//        if previousTraitCollection?.userInterfaceStyle != traitCollection.userInterfaceStyle {
//            updateBorderColor()
//        }
    }
}

//@IBDesignable
//class DynamicBorderButton: UIButton {
//    
//    @IBInspectable public override var borderWidth: CGFloat {
//        didSet {
//            self.layer.borderWidth = borderWidth
//        }
//    }
//
//    @IBInspectable public override var borderColor: UIColor? {
//        didSet {
//            updateBorderColor()
//        }
//    }
//    
//    // Update the border color dynamically based on the current trait collection
//    private func updateBorderColor() {
//        if let color = borderColor {
//            self.layer.borderColor = color.cgColor
//        }
//    }
//    
//    override func traitCollectionDidChange(_ previousTraitCollection: UITraitCollection?) {
//        super.traitCollectionDidChange(previousTraitCollection)
//        
//        if self.traitCollection.hasDifferentColorAppearance(comparedTo: previousTraitCollection) {
//            if self.traitCollection.userInterfaceStyle == .dark {
//                print("Switched to Dark Mode")
//                    // Handle dark mode appearance changes
//                borderColor = .get_custom_color(with: .bar_tint)
//            } else {
//                print("Switched to Light Mode")
//                    // Handle light mode appearance changes
//                borderColor = .get_custom_color(with: .bar_tint)
//            }
//            updateBorderColor()
//        }
////        // Check if the user interface style has changed
////        if previousTraitCollection?.userInterfaceStyle != traitCollection.userInterfaceStyle {
////            updateBorderColor()
////        }
//    }
//}
