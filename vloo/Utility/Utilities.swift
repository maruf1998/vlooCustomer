    //
    //  Utilities.swift
    //  TakeCare
    //
    //  Created by kishan on 22/02/19.
    //  Copyright © 2019 kishan. All rights reserved.
    //

import Foundation
import UIKit
import AVKit
import AVFoundation
import Photos
import MobileCoreServices
import SwiftyJSON
import ObjectMapper
import AudioToolbox

class Utilities
{
    class func viewController(name : String, storyboard : String) -> UIViewController
    {
        return UIStoryboard.init(name: storyboard, bundle: Bundle.main).instantiateViewController(withIdentifier: name)
    }
    
    class func statusBarHeight() -> CGFloat
    {
        return UIApplication.shared.statusBarFrame.size.height
    }
    
    class func getAppVersion() -> String {
        
        if let version = Bundle.main.infoDictionary?["CFBundleShortVersionString"] as? String {
            return version
        }
        return ""
    }
    
    class func playSound()
    {
        
        var player: AVAudioPlayer?
        
        guard let url = Bundle.main.url(forResource: "Show_Mode_GO", withExtension: "mp3") else { return }
        
        do {
            try AVAudioSession.sharedInstance().setCategory(.playback, mode: .default)
            try AVAudioSession.sharedInstance().setActive(true)
            
            /* The following line is required for the player to work on iOS 11. Change the file type accordingly*/
            player = try AVAudioPlayer(contentsOf: url, fileTypeHint: AVFileType.mp3.rawValue)
            
            /* iOS 10 and earlier require the following line:
             player = try AVAudioPlayer(contentsOf: url, fileTypeHint: AVFileTypeMPEGLayer3) */
            
            guard let player = player else { return }
            
            player.play()
            
        } catch let error {
            print(error.localizedDescription)
        }
    }
    
    class func isValidContactNumber(_ str : String) -> Bool
    {
        return  (str.count > 8 && str.count < 13)
    }
    
    class func isValidEmail(_ str : String) -> Bool
    {
        let emailRegEx = "[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,64}"
        let emailTest = NSPredicate(format:"SELF MATCHES %@", emailRegEx)
        return emailTest.evaluate(with: str)
    }
    
    class func isValidNewPassword(_ str : String) -> Bool {
        let regEx = "((?=(.*\\d){2}).{8,})" //[a-zA-Z0-9!@#$&()\\-`.+%,/\"]
        let test = NSPredicate(format:"SELF MATCHES %@", regEx)
        return test.evaluate(with: str)
    }
    
    class func getStrDateFromTimeStamp(_ timeStamp : Double, _ format : String) -> String
    {
        let date = Date(timeIntervalSince1970: timeStamp)
        let dateFormatter = DateFormatter()
            //dateFormatter.timeZone = TimeZone(abbreviation: "GMT")
        dateFormatter.timeZone = TimeZone.current
        dateFormatter.locale = Locale(identifier: "en_US_POSIX")//NSLocale.current
        dateFormatter.dateFormat = format
        return dateFormatter.string(from: date)
    }
    
    class func printAvailableFonts() {
        UIFont.familyNames.forEach({ familyName in
            let fontNames = UIFont.fontNames(forFamilyName: familyName)
            print(familyName, fontNames)
        })
    }
    
    class func getStartDateOfWeekFor(_ date : Double) -> Double
    {
        let date = Date(timeIntervalSince1970: date)
        let startWeek = date.startOfWeek ?? date
        let str = self.getStrDateFromTimeStamp(startWeek.timeIntervalSince1970,"dd/MM/yyyy")
        print("startWeek : ",str)
        return startWeek.timeIntervalSince1970
    }
    
    class func trim(_ str : String) -> String
    {
        return str.trimmingCharacters(in: .whitespacesAndNewlines)
    }
    
    class func openURLUsingBrowser(_ url: String) {
        if url.contains("https://") {
            if let url = URL(string: url) {
                UIApplication.shared.open(url)
            }
        } else {
            if let url = URL(string: "https://" + url) {
                UIApplication.shared.open(url)
            }
        }
    }
    
        //    class func makeCall(_ str : String)
        //    {
        //        if Utilities.trim(str) == ""
        //        {
        //            appDelegate.showMessages(message: "Contact number not available")
        //            return
        //        }
        //
        //        if let url = URL(string: "tel://\(str)"), UIApplication.shared.canOpenURL(url)
        //        {
        //            if #available(iOS 10, *)
        //            {
        //                UIApplication.shared.open(url)
        //            } else
        //            {
        //                UIApplication.shared.openURL(url)
        //            }
        //        }
        //        else
        //        {
        //            appDelegate.showMessages(message: "Can't call")
        //        }
        //    }
    
    
    class func playVideo(_ vc: UIViewController, urlString: String) {
        
        do {
            try AVAudioSession.sharedInstance().setCategory(.playback)
        } catch(let error) {
            print(error.localizedDescription)
        }
        
        if  let url = URL(string: urlString) {
            let player = AVPlayer(url: url)
            let resultVC = AVPlayerViewController()
            resultVC.player = player
            vc.present(resultVC, animated: true) { resultVC.player?.play() }
        }
        
    }
    
    class func vibrateDevice() {
        AudioServicesPlaySystemSound(kSystemSoundID_Vibrate)
    }
    
    class func customeDateTimeFormatter(_ timeStamp : Double, skipYesterDay: Bool = false, isChat: Bool = false) -> String {
        
        let todayDate = self.getStrDateFromTimeStamp(Date().timeIntervalSince1970 , "dd-MM-yyyy")
        let yesterDayDate = self.getStrDateFromTimeStamp((Date().timeIntervalSince1970 - (24 * 3600) ), "dd-MM-yyyy")
        let tempDate = self.getStrDateFromTimeStamp(timeStamp, "dd-MM-yyyy")
        
        let currentYear = self.getStrDateFromTimeStamp(Date().timeIntervalSince1970 , "yyyy")
        let tempYear = self.getStrDateFromTimeStamp(timeStamp, "yyyy")
        
        
        if tempDate == todayDate {
            
            if isChat {
                return self.getStrDateFromTimeStamp(timeStamp, "hh:mm a")
            }
            
            return "Today " + self.getStrDateFromTimeStamp(timeStamp, "hh:mm a")
            
        } else if tempDate == yesterDayDate && !skipYesterDay {
            return "Yesterday " + self.getStrDateFromTimeStamp(timeStamp, "hh:mm a")
        } else if tempYear == currentYear {
            return self.getStrDateFromTimeStamp(timeStamp, "dd MMM hh:mm a")
        } else {
            return self.getStrDateFromTimeStamp(timeStamp, "dd MMM YYYY hh:mm a")
        }
        
    }
    
    class func customeDateTimeFormatterForMessage(_ timeStamp : Double, skipYesterDay: Bool = false, isChat: Bool = false) -> String {
        
        let timeStampInSeconds = timeStamp / 1000
    
        let todayDate = self.getStrDateFromTimeStamp(Date().timeIntervalSince1970 , "dd-MM-yyyy")
        let yesterDayDate = self.getStrDateFromTimeStamp((Date().timeIntervalSince1970 - (24 * 3600) ), "dd-MM-yyyy")
        let tempDate = self.getStrDateFromTimeStamp(timeStampInSeconds, "dd-MM-yyyy")
        
        let currentYear = self.getStrDateFromTimeStamp(Date().timeIntervalSince1970 , "yyyy")
        let tempYear = self.getStrDateFromTimeStamp(timeStampInSeconds, "yyyy")
        
        
        if tempDate == todayDate {
            
            if isChat {
                return self.getStrDateFromTimeStamp(timeStampInSeconds, "hh:mm a")
            }
            
            return "Today " + self.getStrDateFromTimeStamp(timeStampInSeconds, "hh:mm a")
            
        } else if tempDate == yesterDayDate && !skipYesterDay {
            return "Yesterday " + self.getStrDateFromTimeStamp(timeStampInSeconds, "hh:mm a")
        } else if tempYear == currentYear {
            return self.getStrDateFromTimeStamp(timeStampInSeconds, "dd MMM hh:mm a")
        } else {
            return self.getStrDateFromTimeStamp(timeStampInSeconds, "dd MMM YYYY hh:mm a")
        }
        
    }
    
    class func resizeImage(image: UIImage, targetSize: CGSize = CGSize(width: 800, height: 800 )) -> UIImage {
        let size = image.size
        
        let widthRatio  = targetSize.width  / size.width
        let heightRatio = targetSize.height / size.height
        
            // Figure out what our orientation is, and use that to form the rectangle
        var newSize: CGSize
        if(widthRatio > heightRatio) {
            newSize = CGSize(width: size.width * heightRatio, height: size.height * heightRatio)
        } else {
            newSize = CGSize(width: size.width * widthRatio, height: size.height * widthRatio)
        }
        
            // This is the rect that we've calculated out and this is what is actually used below
        let rect = CGRect(x: 0, y: 0, width: newSize.width, height: newSize.height)
        
            // Actually do the resizing to the rect using the ImageContext stuff
        UIGraphicsBeginImageContextWithOptions(newSize, false, 1.0)
        image.draw(in: rect)
        let newImage = UIGraphicsGetImageFromCurrentImageContext()
        UIGraphicsEndImageContext()
        
        return newImage ?? image
    }
    
        //var color1 = hexStringToUIColor(hex: "#FF2F92")
    class func hexStringToUIColor (hex:String) -> UIColor {
        var cString:String = hex.trimmingCharacters(in: .whitespacesAndNewlines).uppercased()
        
        if (cString.hasPrefix("#")) {
            cString.remove(at: cString.startIndex)
        }
        
        if ((cString.count) != 6) {
            return UIColor.gray
        }
        
        var rgbValue:UInt64 = 0
        Scanner(string: cString).scanHexInt64(&rgbValue)
        
        return UIColor(
            red: CGFloat((rgbValue & 0xFF0000) >> 16) / 255.0,
            green: CGFloat((rgbValue & 0x00FF00) >> 8) / 255.0,
            blue: CGFloat(rgbValue & 0x0000FF) / 255.0,
            alpha: CGFloat(1.0)
        )
    }
    
    class func getImagesFromAsset(assets: [PHAsset]) -> [UIImage] {
        var arrayOfImages = [UIImage]()
        for asset in assets {
            let manager = PHImageManager.default()
            let option = PHImageRequestOptions()
            var image = UIImage()
            option.isSynchronous = true
            manager.requestImage(for: asset, targetSize: PHImageManagerMaximumSize, contentMode: .aspectFit, options: option, resultHandler: {(result, info)->Void in
                image = result!
                arrayOfImages.append(image)
            })
        }
        
        return arrayOfImages
    }
    
    class func downloadFile(_ vc: UIViewController, urlStr: String, downloadFilename: String = "") {
        
        DispatchQueue.main.async {
                //            appDelegate.showLoader()
        }
        
        let urlString = urlStr
        let url = URL(string: urlString)
        let fileName = (downloadFilename != "" ? downloadFilename : (Date().timeIntervalSince1970.description + String((url!.lastPathComponent)))) as NSString
            //Mark:  Create destination URL
        let documentsUrl:URL =  (FileManager.default.urls(for: .documentDirectory, in: .userDomainMask).first as URL?)!
        let destinationFileUrl = documentsUrl.appendingPathComponent("\(fileName)")
            //Mark: Create URL to the source file you want to download
        let fileURL = URL(string: urlString)
        let sessionConfig = URLSessionConfiguration.default
        let session = URLSession(configuration: sessionConfig)
        let request = URLRequest(url:fileURL!)
        let task = session.downloadTask(with: request) { (tempLocalUrl, response, error) in
            
            if let tempLocalUrl = tempLocalUrl, error == nil {
                    //Mark: Success
                if let statusCode = (response as? HTTPURLResponse)?.statusCode {
                    print("Successfully downloaded. Status code: \(statusCode)")
                }
                do {
                    try FileManager.default.copyItem(at: tempLocalUrl, to: destinationFileUrl)
                    do {
                            //Mark: Show UIActivityViewController to save the downloaded file
                        let contents  = try FileManager.default.contentsOfDirectory(at: documentsUrl, includingPropertiesForKeys: nil, options: .skipsHiddenFiles)
                        for indexx in 0..<contents.count {
                            if contents[indexx].lastPathComponent == destinationFileUrl.lastPathComponent {
                                let activityViewController = UIActivityViewController(activityItems: [contents[indexx]], applicationActivities: nil)
                                DispatchQueue.main.async(execute: {
                                    vc.present(activityViewController, animated: true, completion: nil)
                                })
                            }
                        }
                        
                    }
                    catch (let err) {
                        print(err)
                    }
                } catch (let err) {
                    print(err)
                }
            } else {
            }
            
            DispatchQueue.main.async {
                    //                appDelegate.hideLoader()
            }
        }
        task.resume()
    }
    
    
    @objc func saveError(_ image: UIImage, didFinishSavingWithError error: Error?, contextInfo: UnsafeRawPointer) {
        if error != nil {
                //            appDelegate.showMessages(message: error.localizedDescription)
        } else {
                //            appDelegate.showMessages(message: "Download has been completed successfully")
        }
    }
    
        //    class func checkAppUpdate() {
        //
        //        let bundleId = Bundle.main.infoDictionary!["CFBundleIdentifier"] as! String
        //
        //        let storeInfoURL: String = "http://itunes.apple.com/lookup?bundleId=\(bundleId)"
        //
        //        // Get the main bundle of the app so that we can determine the app's version number
        //        let bundle = Bundle.main
        //        if bundle.infoDictionary != nil {
        //            // The URL for this app on the iTunes store uses the Apple ID for the  This never changes, so it is a constant
        //            let urlOnAppStore = NSURL(string: storeInfoURL)
        //            if let dataInJSON = NSData(contentsOf: urlOnAppStore! as URL) {
        //
        //                let jsonObj = JSON(dataInJSON)
        //                let appStoreVersion = strFromJSON(jsonObj["results"][0]["version"])
        //                let localVersion = Bundle.main.infoDictionary?["CFBundleShortVersionString"] as? String ?? ""
        //                let appStoreVersinArray = appStoreVersion.components(separatedBy: ".")
        //                let localVersionArray = localVersion.components(separatedBy: ".")
        //
        //                let intAppStoreVersion = intFromStr(appStoreVersinArray.joined())
        //                let intLocalVersion = intFromStr(localVersionArray.joined())
        //                if (appStoreVersion.count == localVersion.count) {
        //                    if intAppStoreVersion != 0 && intLocalVersion != 0 && intAppStoreVersion > intLocalVersion {
        ////                        appDelegate.showUpdateAppPopup()
        //                    }
        //                }
        //
        //            }
        //        }
        //    }
    
        //    class func checkAppUpdateAsync() {
        //        let bundleId = Bundle.main.infoDictionary!["CFBundleIdentifier"] as! String
        //        let storeInfoURL: String = "http://itunes.apple.com/lookup?bundleId=\(bundleId)"
        //
        //        let bundle = Bundle.main
        //        if bundle.infoDictionary != nil {
        //            if let url = URL(string: storeInfoURL) {
        //              URLSession.shared.dataTask(with: url) { (data, response, error) in
        //                  if data != nil {
        //                      let jsonObj = JSON(data!)
        //                      //print("jsonObj:-", jsonObj)
        //                      let appStoreVersion = strFromJSON(jsonObj["results"][0]["version"])
        //                      let localVersion = Bundle.main.infoDictionary?["CFBundleShortVersionString"] as? String ?? ""
        //                      let appStoreVersinArray = appStoreVersion.components(separatedBy: ".")
        //                      let localVersionArray = localVersion.components(separatedBy: ".")
        //                      let intAppStoreVersion = intFromStr(appStoreVersinArray.joined())
        //                      let intLocalVersion = intFromStr(localVersionArray.joined())
        //                      if (appStoreVersion.count == localVersion.count) {
        //                          if intAppStoreVersion != 0 && intLocalVersion != 0 && intAppStoreVersion > intLocalVersion {
        //                              DispatchQueue.main.async {
        ////                                  appDelegate.showUpdateAppPopup()
        //                              }
        //                          }
        //                      }
        //                  }
        //              }.resume()
        //            }
        //        }
        //
        //    }
    
    
    class func navigateToMapsApp(lat:Double,long:Double) {
        let destLatitude = lat
        let destLongitude = long
        
        let urlString = "http://maps.apple.com/?daddr=\(destLatitude),\(destLongitude)"
        if let url = URL(string: urlString) {
            if UIApplication.shared.canOpenURL(url) {
                UIApplication.shared.open(url, options: [:], completionHandler: nil)
            } else {
                    // Handle unable to open Maps app
                print("Maps app is not installed.")
            }
        }
    }
    
    class func makeCall(to phoneNumber: String) {
        if let url = URL(string: "tel:\(phoneNumber)"), UIApplication.shared.canOpenURL(url) {
            UIApplication.shared.open(url, options: [:], completionHandler: nil)
        } else {
            print("Unable to make a call to \(phoneNumber)")
        }
    }
    
    class func sendText(to phoneNumber: String) {
        if let url = URL(string: "sms:\(phoneNumber)"), UIApplication.shared.canOpenURL(url) {
            UIApplication.shared.open(url, options: [:], completionHandler: nil)
        } else {
            print("Unable to send a text to \(phoneNumber)")
        }
    }
}


extension UIView
{
    func fladeAnimation(completionHandler: @escaping (Bool) -> Void)
    {
        self.alpha = 0
        self.backgroundColor = UIColor.gray
        UIView.animate(withDuration: 0.2, animations: {
            self.alpha = 0.2
        }, completion : {finished in
            
            UIView.animate(withDuration: 0.2, animations: {
                self.alpha = 0.0
            }, completion : {finished in
                self.backgroundColor = UIColor.white
                self.alpha = 1.0
                completionHandler(true)
            })
        })
    }
    
    func startShimmeringEffect() {
        let light = UIColor.white.cgColor
        let alpha = UIColor(red: 206/255, green: 10/255, blue: 10/255, alpha: 0.7).cgColor
        let gradient = CAGradientLayer()
        gradient.frame = CGRect(x: -self.bounds.size.width, y: 0, width: 3 * self.bounds.size.width, height: self.bounds.size.height)
        gradient.colors = [light, alpha, light]
        gradient.startPoint = CGPoint(x: 0.0, y: 0.5)
        gradient.endPoint = CGPoint(x: 1.0,y: 0.525)
        gradient.locations = [0.35, 0.50, 0.65]
        self.layer.mask = gradient
        let animation = CABasicAnimation(keyPath: "locations")
        animation.fromValue = [0.0, 0.1, 0.2]
        animation.toValue = [0.8, 0.9,1.0]
        animation.duration = 1.5
        animation.repeatCount = HUGE
        gradient.add(animation, forKey: "shimmer")
    }
    
    func stopShimmeringEffect() {
        self.layer.mask = nil
    }
}



extension Date {
    var startOfWeek: Date? {
        let gregorian = Calendar(identifier: .gregorian)
        guard let sunday = gregorian.date(from: gregorian.dateComponents([.yearForWeekOfYear, .weekOfYear], from: self)) else { return nil }
        return gregorian.date(byAdding: .day, value: 1, to: sunday)
    }
    
    var endOfWeek: Date? {
        let gregorian = Calendar(identifier: .gregorian)
        guard let sunday = gregorian.date(from: gregorian.dateComponents([.yearForWeekOfYear, .weekOfYear], from: self)) else { return nil }
        return gregorian.date(byAdding: .day, value: 7, to: sunday)
    }
    
    func getStrForDateForFormat(format: String) -> String {
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = format
        dateFormatter.locale = Locale(identifier: "en_US_POSIX")
        let date = dateFormatter.string(from: self)
        return date
    }
}

extension String {
    func intValue() -> Int {
        return Int(self) ?? -1
    }
    
    func trim() -> String
    {
        return self.trimmingCharacters(in: .whitespacesAndNewlines)
    }
    
    func removeUnit() -> String {
        var modifiedHeight = self
        
        if let range = modifiedHeight.range(of: "in") {
            modifiedHeight.removeSubrange(range)
        } else if let range = modifiedHeight.range(of: "cm") {
            modifiedHeight.removeSubrange(range)
        } else if let range = modifiedHeight.range(of: "EU") {
            modifiedHeight.removeSubrange(range)
        } else if let range = modifiedHeight.range(of: "US") {
            modifiedHeight.removeSubrange(range)
        } else if let range = modifiedHeight.range(of: "UK") {
            modifiedHeight.removeSubrange(range)
        }
        
        return modifiedHeight.trimmingCharacters(in: .whitespaces)
    }
    
    func attributedStringWithColor(_ strings: [String], color: UIColor, characterSpacing: UInt? = nil) -> NSAttributedString {
        let attributedString = NSMutableAttributedString(string: self)
        for string in strings {
            let range = (self as NSString).range(of: string)
            attributedString.addAttribute(NSAttributedString.Key.foregroundColor, value: color, range: range)
        }
        
        guard let characterSpacing = characterSpacing else {return attributedString}
        
        attributedString.addAttribute(NSAttributedString.Key.kern, value: characterSpacing, range: NSRange(location: 0, length: attributedString.length))
        
        return attributedString
    }
    
    func convertDateString(fromFormat: String, toFormat: String) -> String? {
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = fromFormat
        dateFormatter.locale = Locale(identifier: "en_US_POSIX")
        
        if let date = dateFormatter.date(from: self) {
            dateFormatter.dateFormat = toFormat
            return dateFormatter.string(from: date)
        } else {
            print("Error: Unable to convert date string.")
            return nil
        }
    }
}

extension URL {
    func mimeType() -> String {
        let pathExtension = self.pathExtension
        if let type = UTType(filenameExtension: pathExtension) {
            if let mimetype = type.preferredMIMEType {
                return mimetype as String
            }
        }
        return "application/octet-stream"
    }
    
    var containsImage: Bool {
        let mimeType = self.mimeType()
        if let type = UTType(mimeType: mimeType) {
            return type.conforms(to: .image)
        }
        return false
    }
    
    var containsAudio: Bool {
        let mimeType = self.mimeType()
        if let type = UTType(mimeType: mimeType) {
            return type.conforms(to: .audio)
        }
        return false
    }
    
    var containsMovie: Bool {
        let mimeType = self.mimeType()
        if let type = UTType(mimeType: mimeType) {
            return type.conforms(to: .movie)   // ex. .mp4-movies
        }
        return false
    }
    
    var containsVideo: Bool {
        let mimeType = self.mimeType()
        if let type = UTType(mimeType: mimeType) {
            return type.conforms(to: .video)
        }
        return false
    }
    
    var containsGIF: Bool {
        let mimeType = self.mimeType()
        if let type = UTType(mimeType: mimeType) {
            return type.conforms(to: .gif)
        }
        return false
    }
    var containsPDF: Bool {
        let mimeType = self.mimeType()
        if let type = UTType(mimeType: mimeType) {
            return type.conforms(to: .pdf)
        }
        return false
    }
}

extension UITextField {
    
    func placeholderColor(_ color: UIColor) {
        self.attributedPlaceholder = NSAttributedString(
            string: self.placeholder ?? "",
            attributes: [NSAttributedString.Key.foregroundColor: color]
        )
    }
    
}

//extension UILabel {
//    func setUnderline() {
//        if let labelText = self.text {
//            let underlineAttribute = [NSAttributedString.Key.underlineStyle: NSUnderlineStyle.single.rawValue]
//            let underlineAttributedString = NSAttributedString(string: labelText, attributes: underlineAttribute)
//            self.attributedText = underlineAttributedString
//        }
//    }
//    
//    func setupLabelForTerms(withColor: UIColor) {
//            // Full text
//        let fullText = "I agree to the First Face Terms of Service and Privacy Policy."
//        
//            // Terms to underline
//        let termsOfServiceText = "Terms of Service"
//        let privacyPolicyText = "Privacy Policy"
//        
//            // Create an NSMutableAttributedString
//        let attributedString = NSMutableAttributedString(string: fullText)
//        
//            // Font setup
//        if let customFont = UIFont(name: "BeVietnamPro", size: 16) {
//            attributedString.addAttribute(.font, value: customFont, range: NSRange(location: 0, length: fullText.count))
//        }
//        
//            // Underline and link for "Terms of Service"
//        let termsRange = (fullText as NSString).range(of: termsOfServiceText)
//        attributedString.addAttributes([
//            .underlineStyle: NSUnderlineStyle.thick.rawValue,
////            .link: "termsOfService",
//            .foregroundColor: withColor // Custom scheme for detecting tap
//        ], range: termsRange)
//        
//        
//        
//            // Underline and link for "Privacy Policy"
//        let privacyRange = (fullText as NSString).range(of: privacyPolicyText)
//        attributedString.addAttributes([
//            .underlineStyle: NSUnderlineStyle.thick.rawValue,
////            .link: "privacyPolicy",
//            .foregroundColor: withColor// Custom scheme for detecting tap
//        ], range: privacyRange)
//        
//            // Explicitly set the text color for "Terms of Service"
//        attributedString.addAttribute(.foregroundColor, value: withColor, range: termsRange)
//        
//            // Explicitly set the text color for "Privacy Policy"
//        attributedString.addAttribute(.foregroundColor, value: withColor, range: privacyRange)
//        
//            // Assign the attributed string to the label
//        self.attributedText = attributedString
//        self.isUserInteractionEnabled = true
//        
//            // Add tap gesture
//        let tapGesture = UITapGestureRecognizer(target: self, action: #selector(handleTapOnLabel(_:)))
//        self.addGestureRecognizer(tapGesture)
//    }
//    
//    
//    @objc func handleTapOnLabel(_ gesture: UITapGestureRecognizer) {
//        guard let text = self.attributedText?.string else { return }
//        let termsOfServiceText = "Terms of Service"
//        let privacyPolicyText = "Privacy Policy"
//        
//            // Detect tap location
//        let tapLocation = gesture.location(in: self)
//        
//            // Get bounding box for the text
//        guard let attributedString = self.attributedText else { return }
//        let textStorage = NSTextStorage(attributedString: attributedString)
//        let layoutManager = NSLayoutManager()
//        let textContainer = NSTextContainer(size: self.bounds.size)
//        
//        textContainer.lineFragmentPadding = 0.0
//        textContainer.lineBreakMode = self.lineBreakMode
//        textContainer.maximumNumberOfLines = self.numberOfLines
//        
//        layoutManager.addTextContainer(textContainer)
//        textStorage.addLayoutManager(layoutManager)
//        
//            // Get the tapped character index
//        let index = layoutManager.characterIndex(for: tapLocation, in: textContainer, fractionOfDistanceBetweenInsertionPoints: nil)
//        
//            // Check which text was tapped
//        if let termsRange = text.nsRange(of: termsOfServiceText), NSLocationInRange(index, termsRange)  {
//            print("Terms of Service tapped")
//                // Perform action for "Terms of Service"
//            let url = URL(string: "https://www.firstface.app/terms-of-service")
//            if UIApplication.shared.canOpenURL(url!) {
//                if #available(iOS 10.0, *) {
//                    UIApplication.shared.open(url!, options: [:], completionHandler: nil)
//                } else {
//                    UIApplication.shared.openURL(url!)
//                }
//            }
//        } else if let privacyRange = text.nsRange(of: privacyPolicyText), NSLocationInRange(index, privacyRange)  {
//            print("Privacy Policy tapped")
//                // Perform action for "Privacy Policy"
//            let url = URL(string: "https://www.firstface.app/privacy-policy")
//            if UIApplication.shared.canOpenURL(url!) {
//                if #available(iOS 10.0, *) {
//                    UIApplication.shared.open(url!, options: [:], completionHandler: nil)
//                } else {
//                    UIApplication.shared.openURL(url!)
//                }
//            }
//        }
//    }
//}

extension UITableView {
    var contentHeight: CGFloat {
        layoutIfNeeded() // Ensure the table view is laid out
        var height: CGFloat = 0.0
        
            // Calculate the height of all rows
        for section in 0..<numberOfSections {
            let numberOfRows = self.numberOfRows(inSection: section)
            for row in 0..<numberOfRows {
                height += delegate?.tableView?(self, heightForRowAt: IndexPath(row: row, section: section)) ?? rowHeight
            }
        }
        
            // Add the height of the table header view if it exists
        if let headerView = tableHeaderView {
            height += headerView.frame.height
        }
        
            // Add the height of the table footer view if it exists
        if let footerView = tableFooterView {
            height += footerView.frame.height
        }
        
            // Add the heights of section headers and footers
        for section in 0..<numberOfSections {
            height += delegate?.tableView?(self, heightForHeaderInSection: section) ?? sectionHeaderHeight
            height += delegate?.tableView?(self, heightForFooterInSection: section) ?? sectionFooterHeight
        }
        
        return height
    }
}
