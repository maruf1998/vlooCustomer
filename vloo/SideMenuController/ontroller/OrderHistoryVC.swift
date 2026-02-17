//
//  OrderHistoryVC.swift
//  vloo
//
//  Created by Maroofff  on 10/12/24.
//

import UIKit
import SGSegmentedProgressBarLibrary
import ObjectMapper
import SVProgressHUD
import Alamofire

class OrderHistoryVC: UIViewController {
    
    @IBOutlet weak var viewPending: UIView!
    @IBOutlet weak var viewCompleted: UIView!
    @IBOutlet weak var lblPending: UILabel!
    @IBOutlet weak var lblCompleted: UILabel!
    @IBOutlet weak var tblCompleted: UITableView!
    @IBOutlet weak var lblNoData: UILabel!
    
    var HomeModuleModel : OrderHistoryModel = OrderHistoryModel()
    
    var selected_tab = Int() {
        didSet {
            if selected_tab == 0 {
                viewPending.backgroundColor = .get_custom_color(with: .label_color_green_red)
                viewCompleted.backgroundColor = .clear
                lblCompleted.textColor = .get_custom_color(with: .label_color_1)
                lblPending.textColor = .white
            } else {
                viewCompleted.backgroundColor = .get_custom_color(with: .label_color_green_red)
                viewPending.backgroundColor = .clear
                lblPending.textColor = .get_custom_color(with: .label_color_1)
                lblCompleted.textColor = .white
            }
            tblCompleted.reloadData()
        }
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()

        selected_tab = 0
    }
    
    override func viewWillAppear(_ animated: Bool) {
        Get_Bookings_API(Type: selected_tab)
    }
    

    @IBAction func btnBackClk(_ sender: UIButton) {
        self.popVC()
    }

    @IBAction func btnMyOrdersClk(_ sender: UIButton) {
        selected_tab = 0
        Get_Bookings_API(Type: selected_tab)
    }
    
    @IBAction func btnOrderHistoryClk(_ sender: UIButton) {
        selected_tab = 1
        Get_Bookings_API(Type: selected_tab)
    }
}


extension OrderHistoryVC: UITableViewDelegate, UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return self.HomeModuleModel.request_list.count
    }
    
    func numberOfSections(in tableView: UITableView) -> Int {
        return 1
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "OrderHistoryTableCell") as! OrderHistoryTableCell
        cell.selectionStyle = .none

        cell.lblServieName.text = self.HomeModuleModel.request_list[indexPath.row].service_name
        cell.lblServieDesription.text = self.HomeModuleModel.request_list[indexPath.row].service_description
        cell.lblStatus.text = self.HomeModuleModel.request_list[indexPath.row].status
        cell.lblDate.text = self.formatDateTime(dateString: self.HomeModuleModel.request_list[indexPath.row].service_date, timeString: self.HomeModuleModel.request_list[indexPath.row].service_start_time)
        cell.lblShortAddress.text = self.HomeModuleModel.request_list[indexPath.row].city
        
        cell.lblOrderID.text = "Order ID :".localized + " #\(self.HomeModuleModel.request_list[indexPath.row].order_id)"
        cell.lblModel.text = "Car Model :".localized + " \(self.HomeModuleModel.request_list[indexPath.row].car_brand), \(self.HomeModuleModel.request_list[indexPath.row].car_model)"
        cell.lblAddress.text = "Address :".localized + " \(self.HomeModuleModel.request_list[indexPath.row].house_no), \(self.HomeModuleModel.request_list[indexPath.row].user_address)"
        cell.lblDateTIme.text = "Date & Time :".localized + " \(self.formatDateTime(dateString: self.HomeModuleModel.request_list[indexPath.row].service_date, timeString: self.HomeModuleModel.request_list[indexPath.row].service_start_time))"
       
        if self.HomeModuleModel.request_list[indexPath.row].status == "Pending"{
            cell.viewStatus.backgroundColor = #colorLiteral(red: 0.2, green: 0.5176470588, blue: 0.5921568627, alpha: 1)
            cell.btnViewMore.superview?.isHidden = true
            cell.setupProgressBar(step: 1)
            
        }else if self.HomeModuleModel.request_list[indexPath.row].status == "In Progress"{
            cell.viewStatus.backgroundColor = #colorLiteral(red: 0.8119328022, green: 0.6863687038, blue: 0.1911256611, alpha: 1)
            cell.btnViewMore.superview?.isHidden = false
            if self.HomeModuleModel.request_list[indexPath.row].service_stage.is_service_start == false{
                cell.setupProgressBar(step: 2)
            }else{
                cell.setupProgressBar(step: 3)
            }
            
        }else if self.HomeModuleModel.request_list[indexPath.row].status == "Completed"{
            cell.viewStatus.backgroundColor = #colorLiteral(red: 0.3367936611, green: 0.7584007382, blue: 0.5621231794, alpha: 1)
            cell.btnViewMore.superview?.isHidden = false
            cell.setupProgressBar(step: 4)
            
        }else if self.HomeModuleModel.request_list[indexPath.row].status == "Cancelled"{
            cell.viewStatus.backgroundColor = #colorLiteral(red: 1, green: 0.3176470588, blue: 0.1843137255, alpha: 1)
            cell.btnViewMore.superview?.isHidden = false
            cell.setupProgressBar(step: 0)
        }
        
        if self.HomeModuleModel.request_list[indexPath.row].is_completed {
            if self.HomeModuleModel.request_list[indexPath.row].review_data.rate <= 0{
                cell.ratedView.isHidden = true
                cell.giveRatingView.isHidden = false
                cell.btnRateServie2.isHidden = false
            }else{
                cell.ratedView.isHidden = false
                cell.lblRating.text = "\(Double(self.HomeModuleModel.request_list[indexPath.row].review_data.rate))"
                cell.giveRatingView.isHidden = true
                cell.btnRateServie2.isHidden = true
            }
        }else{
            cell.ratedView.isHidden = true
            cell.giveRatingView.isHidden = true
            cell.btnRateServie2.isHidden = true
        }
        
        if self.HomeModuleModel.request_list[indexPath.row].isDetailShow == true {
            cell.viewMoreDetails.isHidden = false
            cell.imgArrow.image = UIImage(named: "arrow_up")
            cell.lblMoreDetails.text =  ""
        } else {
            cell.viewMoreDetails.isHidden = true
            cell.imgArrow.image = UIImage(named: "arrow_down")
            cell.lblMoreDetails.text =  "More Details".localized
        }
        
        cell.btnViewMore.tag = indexPath.row
        cell.btnViewMore.addTarget(self, action: #selector(ViewMore), for: .touchUpInside)
        
        cell.btnViewDetails.tag = indexPath.row
        cell.btnViewDetails.addTarget(self, action: #selector(ViewDetails), for: .touchUpInside)
        
        cell.btnViewDetails2.tag = indexPath.row
        cell.btnViewDetails2.addTarget(self, action: #selector(ViewDetails), for: .touchUpInside)
        
        cell.btnRateServie2.tag = indexPath.row
        cell.btnRateServie2.addTarget(self, action: #selector(RateServie), for: .touchUpInside)
        
        return cell
    }
    
    @objc func ViewDetails(_ sender: UIButton) {
        if self.HomeModuleModel.request_list[sender.tag].status == "In Progress" || self.HomeModuleModel.request_list[sender.tag].status == "Completed" {
            let vc = OrderDetailVC.instantiate(fromAppStoryboard: .order)
            vc.OrderDetails = self.HomeModuleModel.request_list[sender.tag]
            self.moveToVC(vc)
        }
    }
    
    @objc func ViewMore(_ sender: UIButton) {
        if self.HomeModuleModel.request_list[sender.tag].isDetailShow == true {
           self.HomeModuleModel.request_list[sender.tag].isDetailShow = false
        }else{
            self.HomeModuleModel.request_list[sender.tag].isDetailShow = true
        }
        self.tblCompleted.reloadData()
    }
    
    @objc func RateServie(_ sender: UIButton) {
        let vc = GiveReviewVC.instantiate(fromAppStoryboard: .order)
        vc.isFromOrderList = true
        vc.onDoneBlock = { result in
            self.Get_Bookings_API(Type: self.selected_tab)
        }
        vc.main_vc = self
        vc.request_obj = self.HomeModuleModel.request_list[sender.tag]
        vc.isFromOrderList = true
        vc.modalPresentationStyle = .overFullScreen
        self.present(vc, animated: false)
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



extension OrderHistoryVC {
    
    //MARK: --- Get_Bookings_API
    func Get_Bookings_API(Type:Int)
    {
        SVProgressHUD.show()
        let Param = [  "tab":Type  ] as [String : Any]
        print(Param)
        AFWrapper.requestPOSTURLWithJson(CONSTANT.URLS.BOOKING_LIST_API, params: Param as [String : AnyObject], headers: ["Content-Type" : "application/json" , "Authorization":UserDefaults.standard.string(forKey: CONSTANT.USERDEFAULTS.token)!], success: { (JSON) in
            SVProgressHUD.dismiss()
            print(JSON)
            self.HomeModuleModel = Mapper<OrderHistoryModel>().map(JSONObject: JSON.rawValue)!
            if self.HomeModuleModel.status == 1 {
                
                self.lblNoData.isHidden = self.HomeModuleModel.request_list.count != 0
                if Type == 1{
                    self.lblNoData.text = "You haven’t completed any orders yet.".localized
                }else{
                    self.lblNoData.text = "You don’t have any pending orders.".localized
                }
                self.tblCompleted.reloadData()
            }else{
                self.view.makeToast(self.HomeModuleModel.message)
            }
            
        }) { (Error) in
            print(Error)
            self.view.makeToast(Error.localizedDescription)
            SVProgressHUD.dismiss()
        }
    }
    
}



class OrderHistoryTableCell: UITableViewCell {
    
    @IBOutlet weak var viewMoreDetails: UIView!
    @IBOutlet weak var lblMoreDetails: UILabel!
    @IBOutlet weak var imgArrow: UIImageView!
    @IBOutlet weak var viewSegmentBar: UIView!
    @IBOutlet weak var btnViewMore: UIButton!
    @IBOutlet weak var lblStatus: UILabel!
    @IBOutlet weak var viewStatus: UIView!
    
    @IBOutlet weak var lblServieName: UILabel!
    @IBOutlet weak var lblDate: UILabel!
    @IBOutlet weak var lblShortAddress: UILabel!
    @IBOutlet weak var lblServieDesription: UILabel!
    @IBOutlet weak var lblOrderID: UILabel!
    @IBOutlet weak var lblModel: UILabel!
    @IBOutlet weak var lblAddress: UILabel!
    @IBOutlet weak var lblDateTIme: UILabel!
    @IBOutlet weak var lblSevieName2: UILabel!
    
    @IBOutlet weak var btnViewDetails: UIButton!
    @IBOutlet weak var btnViewDetails2: UIButton!
    
    @IBOutlet weak var ratedView: UIView!
    @IBOutlet weak var giveRatingView: UIView!
    @IBOutlet weak var lblRating: UILabel!
    @IBOutlet weak var btnRateServie: UIButton!
    @IBOutlet weak var btnRateServie2: UIButton!
    
    @IBOutlet weak var progress1: UIView!
    @IBOutlet weak var progress2: UIView!
    @IBOutlet weak var progress3: UIView!
    @IBOutlet weak var progress4: UIView!
    @IBOutlet weak var lblTotalProgree: UILabel!
    
    var cell: UITableView?
    var index = IndexPath()
    var detailsHidden: Bool = true

    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    func setupProgressBar(step:Int) {
        
        if step == 0{
            self.progress1.backgroundColor = .get_custom_color(with: .progress_track_color)
            self.progress2.backgroundColor = .get_custom_color(with: .progress_track_color)
            self.progress3.backgroundColor = .get_custom_color(with: .progress_track_color)
            self.progress4.backgroundColor = .get_custom_color(with: .progress_track_color)
            self.lblTotalProgree.text = "0 %"
        } else if step == 1{
            self.progress1.backgroundColor = #colorLiteral(red: 0.3367936611, green: 0.7584007382, blue: 0.5621231794, alpha: 1)
            self.progress2.backgroundColor = .get_custom_color(with: .progress_track_color)
            self.progress3.backgroundColor = .get_custom_color(with: .progress_track_color)
            self.progress4.backgroundColor = .get_custom_color(with: .progress_track_color)
            self.lblTotalProgree.text = "25 %"
        } else if step == 2{
            self.progress1.backgroundColor = #colorLiteral(red: 0.3367936611, green: 0.7584007382, blue: 0.5621231794, alpha: 1)
            self.progress2.backgroundColor = #colorLiteral(red: 0.3367936611, green: 0.7584007382, blue: 0.5621231794, alpha: 1)
            self.progress3.backgroundColor = .get_custom_color(with: .progress_track_color)
            self.progress4.backgroundColor = .get_custom_color(with: .progress_track_color)
            self.lblTotalProgree.text = "50 %"
        } else if step == 3{
            self.progress1.backgroundColor = #colorLiteral(red: 0.3367936611, green: 0.7584007382, blue: 0.5621231794, alpha: 1)
            self.progress2.backgroundColor = #colorLiteral(red: 0.3367936611, green: 0.7584007382, blue: 0.5621231794, alpha: 1)
            self.progress3.backgroundColor = #colorLiteral(red: 0.3367936611, green: 0.7584007382, blue: 0.5621231794, alpha: 1)
            self.progress4.backgroundColor = .get_custom_color(with: .progress_track_color)
            self.lblTotalProgree.text = "75 %"
        } else {
            self.progress1.backgroundColor = #colorLiteral(red: 0.3367936611, green: 0.7584007382, blue: 0.5621231794, alpha: 1)
            self.progress2.backgroundColor = #colorLiteral(red: 0.3367936611, green: 0.7584007382, blue: 0.5621231794, alpha: 1)
            self.progress3.backgroundColor = #colorLiteral(red: 0.3367936611, green: 0.7584007382, blue: 0.5621231794, alpha: 1)
            self.progress4.backgroundColor = #colorLiteral(red: 0.3367936611, green: 0.7584007382, blue: 0.5621231794, alpha: 1)
            self.lblTotalProgree.text = "100 %"
        }
    }
   
}
