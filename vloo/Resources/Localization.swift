//
//  Localization.swift
//  SellBuy
//
//  Created by kishan kasundra on 10/07/21.
//  Copyright © 2021 StarkTechnolabs. All rights reserved.
//

import Foundation
import UIKit


enum localizationLang: String
{
    case english = "en"
    case arabic = "ar"
    case bangla = "bn"
}

var selectedLanguage = localizationLang.english.rawValue
let path = Bundle.main.path(forResource: selectedLanguage, ofType: "lproj")
var bundle = Bundle(path: path!)!

func changeLanguage(_ language: String) {
    
    if (language == localizationLang.english.rawValue || language == localizationLang.arabic.rawValue || language == localizationLang.bangla.rawValue) {
        UserDefaults.standard.set(language, forKey: CONSTANT.KEY.APP_LANGUAGE)
        UserDefaults.standard.synchronize()
        let path = Bundle.main.path(forResource: language, ofType: "lproj")
        bundle = Bundle(path: path!)!
    }

}


extension String {
    
    var localized: String {
        return NSLocalizedString(self, tableName: nil, bundle: bundle, value: self, comment: "")
    }
}


public extension UILabel {

    @IBInspectable var localizedText: String? {
        get {
            return text
        }
        set {
            text = NSLocalizedString(newValue?.localized ?? "", comment: "")
        }
    }

}


extension UITextField {
    @IBInspectable public var localisedPlaceholder: String {
        get { return self.placeholder ?? "" }
        set {
            self.placeholder = NSLocalizedString(newValue.localized, comment: "")
            
            // Change alignment based on current language direction
            if UserDefaults.standard.value(forKey: CONSTANT.KEY.APP_LANGUAGE) as! String == "ar" {
                self.textAlignment = .right
                self.semanticContentAttribute = .forceRightToLeft
            } else {
                self.textAlignment = .left
                self.semanticContentAttribute = .forceLeftToRight
            }
        }
    }
}


extension UIButton {
    @IBInspectable public var localizedNormalTitle: String {
        get { return title(for:.normal) ?? "" }
        set {
            self.setTitle( newValue.localized, for:.normal)
        }
    }
    
    @IBInspectable public var localizedBackArrow: Bool {
        get { return true } // just to make IBInspectable work
        set {
            if newValue {
                if UserDefaults.standard.value(forKey: CONSTANT.KEY.APP_LANGUAGE) as? String == "ar" {
                    // RTL → Show right arrow
                    self.setImage(UIImage(named: "Arrow - Right"), for: .normal)
                    self.semanticContentAttribute = .forceRightToLeft
                } else {
                    // LTR → Show left arrow
                    self.setImage(UIImage(named: "Arrow - Left"), for: .normal)
                    self.semanticContentAttribute = .forceLeftToRight
                }
            }
        }
    }
    
    
}

func strArrayToLocalisation(_ list: [String]) -> [String] {
    return list.map({ return $0.localized})
}



extension UICollectionView {
    @IBInspectable public var localizedDirection: Bool {
        get { return true } // not really needed, just to satisfy compiler
        set {
            if UserDefaults.standard.value(forKey: CONSTANT.KEY.APP_LANGUAGE) as? String == "ar" {
                self.semanticContentAttribute = .forceRightToLeft
            } else {
                self.semanticContentAttribute = .forceLeftToRight
            }
        }
    }
}



extension UIImageView {
    
    @IBInspectable public var localizedArrow: Bool {
        get { return true }
        set {
            if newValue {
                if UserDefaults.standard.value(forKey: CONSTANT.KEY.APP_LANGUAGE) as? String == "ar" {
                    self.image = UIImage(named: "chevron_right_1")
                    self.semanticContentAttribute = .forceRightToLeft
                } else {
                    self.image = UIImage(named: "chevron_right")
                    self.semanticContentAttribute = .forceLeftToRight
                }
            }
        }
    }
}


extension UITextView {
    @IBInspectable public var localizedAlignment: Bool {
        get { return true } // just to make IBInspectable work
        set {
            if newValue {
                if UserDefaults.standard.value(forKey: CONSTANT.KEY.APP_LANGUAGE) as? String == "ar" {
                    self.textAlignment = .right
                    self.semanticContentAttribute = .forceRightToLeft
                } else {
                    self.textAlignment = .left
                    self.semanticContentAttribute = .forceLeftToRight
                }
            }
        }
    }
}
