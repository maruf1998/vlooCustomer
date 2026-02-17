//
//  OrderDetailVC.swift
//  vloo
//
//  Created by Maroofff   on 28/08/25.
//


import UIKit
import Kingfisher

class OrderDetailVC: UIViewController {
    
    @IBOutlet weak var tblRoute: UITableView!
     
    @IBOutlet weak var imgUserProfile: RoundImageView!
    @IBOutlet weak var lblUserName: UILabel!
    @IBOutlet weak var lblAddress: UILabel!
    @IBOutlet weak var lblServieDesription: UILabel!
    @IBOutlet weak var lblOrderID: UILabel!
    @IBOutlet weak var lblModel: UILabel!
    @IBOutlet weak var lblDateTIme: UILabel!
    @IBOutlet weak var btnCompleteService: UIButton!
    @IBOutlet weak var lblNumber: UILabel!
    @IBOutlet weak var lblNumberPlate: UILabel!
    
    @IBOutlet weak var btnChat: UIButton!
    @IBOutlet weak var btnCall: UIButton!
    
    var OrderDetails = RequestListObject()
    var main_vc = UIViewController()
    
    
    override func viewDidLoad() {
        super.viewDidLoad()

        self.lblUserName.text = self.OrderDetails.user_data.name
        self.lblNumber.text =  self.OrderDetails.user_data.countryCode + self.OrderDetails.user_data.mobile
        self.imgUserProfile.kf.indicatorType = .activity
        self.imgUserProfile.kf.setImage(with: URL(string: self.OrderDetails.user_data.image) , placeholder: UIImage(named: "profile-picture"))
        
        self.lblServieDesription.text = "• \(self.OrderDetails.service_description)"
        self.lblOrderID.text = "• Order ID :".localized + " #\(self.OrderDetails.order_id)"
        self.lblModel.text = "• Car Model :".localized + " \(self.OrderDetails.car_brand), \(self.OrderDetails.car_model)"
        self.lblNumberPlate.text = "• Car Number Plate :".localized + " \(self.OrderDetails.car_number_plate)"
        self.lblAddress.text = "• \(self.OrderDetails.house_no), \(self.OrderDetails.user_address)"
        self.lblDateTIme.text = "• Date & Time :".localized + " \(self.formatDateTime(dateString: self.OrderDetails.service_date, timeString: self.OrderDetails.service_start_time))"
        
        if self.OrderDetails.is_provider_completed == true && self.OrderDetails.is_user_completed == false{
            self.btnCompleteService.isHidden = false
        }else{
            self.btnCompleteService.isHidden = true
        }
        
        self.btnChat.isHidden = self.OrderDetails.is_completed == true
        self.btnCall.isHidden = self.OrderDetails.is_completed == true
        
    }
    
    @IBAction func btnBackClk(_ sender: UIButton) {
        self.popVC()
    }
    
    @IBAction func btnCompleteService(_ sender: UIButton) {
        let vc = ReviewServiceVC.instantiate(fromAppStoryboard: .order)
        vc.main_vc = self
        vc.request_obj = self.OrderDetails
        vc.isFromDetailSreen = true
        vc.modalPresentationStyle = .overFullScreen
        self.present(vc, animated: false) // no default animation
    }
    
    @IBAction func btnChat(_ sender: UIButton) {
        let vc = ChatVC.instantiate(fromAppStoryboard: .order)
        vc.OrderDetails = self.OrderDetails
        self.moveToVC(vc)
    }
    
    @IBAction func btnCall(_ sender: UIButton) {
        self.callNumber(phoneNumber: self.lblNumber.text!)
    }
    
    @IBAction func btnDirection(_ sender: UIButton) {
      //  self.openGoogleMaps(destinationLat: Double(self.OrderDetails.address_lat) ?? 0.0, destinationLng: Double(self.OrderDetails.address_long) ?? 0.0)
    }
    
    func formatDateTime(dateString: String, timeString: String) -> String {
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "yyyy-MM-dd HH:mm"
        dateFormatter.locale = Locale(identifier: "en_US_POSIX")
        let combinedString = "\(dateString) \(timeString)"
        if let date = dateFormatter.date(from: combinedString) {
            let outputFormatter = DateFormatter()
            outputFormatter.dateFormat = "d MMMM, h:mm a" // 8 April, 1:00 PM
            outputFormatter.locale = Locale(identifier: "en_US_POSIX")
            return outputFormatter.string(from: date)
        }
        return "\(dateString) \(timeString)" // fallback
    }
    
    
    func openGoogleMaps(destinationLat: Double, destinationLng: Double) {
        let urlString = "comgooglemaps://?saddr=&daddr=\(destinationLat),\(destinationLng)&directionsmode=driving"
        
        if let url = URL(string: urlString), UIApplication.shared.canOpenURL(url) {
            UIApplication.shared.open(url, options: [:], completionHandler: nil)
        } else {
            // fallback to Apple Maps if Google Maps is not installed
            let appleUrl = "http://maps.apple.com/?daddr=\(destinationLat),\(destinationLng)&dirflg=d"
            if let url = URL(string: appleUrl) {
                UIApplication.shared.open(url, options: [:], completionHandler: nil)
            }
        }
    }

    
    func callNumber(phoneNumber: String) {
        if let phoneURL = URL(string: "tel://\(phoneNumber)") {
            if UIApplication.shared.canOpenURL(phoneURL) {
                UIApplication.shared.open(phoneURL, options: [:], completionHandler: nil)
            }
        }
    }
    
}

extension OrderDetailVC: UITableViewDelegate, UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return 3
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell : OrderRouteTVC = tblRoute.dequeueReusableCell(withIdentifier: "OrderRouteTVC", for: indexPath) as! OrderRouteTVC
        
        cell.statusLbl.text = ["Service Accepted".localized,"Service In-Progress".localized,"Completed".localized][indexPath.row]
        
        if indexPath.row == 0
        {
            // 1. Parse the GMT date string
            let inputFormatter = DateFormatter()
            inputFormatter.dateFormat = "E, dd MMM yyyy HH:mm:ss zzz"
            inputFormatter.locale = Locale(identifier: "en_US_POSIX")
            inputFormatter.timeZone = TimeZone(abbreviation: "GMT")

            if let date = inputFormatter.date(from: self.OrderDetails.service_stage.service_accepted_time) {
                // 2. Convert to local time and format
                let outputFormatter = DateFormatter()
                outputFormatter.dateFormat = "dd MMM yyyy, EEEE h:mm a"
                outputFormatter.locale = Locale.current
                outputFormatter.timeZone = TimeZone.current
                
                let localDateString = outputFormatter.string(from: date)
                print(localDateString) // 👉 "22 Aug 2025, Friday 5:29 PM"
                cell.timeLbl.text = localDateString
            }
            
                cell.upperLineView.isHidden = true
                cell.bottomLineView.isHidden = false
            
            if self.OrderDetails.service_stage.is_service_accepted{
                cell.dotView.backgroundColor = UIColor(named: "custom_green")
                cell.dotView.elevate(1)
                cell.innerDot.backgroundColor = UIColor(named: "custom_green")
                cell.bottomLineView.backgroundColor = UIColor(named: "custom_green")!
            }else{
                cell.dotView.backgroundColor = UIColor(named: "date_title")
                cell.innerDot.backgroundColor = UIColor(named: "date_title")
                cell.bottomLineView.backgroundColor = UIColor(named: "date_title")!
            }
        }
        else if indexPath.row == 1
        {
            // 1. Parse the GMT date string
            let inputFormatter = DateFormatter()
            inputFormatter.dateFormat = "E, dd MMM yyyy HH:mm:ss zzz"
            inputFormatter.locale = Locale(identifier: "en_US_POSIX")
            inputFormatter.timeZone = TimeZone(abbreviation: "GMT")

            if let date = inputFormatter.date(from: self.OrderDetails.service_stage.start_service_time) {
                // 2. Convert to local time and format
                let outputFormatter = DateFormatter()
                outputFormatter.dateFormat = "dd MMM yyyy, EEEE h:mm a"
                outputFormatter.locale = Locale.current
                outputFormatter.timeZone = TimeZone.current
                
                let localDateString = outputFormatter.string(from: date)
                print(localDateString) // 👉 "22 Aug 2025, Friday 5:29 PM"
                cell.timeLbl.text = localDateString
            }
                
            cell.upperLineView.isHidden = false
            cell.bottomLineView.isHidden = false
            
            if self.OrderDetails.service_stage.is_service_start{
                cell.dotView.backgroundColor = UIColor(named: "custom_green")
                cell.dotView.elevate(2)
                cell.innerDot.backgroundColor = UIColor(named: "custom_green")
                cell.upperLineView.backgroundColor = UIColor(named: "custom_green")!
                cell.bottomLineView.backgroundColor = UIColor(named: "custom_green")!
            }else{
                cell.dotView.backgroundColor = UIColor(named: "date_title")
                cell.innerDot.backgroundColor = UIColor(named: "date_title")
                cell.upperLineView.backgroundColor = UIColor(named: "date_title")!
                cell.bottomLineView.backgroundColor = UIColor(named: "date_title")!
            }
        }
        else
        {
            // 1. Parse the GMT date string
            let inputFormatter = DateFormatter()
            inputFormatter.dateFormat = "E, dd MMM yyyy HH:mm:ss zzz"
            inputFormatter.locale = Locale(identifier: "en_US_POSIX")
            inputFormatter.timeZone = TimeZone(abbreviation: "GMT")

            if let date = inputFormatter.date(from: self.OrderDetails.service_stage.service_completed_time) {
                // 2. Convert to local time and format
                let outputFormatter = DateFormatter()
                outputFormatter.dateFormat = "dd MMM yyyy, EEEE h:mm a"
                outputFormatter.locale = Locale.current
                outputFormatter.timeZone = TimeZone.current
                
                let localDateString = outputFormatter.string(from: date)
                print(localDateString) // 👉 "22 Aug 2025, Friday 5:29 PM"
                cell.timeLbl.text = localDateString
            }
           
            cell.upperLineView.isHidden = false
            cell.bottomLineView.isHidden = true
            
            if self.OrderDetails.service_stage.is_service_completed{
                cell.dotView.backgroundColor = UIColor(named: "custom_green")
                cell.dotView.elevate(3)
                cell.innerDot.backgroundColor = UIColor(named: "custom_green")
                cell.upperLineView.backgroundColor = UIColor(named: "custom_green")!
            }else{
                cell.dotView.backgroundColor = UIColor(named: "date_title")
                cell.innerDot.backgroundColor = UIColor(named: "date_title")
                cell.upperLineView.backgroundColor = UIColor(named: "date_title")!
            }
        }
    
        return cell
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 90
    }
}
