//
//  OrderStatusVC.swift
//  vloo
//
//  Created by Maroofff  on 09/12/24.
//

import UIKit

class OrderStatusVC: UIViewController {
    
    @IBOutlet weak var lblServiceName: UILabel!
    @IBOutlet weak var statusBgView: UIView!
    @IBOutlet weak var lblStatus: UILabel!
    @IBOutlet weak var lblDate: UILabel!
    @IBOutlet weak var lblShortAddress: UILabel!
    @IBOutlet weak var lblDescription: UILabel!
    @IBOutlet weak var lblOrderID: UILabel!
    @IBOutlet weak var lblCarModel: UILabel!
    @IBOutlet weak var lblAddress: UILabel!
    @IBOutlet weak var lblDate2: UILabel!
    
    @IBOutlet weak var btnCompleteService: UIButton!
    
    var main_vc = UIViewController()
    var request_obj = RequestListObject()
    
    
    override func viewDidLoad() {
        super.viewDidLoad()

        self.modalTransitionStyle = .crossDissolve
        self.modalPresentationStyle = .overFullScreen
        
        self.lblServiceName.text = request_obj.service_name
        self.lblStatus.text = request_obj.status
        self.lblDate.text = self.formatDateTime(dateString: request_obj.service_date, timeString: request_obj.service_start_time)
        self.lblShortAddress.text = request_obj.city + ", " + request_obj.state
        self.lblDescription.text = "\(request_obj.service_description)"
        self.lblOrderID.text = "Order ID :".localized + " #\(request_obj.order_id)"
        self.lblCarModel.text = "Car Model :".localized + " \(request_obj.car_brand), \(request_obj.car_model)"
        self.lblAddress.text = "Address :".localized + " \(request_obj.house_no), \(request_obj.user_address)"
        self.lblDate2.text = "Date & Time :".localized + " \(self.formatDateTime(dateString: request_obj.service_date, timeString: request_obj.service_start_time))"
        
        if request_obj.status == "Pending"{
            self.statusBgView.backgroundColor = #colorLiteral(red: 0.2, green: 0.5176470588, blue: 0.5921568627, alpha: 1)
            self.btnCompleteService.isHidden = true
        }else if request_obj.status == "In Progress"{
            self.statusBgView.backgroundColor = #colorLiteral(red: 0.8119328022, green: 0.6863687038, blue: 0.1911256611, alpha: 1)
            self.btnCompleteService.isHidden = self.request_obj.is_provider_completed == false
        }else if request_obj.status == "Completed"{
            self.statusBgView.backgroundColor = #colorLiteral(red: 0.3367936611, green: 0.7584007382, blue: 0.5621231794, alpha: 1)
            self.btnCompleteService.isHidden = true
        }else if request_obj.status == "Cancelled"{
            self.statusBgView.backgroundColor = #colorLiteral(red: 1, green: 0.3176470588, blue: 0.1843137255, alpha: 1)
            self.btnCompleteService.isHidden = true
        }
    }
    

    @IBAction func btnContactClk(_ sender: UIButton) {
        self.dismiss(animated: true)
    }
    
    @IBAction func btnCompleteService(_ sender: UIButton) {
        self.dismiss(animated: true) {
            let reviewVC = ReviewServiceVC.instantiate(fromAppStoryboard: .order)
            reviewVC.main_vc = self.main_vc
            reviewVC.request_obj = self.request_obj
            reviewVC.modalTransitionStyle = .crossDissolve
            reviewVC.modalPresentationStyle = .overFullScreen
            self.main_vc.present(reviewVC, animated: true)
        }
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
    
}
