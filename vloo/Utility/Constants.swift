//
//  Constants.swift
//  FirstFaceApp
//
//  Created by Maroofff  on 23/02/24.
//

import Foundation
import UIKit
import SwiftyJSON

let defaults = UserDefaults.standard

let kScreenWidth : CGFloat = UIScreen.main.bounds.width
let kScreenHeight : CGFloat = UIScreen.main.bounds.height
let kHeightAspectRasio = kScreenHeight / 568
let kWidthAspectRasio = kScreenWidth / 320

struct CONSTANT {
    struct USERDEFAULTS {
        static let user_info = "user_info"
        static let token = "Token"
    }
    
    //------------------------------------------------------
    
    struct KEY {
        static let is_booked = "is_booked"
        static let APP_LANGUAGE = "language"
    }
    
    struct DeviceType {
        static let type = "ios"
    }
    
    //------------------------------------------------------
    
    struct STRING {
        static let AppName  = "vloo"
        static let Yes = "Yes"
        static let No = "No"
        static let Ok = "Ok"
        static let Cancel = "Cancel"
        static let Confirm = "Confirm"
        static let Enable = "Enable"
        
        static let WantToLogout = "Are you sure want to logout?"
        static let EnterEmail = "Please enter email"
        static let EnterValidEmail = "Please enter valid email"
    }
    
    //------------------------------------------------------
    
    struct URLS {
        static let BASE_URL = "http://40.172.25.131/"
        
//        static let USER_BASE_URL = BASE_URL + "api/user/"
        
        // Auth APIs
        static let LOGIN_API = BASE_URL + "user/login"
        static let CHANGE_PASSWORD_API = BASE_URL + "user/changePassword"
        static let UPDATE_PROFILE_API = BASE_URL + "user/update_user"
        
        // Home APIs
        static let HOME_SCREEN_API = BASE_URL + "user_view/homepage"
        
        static let MASTER_DATA_API = BASE_URL + "user_view/metadata"
        
        // Service APIs
        static let GET_CAR_BRANDS_AND_MODELS_API = BASE_URL + "vehicle/carModelAndCarBrandsWithModels"
        static let GET_MY_CARS_API = BASE_URL + "vehicle/getMyCars"
        static let CARS_API = BASE_URL + "user_view/user_add_car"
        static let GET_ALL_SERVICES_API = BASE_URL + "vehicle/getServicePlan"
        static let GET_EXTRAS_API = BASE_URL + "user_view/user_extras_list"
        static let GET_SERVICE_DETAIL_API = BASE_URL + "carService/servicePlanDetails"
        static let GET_SERVICE_TIMESLOT_API = BASE_URL + "user_view/available_slots"
        static let GET_SERVICE_REVIEWS_API = BASE_URL + "user_view/service_review_list"
        static let GET_SUBSCRIPTION_PLANS_API = "http://40.172.25.131:3000/admin/subscriptionPlan/getSubscriptionPlans"
        
//        static let ADD_SERVICE
        static let ADDRESS_API = BASE_URL + "user_view/add_address"
        static let SERVICE_BOOKING_API = BASE_URL + "user_view/user_booking_request"
        static let GENERATE_PAYMENT_INTENT_API = BASE_URL + "user_view/payment_initiat"
        static let BOOKING_LIST_API = BASE_URL + "user_view/user_order_list"
        static let COMPLETE_SERVICE_API = BASE_URL + "user_view/user_complete_service"
        static let ADD_RATING_API = BASE_URL + "user_view/user_service_review"
        
        static let CONTACT_US_API = BASE_URL + "user_view/user_contact_us"
        static let SUPPORT_INBOX_API = BASE_URL + "user_view/admin_chat_list"
        
        static let NOTIFICATIONS_API = BASE_URL + "user_view/notification_list"
        
        static let CHANGE_LANGUAGE_API = BASE_URL + "user_view/change_language"
        
    }
    
    //------------------------------------------------------
    
    enum AlertButtonType {
        case OnlyOk
        case OkCancel
        case YesNo
        case ConfirmCancel
        case EnableCancel
    }
    
    //------------------------------------------------------
    
    enum FONT : String {
        case BeVietnamProBold      = "BeVietnamPro-Bold"
        case BeVietnamProSemiBold  = "BeVietnamPro-SemiBold"
        case BeVietnamProRegular   = "BeVietnamPro-Regular"
        case BeVietnamProMedium    = "BeVietnamPro-Medium"
        case BeVietnamProLight     = "BeVietnamPro-Light"
    }
    
    //------------------------------------------------------
    
    enum FONTSIZE : String {
        
        case FontSize08
        case FontSize10
        case FontSize12
        case FontSize14
        case FontSize16
        case FontSize18
        case FontSize20
        case FontSize22
        case FontSize24
        case FontSize26
        case FontSize28
        case FontSize32
        case FontSize34
        case FontSize40
        case FontSize15
        var floatValue : CGFloat {
            switch self {
            case .FontSize08: return 8.0
            case .FontSize10: return 10.0
            case .FontSize12: return 12.0
            case .FontSize14: return 14.0
            case .FontSize16: return 16.0
            case .FontSize18: return 18.0
            case .FontSize20: return 20.0
            case .FontSize22: return 22.0
            case .FontSize24: return 24.0
            case .FontSize26: return 26.0
            case .FontSize28: return 28.0
            case .FontSize32: return 32.0
            case .FontSize34: return 36.0
            case .FontSize40: return 40.0
            case .FontSize15: return 15.0
            }
        }
    }
    
    //------------------------------------------------------
    
    enum COLOR : String {
        case Clear
        case White
        case Black
        case Gray
        case GrayDark
        case Blue
        case label_color_1
        case main_bg
        case button_bg
        case bar_tint
        case label_color_green_red
        case splash_bg
        case textfield_bg_2
        case timeSlotBorder
        case timeSlotText
        case progress_track_color
        case BlockedSlot
        
        var colorValue : UIColor {
            switch self {
                case .Clear          : return UIColor.clear
                case .White          : return UIColor.white
                case .Black          : return UIColor.black
                case .Gray           : return UIColor.gray
                case .GrayDark       : return UIColor.darkGray
                case .Blue           : return UIColor.blue
                case .label_color_1   : return UIColor(named: "label_color_1")!
                case .main_bg        : return UIColor(named: "main_bg")!
                case .button_bg      : return UIColor(named: "button_bg")!
                case .bar_tint       : return UIColor(named: "bar_tint")!
                case .label_color_green_red : return UIColor(named: "label_color_green_red")!
                case .splash_bg    : return UIColor(named: "splash")!
                case .textfield_bg_2 : return UIColor(named: "textfield_bg_2")!
                case .timeSlotBorder : return UIColor(named: "timeSlotBorder")!
                case .timeSlotText : return UIColor(named: "timeSlotText")!
                case .progress_track_color: return UIColor(named: "progress_track_color")!
                case .BlockedSlot: return UIColor(named: "BlockedSlot")!
            }
        }
        
    }
}

//================================================================================

let kAuthStoryboard = UIStoryboard(name: "Auth", bundle: nil)
let kDashboardStoryboard = UIStoryboard(name: "Dashboard", bundle: nil)

let kProgressHUD = ActivityIndicator.shared

let userDefaults = UserDefaults.standard

enum AppStoryboard: String {
    case auth            = "Auth"
    case dashboard        = "Dashboard"
    case side_menu        = "SideMenu"
    case service_detail    = "ServiceDetail"
    case order            = "OrderFlow"
    case location         = "Location"
    case service_list     = "ServiceList"

    var instance: UIStoryboard {
        return UIStoryboard(name: self.rawValue, bundle: Bundle.main)
    }
    
    func viewController<T: UIViewController>(viewControllerClass: T.Type, function: String = #function, line: Int = #line, file: String = #file) -> T {
        let storyboardID = (viewControllerClass as UIViewController.Type).storyboardID
        guard let scene = instance.instantiateViewController(withIdentifier: storyboardID) as? T else {
            fatalError("ViewController with identifier \(storyboardID), not found in \(self.rawValue) Storyboard.\nFile : \(file) \nLine Number : \(line) \nFunction : \(function)")
        }
        return scene
    }
    
    func initialViewController() -> UIViewController? {
        return instance.instantiateInitialViewController()
    }
}

enum Vibration {
    case error
    case success
    case warning
    case light
    case medium
    case heavy
    case selection
    
    func vibrate() {
        
        switch self {
        case .error:
            let generator = UINotificationFeedbackGenerator()
            generator.notificationOccurred(.error)
            
        case .success:
            let generator = UINotificationFeedbackGenerator()
            generator.notificationOccurred(.success)
            
        case .warning:
            let generator = UINotificationFeedbackGenerator()
            generator.notificationOccurred(.warning)
            
        case .light:
            let generator = UIImpactFeedbackGenerator(style: .light)
            generator.impactOccurred()
            
        case .medium:
            let generator = UIImpactFeedbackGenerator(style: .medium)
            generator.impactOccurred()
            
        case .heavy:
            let generator = UIImpactFeedbackGenerator(style: .heavy)
            generator.impactOccurred()
            
        case .selection:
            let generator = UISelectionFeedbackGenerator()
            generator.selectionChanged()
        }
    }
}

//================================================================================

public extension UIDevice {

    static let modelName: String = {
        var systemInfo = utsname()
        uname(&systemInfo)
        let machineMirror = Mirror(reflecting: systemInfo.machine)
        let identifier = machineMirror.children.reduce("") { identifier, element in
            guard let value = element.value as? Int8, value != 0 else { return identifier }
            return identifier + String(UnicodeScalar(UInt8(value)))
        }

        func mapToDevice(identifier: String) -> String { // swiftlint:disable:this cyclomatic_complexity
            #if os(iOS)
            switch identifier {
            case "iPod5,1":                                       return "iPod touch (5th generation)"
            case "iPod7,1":                                       return "iPod touch (6th generation)"
            case "iPod9,1":                                       return "iPod touch (7th generation)"
            case "iPhone3,1", "iPhone3,2", "iPhone3,3":           return "iPhone 4"
            case "iPhone4,1":                                     return "iPhone 4s"
            case "iPhone5,1", "iPhone5,2":                        return "iPhone 5"
            case "iPhone5,3", "iPhone5,4":                        return "iPhone 5c"
            case "iPhone6,1", "iPhone6,2":                        return "iPhone 5s"
            case "iPhone7,2":                                     return "iPhone 6"
            case "iPhone7,1":                                     return "iPhone 6 Plus"
            case "iPhone8,1":                                     return "iPhone 6s"
            case "iPhone8,2":                                     return "iPhone 6s Plus"
            case "iPhone8,4":                                     return "iPhone SE"
            case "iPhone9,1", "iPhone9,3":                        return "iPhone 7"
            case "iPhone9,2", "iPhone9,4":                        return "iPhone 7 Plus"
            case "iPhone10,1", "iPhone10,4":                      return "iPhone 8"
            case "iPhone10,2", "iPhone10,5":                      return "iPhone 8 Plus"
            case "iPhone10,3", "iPhone10,6":                      return "iPhone X"
            case "iPhone11,2":                                    return "iPhone XS"
            case "iPhone11,4", "iPhone11,6":                      return "iPhone XS Max"
            case "iPhone11,8":                                    return "iPhone XR"
            case "iPhone12,1":                                    return "iPhone 11"
            case "iPhone12,3":                                    return "iPhone 11 Pro"
            case "iPhone12,5":                                    return "iPhone 11 Pro Max"
            case "iPhone12,8":                                    return "iPhone SE (2nd generation)"
            case "iPhone13,1":                                    return "iPhone 12 mini"
            case "iPhone13,2":                                    return "iPhone 12"
            case "iPhone13,3":                                    return "iPhone 12 Pro"
            case "iPhone13,4":                                    return "iPhone 12 Pro Max"
            case "iPhone14,4":                                    return "iPhone 13 mini"
            case "iPhone14,5":                                    return "iPhone 13"
            case "iPhone14,2":                                    return "iPhone 13 Pro"
            case "iPhone14,3":                                    return "iPhone 13 Pro Max"
            case "iPad2,1", "iPad2,2", "iPad2,3", "iPad2,4":      return "iPad 2"
            case "iPad3,1", "iPad3,2", "iPad3,3":                 return "iPad (3rd generation)"
            case "iPad3,4", "iPad3,5", "iPad3,6":                 return "iPad (4th generation)"
            case "iPad6,11", "iPad6,12":                          return "iPad (5th generation)"
            case "iPad7,5", "iPad7,6":                            return "iPad (6th generation)"
            case "iPad7,11", "iPad7,12":                          return "iPad (7th generation)"
            case "iPad11,6", "iPad11,7":                          return "iPad (8th generation)"
            case "iPad12,1", "iPad12,2":                          return "iPad (9th generation)"
            case "iPad4,1", "iPad4,2", "iPad4,3":                 return "iPad Air"
            case "iPad5,3", "iPad5,4":                            return "iPad Air 2"
            case "iPad11,3", "iPad11,4":                          return "iPad Air (3rd generation)"
            case "iPad13,1", "iPad13,2":                          return "iPad Air (4th generation)"
            case "iPad2,5", "iPad2,6", "iPad2,7":                 return "iPad mini"
            case "iPad4,4", "iPad4,5", "iPad4,6":                 return "iPad mini 2"
            case "iPad4,7", "iPad4,8", "iPad4,9":                 return "iPad mini 3"
            case "iPad5,1", "iPad5,2":                            return "iPad mini 4"
            case "iPad11,1", "iPad11,2":                          return "iPad mini (5th generation)"
            case "iPad14,1", "iPad14,2":                          return "iPad mini (6th generation)"
            case "iPad6,3", "iPad6,4":                            return "iPad Pro (9.7-inch)"
            case "iPad7,3", "iPad7,4":                            return "iPad Pro (10.5-inch)"
            case "iPad8,1", "iPad8,2", "iPad8,3", "iPad8,4":      return "iPad Pro (11-inch) (1st generation)"
            case "iPad8,9", "iPad8,10":                           return "iPad Pro (11-inch) (2nd generation)"
            case "iPad13,4", "iPad13,5", "iPad13,6", "iPad13,7":  return "iPad Pro (11-inch) (3rd generation)"
            case "iPad6,7", "iPad6,8":                            return "iPad Pro (12.9-inch) (1st generation)"
            case "iPad7,1", "iPad7,2":                            return "iPad Pro (12.9-inch) (2nd generation)"
            case "iPad8,5", "iPad8,6", "iPad8,7", "iPad8,8":      return "iPad Pro (12.9-inch) (3rd generation)"
            case "iPad8,11", "iPad8,12":                          return "iPad Pro (12.9-inch) (4th generation)"
            case "iPad13,8", "iPad13,9", "iPad13,10", "iPad13,11":return "iPad Pro (12.9-inch) (5th generation)"
            case "AppleTV5,3":                                    return "Apple TV"
            case "AppleTV6,2":                                    return "Apple TV 4K"
            case "AudioAccessory1,1":                             return "HomePod"
            case "AudioAccessory5,1":                             return "HomePod mini"
            case "i386", "x86_64", "arm64":                                return "Simulator \(mapToDevice(identifier: ProcessInfo().environment["SIMULATOR_MODEL_IDENTIFIER"] ?? "iOS"))"
            default:                                              return identifier
            }
            #elseif os(tvOS)
            switch identifier {
            case "AppleTV5,3": return "Apple TV 4"
            case "AppleTV6,2": return "Apple TV 4K"
            case "i386", "x86_64": return "Simulator \(mapToDevice(identifier: ProcessInfo().environment["SIMULATOR_MODEL_IDENTIFIER"] ?? "tvOS"))"
            default: return identifier
            }
            #endif
        }

        return mapToDevice(identifier: identifier)
    }()

}

let UserRoles: [String] = [
    "ADD ROLE",
    "Account Manager (P.R.)",
    "Assistant (Designer Team)",
    "Assistant Producer",
    "Audio Designer",
    "Audio Operator",
    "Backstage Manager",
    "Bar Manager",
    "Brand Manager",
    "Catering Manager",
    "Chaperone",
    "Cleaning Manager",
    "Client",
    "Communications",
    "Creative Director",
    "Designer",
    "Designer Relations",
    "Director",
    "DJ",
    "Dresser",
    "Event Coordinator",
    "Event Manager",
    "Executive Assistant",
    "Executive Producer",
    "Exhibition Manager",
    "Front Desk Manager",
    "Front of House Assistant",
    "Front of House Manager",
    "Hair Director",
    "Hair Stylist",
    "Head Dresser",
    "Head Rigger",
    "Head Technician",
    "Head Usher",
    "I.T Manager",
    "In-House Photographer",
    "Lighting Designer",
    "Lighting Operator",
    "Makeup Artist",
    "Makeup Director",
    "Manager (Designer Team)",
    "Marketing Assistant",
    "Marketing Manager",
    "Media Liaison",
    "Media Manager",
    "Model",
    "Model Agent",
    "Model Booker",
    "Model Liaison",
    "Nail Technician",
    "OHS Officer",
    "Operations Manager",
    "P.R Coordinator",
    "P.R Manager",
    "Photographer",
    "Producer",
    "Production Coordinator",
    "Production Manager",
    "Public Relations (Designer Team)",
    "Runway Choreographer",
    "Safety Manager",
    "Seating Ambassador",
    "Seating Director",
    "Security Guard",
    "Security Manager",
    "Set Designer",
    "Show Caller",
    "Show Director",
    "Show Producer",
    "Site Crew",
    "Site Manager",
    "Sponsor",
    "Sponsorship Coordinator",
    "Sponsorship Manager",
    "Stylist",
    "Stylist Assistant",
    "Supplier",
    "Systems Technician",
    "Talent Manager",
    "Technical Director",
    "Ticketing Manager",
    "Transport Manager",
    "Travel Manager",
    "Venue Manager",
    "Videographer",
    "Vision Designer",
    "Vision Operator",
    "Volunteer Manager"
]


