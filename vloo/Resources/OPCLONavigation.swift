//
//  OPCLONavigation.swift
//  OPCLO
//
//  Created by Azhar Shaikh on 11/23/19.
//  Copyright © 2019 ITCPU020. All rights reserved.
//

import Foundation
import UIKit


class OPCLONavigation: UIView {
    
    var size = 100.00
    override init(frame: CGRect)
    {
        super.init(frame: frame)
        setupView()
    }
    
    required init?(coder aDecoder: NSCoder)
    {
        super.init(coder: aDecoder)
        setupView()
    }
    
    private func setupView()
    {
        
        if UIDevice.current.hasNotch {
            size = 100.0
            for constraint in self.constraints
            {
                if constraint.identifier == "NavigationConstraints"
                {
                    constraint.constant = CGFloat(100.0)
                }
            }
            self.layoutIfNeeded()
        } else {
            size = 64.00
            for constraint in self.constraints
            {
                if constraint.identifier == "NavigationConstraints"
                {
                    constraint.constant = CGFloat(size)
                }
            }
            self.layoutIfNeeded()
        }
        
        

    }
    override class var requiresConstraintBasedLayout: Bool
    {
        return true
    }
}


struct ScreenConsants {
    
    struct ScreenSize
    {
        static let SCREEN_WIDTH         = UIScreen.main.bounds.size.width
        static let SCREEN_HEIGHT        = UIScreen.main.bounds.size.height
        static let SCREEN_MAX_LENGTH    = max(ScreenSize.SCREEN_WIDTH, ScreenSize.SCREEN_HEIGHT)
        static let SCREEN_MIN_LENGTH    = min(ScreenSize.SCREEN_WIDTH, ScreenSize.SCREEN_HEIGHT)
    }
    
    struct DeviceType
    {
        static let IS_IPHONE_4_OR_LESS  =  UIDevice.current.userInterfaceIdiom == .phone && ScreenSize.SCREEN_MAX_LENGTH < 568.0
        
        static let IS_IPHONE_5          = UIDevice.current.userInterfaceIdiom == .phone && ScreenSize.SCREEN_MAX_LENGTH == 568.0
        
        static let IS_IPHONE_678s       = UIDevice.current.userInterfaceIdiom == .phone && ScreenSize.SCREEN_MAX_LENGTH == 667.0
        
        static let IS_IPHONE_678P       = UIDevice.current.userInterfaceIdiom == .phone && ScreenSize.SCREEN_MAX_LENGTH == 736.0
        
        static let IS_IPHONEX           = UIDevice.current.userInterfaceIdiom == .phone && ScreenSize.SCREEN_MAX_LENGTH == 812.0
        static let IS_IPHONEXR           = UIDevice.current.userInterfaceIdiom == .phone && ScreenSize.SCREEN_MAX_LENGTH == 896.0
        static let IS_IPHONEXS           = UIDevice.current.userInterfaceIdiom == .phone && ScreenSize.SCREEN_MAX_LENGTH == 812.0
        static let IS_IPHONEXSMAX           = UIDevice.current.userInterfaceIdiom == .phone && ScreenSize.SCREEN_MAX_LENGTH == 896.0
        
        static let IS_IPADPRO97         = UIDevice.current.userInterfaceIdiom == .pad && ScreenSize.SCREEN_MAX_LENGTH == 1024.0
        
        static let IS_IPADPRO105        = UIDevice.current.userInterfaceIdiom == .pad && ScreenSize.SCREEN_MAX_LENGTH == 1112.0
        
        static let IS_IPADPRO129        = UIDevice.current.userInterfaceIdiom == .pad && ScreenSize.SCREEN_MAX_LENGTH == 1366.0
        
        static let IS_IPAD              = UIDevice.current.userInterfaceIdiom == .pad
    }
}
extension UIDevice {
    var hasNotch: Bool {
        let bottom = UIApplication.shared.keyWindow?.safeAreaInsets.bottom ?? 0
        return bottom > 0
    }
}



