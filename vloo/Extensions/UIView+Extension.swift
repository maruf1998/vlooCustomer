//
//  UIView+Extension.swift
//  FirstFaceApp
//
//  Created by Maroofff  on 26/02/24.
//

import Foundation
import UIKit
import Toast_Swift

extension UIView {
    
    public func addBorder(color: UIColor, borderWidth: CGFloat, view:UIView) {
        view.layer.borderColor = color.cgColor
        view.layer.borderWidth = borderWidth
    }
    
    public func addshadow(opacity: Float, borderWidth: CGFloat, view:UIView) {
        view.layer.shadowOffset = CGSize(width: borderWidth, height: borderWidth)
        view.layer.shadowOpacity = opacity
        view.layer.shadowRadius = 2
        view.layer.shadowColor = UIColor.darkGray.cgColor
    }
    
    public func makeround( view:UIView) {
        view.clipsToBounds = true
        view.layer.cornerRadius = view.frame.size.width/2
    }
    
    func addRightBorder(color: UIColor, borderWidth: CGFloat, width: CGFloat, height: CGFloat) {
        let border = UIView()
        border.backgroundColor = color
        border.autoresizingMask = [UIView.AutoresizingMask.flexibleHeight, UIView.AutoresizingMask.flexibleLeftMargin]
        border.frame = CGRect(x: width - borderWidth, y: 0, width: borderWidth, height: height)
        self.addSubview(border)
    }
    
    public func requiredHeight(view:UILabel) -> CGFloat{
        view.numberOfLines = 0
        view.lineBreakMode = NSLineBreakMode.byWordWrapping
        view.sizeToFit()
        return view.frame.height
    }
    
    func addTopBorder(color: UIColor, borderWidth: CGFloat, width: CGFloat, height: CGFloat) {
        let border = UIView()
        border.backgroundColor = color
        border.autoresizingMask = [UIView.AutoresizingMask.flexibleWidth, UIView.AutoresizingMask.flexibleBottomMargin]
        border.frame = CGRect(x: 0, y: 0, width: self.frame.size.width, height: height)
        self.addSubview(border)
    }
    
    func offsetFrom(date:String, format: String) -> String {
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = format
        let dateObj = dateFormatter.date(from: date)
        
        let datecur = Date()
        
        var difference = Calendar.current.dateComponents([.day, .hour, .minute, .second , .weekOfMonth], from: dateObj!, to: datecur)
        
        let weeks = difference.weekOfMonth
        let days = difference.day
        let hours = difference.hour
        let min = difference.minute
        let sec = difference.second
        
        var timeAgo = String()
        
        if (sec! > 0){
            if (sec! > 1)
            {
                timeAgo = "\(sec!)S Ago"
                
            } else {
                timeAgo = "\(sec!)S Ago"
            }
        }
        
        if (min! > 0){
            if (min! > 1) {
                timeAgo = "\(min!)M Ago"
            } else {
                timeAgo = "\(min!)M Ago"
            }
        }
        
        if(hours! > 0){
            if (hours! > 1) {
                timeAgo = "\(hours!)h Ago"
            } else {
                timeAgo = "\(hours!)h Ago"
            }
        }
        
        if (days! > 0) {
            if (days! > 1) {
                timeAgo = "\(days!)d Ago"
            } else {
                timeAgo = "\(days!)d Ago"
            }
        }
        
        if(weeks! > 0){
            var strSec = String()
            strSec = "\(weeks!)"
            timeAgo = strSec + "w Ago"
            if (weeks! > 1) {
                // timeAgo =  String(describing: weeks) + "w Ago"
            } else {
                
                // timeAgo = String(describing: weeks) + "w Ago"
            }
        }
        
        print("timeAgo is===> \(timeAgo)")
        return timeAgo;
    }
    func getTimeFromSecond (seconds:Int) -> String
    {
        
        if seconds < 60 {
            return "\(seconds)" + "" + "S Ago"
        }
        else if seconds < 3600 {
            return "\(seconds/60)" + "" + "M Ago"
        }
        else if seconds < 86400 {
            return "\(seconds/3600)" + "" + "h Ago"
        }
        else if seconds < 604800 {
            return "\(seconds/86400)" + "" + "D Ago"
        }
        else  {
            return "\(seconds/604800)" + "" + "W Ago"
        }
        
    }
    
    fileprivate typealias Action = (() -> Void)?
    fileprivate struct AssociatedObjectKeys {
        static var tapGestureRecognizer = "MediaViewerAssociatedObjectKey_mediaViewer"
    }
    
    public func addTapGestureRecognizer(touches: Int = 1, action: (() -> Void)?) {
        let gesture = UITapGestureRecognizer(target: self, action: #selector(self.tapGestureHanldeAction))
        gesture.numberOfTapsRequired = touches
        self.tapGestureRecognizerAction = action
        self.isUserInteractionEnabled = true
        self.addGestureRecognizer(gesture)
    }
    
    //------------------------------------------------------
    
    fileprivate var tapGestureRecognizerAction: Action? {
        set {
            if let newValue = newValue {
                // Computed properties get stored as associated objects
                objc_setAssociatedObject(self, &AssociatedObjectKeys.tapGestureRecognizer, newValue, objc_AssociationPolicy.OBJC_ASSOCIATION_RETAIN)
            }
        }
        get {
            let tapGestureRecognizerActionInstance = objc_getAssociatedObject(self, &AssociatedObjectKeys.tapGestureRecognizer) as? Action
         return tapGestureRecognizerActionInstance
        }
    }
    
    //------------------------------------------------------
    
    @objc func tapGestureHanldeAction() {
        if let action = self.tapGestureRecognizerAction {
            action?()
        } else {
            print("no action")
        }
    }
    
    func dropShadow(scale: Bool = true) {
        layer.masksToBounds = false
        layer.shadowColor = UIColor.black.cgColor
        layer.shadowOpacity = 0.2
        layer.shadowOffset = .zero
        layer.shadowRadius = 15
        
        layer.shouldRasterize = true
        layer.rasterizationScale = scale ? UIScreen.main.scale : 1
    }
    
    private struct AssociatedKeys {
        static var tapAreaViewKey = "tapAreaViewKey"
    }
    
    var tapAreaView: UIView {
        get {
            if let view = objc_getAssociatedObject(self, &AssociatedKeys.tapAreaViewKey) as? UIView {
                return view
            } else {
                let tapAreaView = UIView()
                tapAreaView.backgroundColor = .clear
                tapAreaView.isUserInteractionEnabled = true
                self.addSubview(tapAreaView)
                
                // Set the frame or constraints to cover the top 54 px of the main view
                tapAreaView.translatesAutoresizingMaskIntoConstraints = false
                NSLayoutConstraint.activate([
                    tapAreaView.topAnchor.constraint(equalTo: self.topAnchor),
                    tapAreaView.leadingAnchor.constraint(equalTo: self.leadingAnchor),
                    tapAreaView.trailingAnchor.constraint(equalTo: self.trailingAnchor),
                    tapAreaView.heightAnchor.constraint(equalToConstant: 54)
                ])
                
                objc_setAssociatedObject(self, &AssociatedKeys.tapAreaViewKey, tapAreaView, .OBJC_ASSOCIATION_RETAIN_NONATOMIC)
                
                return tapAreaView
            }
        }
    }
    
    func addTapGestureToTopArea(action: @escaping () -> Void) {
        tapAreaView.addTapGestureRecognizer {
            action()
        }
    }
    
    func elevate(_ elevation: Double,
                 shadowColor : UIColor = .black,
                 opacity : Float = 0.3) {
        self.layer.masksToBounds = false
        self.layer.shouldRasterize = true
        self.layer.rasterizationScale = UIScreen.main.scale
        self.layer.shadowColor = shadowColor.cgColor
        self.layer.shadowOffset = CGSize(width: 0, height: elevation)
        self.layer.shadowRadius = abs(elevation > 0 ? CGFloat(elevation) : -CGFloat(elevation))
        self.layer.shadowOpacity = opacity
    }
}

//MARK: - NSObject -

extension NSObject {
    
    func setFontStyle(_ fontName: CONSTANT.FONT, fontSize: CONSTANT.FONTSIZE, fontColor: CONSTANT.COLOR, isAspectRasio : Bool = true)  {
        switch self {
        case is UITextField:
            (self as! UITextField).textColor = fontColor.colorValue
            if isAspectRasio {
                (self as! UITextField).font = UIFont(name: fontName.rawValue, size: fontSize.floatValue * kWidthAspectRasio)
            } else {
                (self as! UITextField).font = UIFont(name: fontName.rawValue, size: fontSize.floatValue)
            }
            break
            
        case is UITextView:
            (self as! UITextView).textColor = fontColor.colorValue
            if isAspectRasio {
                (self as! UITextView).font = UIFont(name: fontName.rawValue, size: fontSize.floatValue * kWidthAspectRasio)
            } else {
                (self as! UITextView).font = UIFont(name: fontName.rawValue, size: fontSize.floatValue)
            }
            break
            
        case is UILabel:
            (self as! UILabel).textColor = fontColor.colorValue
            if isAspectRasio {
                (self as! UILabel).font = UIFont(name: fontName.rawValue, size: fontSize.floatValue * kWidthAspectRasio)
            } else {
                (self as! UILabel).font = UIFont(name: fontName.rawValue, size: fontSize.floatValue)
            }
            break
            
        case is UIButton:
            (self as! UIButton).setTitleColor(fontColor.colorValue, for: .normal)
            if isAspectRasio {
                (self as! UIButton).titleLabel!.font = UIFont(name: fontName.rawValue, size: fontSize.floatValue * kWidthAspectRasio)
            } else {
                (self as! UIButton).titleLabel!.font = UIFont(name: fontName.rawValue, size: fontSize.floatValue)
            }
            break
            
        default:
            break
        }
    }
}

//extension UITableView {
//
//    public override var intrinsicContentSize: CGSize {
//        layoutIfNeeded()
//        return contentSize
//    }
//
//    public override var contentSize: CGSize {
//        didSet {
//            invalidateIntrinsicContentSize()
//        }
//    }
//
//}

extension UITextField {
    // This function allows you to perform some action when an event happens on the UITextField.
    func performActionOnEvent(event: UIControl.Event, action: @escaping (UITextField) -> Void) {
        self.addTarget(self, action: #selector(handleAction), for: event)
        self.actionHandler = action
    }
    
    // A stored property to hold the action closure
    private struct AssociatedKeys {
        static var actionHandlerKey = "actionHandlerKey"
    }
    
    private var actionHandler: ((UITextField) -> Void)? {
        get {
            return objc_getAssociatedObject(self, &AssociatedKeys.actionHandlerKey) as? ((UITextField) -> Void)
        }
        set {
            objc_setAssociatedObject(self, &AssociatedKeys.actionHandlerKey, newValue, .OBJC_ASSOCIATION_RETAIN_NONATOMIC)
        }
    }
    
    @objc private func handleAction() {
        if let action = actionHandler {
            action(self)
        }
    }
}

@IBDesignable
class RoundImageView: UIImageView {
    
    @IBInspectable var isCircular: Bool = true {
        didSet {
            updateCornerRadius()
        }
    }
    
    override func layoutSubviews() {
        super.layoutSubviews()
        updateCornerRadius()
    }
    
    private func updateCornerRadius() {
        if isCircular {
            layer.cornerRadius = min(bounds.width, bounds.height) / 2
            layer.masksToBounds = true
        } else {
            layer.cornerRadius = 0
        }
    }
}

@IBDesignable
class RoundedButtonView: UIButton {
    
    @IBInspectable var isCircular: Bool = true {
        didSet {
            updateCornerRadius()
        }
    }
    
    override func layoutSubviews() {
        super.layoutSubviews()
        updateCornerRadius()
    }
    
    private func updateCornerRadius() {
        if isCircular {
            layer.cornerRadius = min(bounds.width, bounds.height) / 2
            layer.masksToBounds = true
        } else {
            layer.cornerRadius = 0
        }
    }
}

@IBDesignable
class RoundedView: UIView {
    
    @IBInspectable var isCircular: Bool = true {
        didSet {
            updateCornerRadius()
        }
    }
    
    override func layoutSubviews() {
        super.layoutSubviews()
        updateCornerRadius()
    }
    
    private func updateCornerRadius() {
        if isCircular {
            layer.cornerRadius = min(bounds.width, bounds.height) / 2
            layer.masksToBounds = true
        } else {
            layer.cornerRadius = 0
        }
    }
}

@IBDesignable
class AdaptiveLayoutConstraint: NSLayoutConstraint {
    
    @IBInspectable var iPhoneConstant: CGFloat = 0 {
        didSet {
            updateConstant()
        }
    }
    
    @IBInspectable var iPadConstant: CGFloat = 0 {
        didSet {
            updateConstant()
        }
    }
    
    override func awakeFromNib() {
        super.awakeFromNib()
        updateConstant()
    }
    
    private func updateConstant() {
        if UIDevice.current.userInterfaceIdiom == .phone {
            self.constant = iPhoneConstant
        } else if UIDevice.current.userInterfaceIdiom == .pad {
            self.constant = iPadConstant
        }
    }
}
