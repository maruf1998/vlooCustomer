    //
    //  ServiceDetailVC.swift
    //  vloo
    //
    //  Created by Maroofff  on 08/12/24.
    //

import UIKit
import ObjectMapper
import Kingfisher

class ServiceDetailVC: UIViewController {
    
    @IBOutlet weak var lblDetails: UILabel!
    @IBOutlet weak var lblReviews: UILabel!
    @IBOutlet weak var viewDetailsBottom: UIView!
    @IBOutlet weak var viewReviewsBottom: UIView!
    @IBOutlet weak var detailtsHeightCnst: NSLayoutConstraint!
    @IBOutlet weak var reviewsHeightCnst: NSLayoutConstraint!
    @IBOutlet weak var viewDetails: UIView!
    @IBOutlet weak var tblReviews: UITableView!
    @IBOutlet weak var cllDays: UICollectionView!
    @IBOutlet weak var lblServiceName: UILabel!
    @IBOutlet weak var lblServicePrice: UILabel!
    @IBOutlet weak var imgService: UIImageView!
    @IBOutlet weak var lblOpeningTime: UILabel!
    @IBOutlet weak var lblClosingTime: UILabel!
    @IBOutlet weak var lblServiceDetail: UILabel!
    @IBOutlet weak var lblNoData: UILabel!
    
    //MARK: -- Variables
    var selectedTab: Int = 0 {
        didSet {
            let isDetail = selectedTab == 0
            viewDetailsBottom.backgroundColor = isDetail ? #colorLiteral(red: 0, green: 0.8282964826, blue: 0.8514092565, alpha: 1) : #colorLiteral(red: 0.9333333333, green: 0.9333333333, blue: 0.9333333333, alpha: 1)
            lblDetails.textColor = isDetail ? #colorLiteral(red: 0, green: 0.8282964826, blue: 0.8514092565, alpha: 1) : #colorLiteral(red: 0.6196078431, green: 0.6196078431, blue: 0.6196078431, alpha: 1)
            detailtsHeightCnst.constant = isDetail ? 4 : 2
            viewDetailsBottom.CornerRadius = isDetail ? 2 : 1
            
            viewReviewsBottom.backgroundColor = !isDetail ? #colorLiteral(red: 0, green: 0.8282964826, blue: 0.8514092565, alpha: 1) : #colorLiteral(red: 0.9333333333, green: 0.9333333333, blue: 0.9333333333, alpha: 1)
            lblReviews.textColor = !isDetail ? #colorLiteral(red: 0, green: 0.8282964826, blue: 0.8514092565, alpha: 1) : #colorLiteral(red: 0.6196078431, green: 0.6196078431, blue: 0.6196078431, alpha: 1)
            reviewsHeightCnst.constant = !isDetail ? 4 : 2
            viewReviewsBottom.CornerRadius = !isDetail ? 2 : 1
            
            viewDetails.isHidden = !isDetail
            tblReviews.isHidden = isDetail
        }
    }
    var ReviewListModule: ReviewModel = ReviewModel()
    var ServiceDetailsObject = ServiceListObject()
    var selectedDay = 0
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        manageViewClicks()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        self.updateServcieUI()
    }
    
    //MARK: -- Custom Functions
    func manageViewClicks() {
        lblDetails.superview?.addTapGestureRecognizer {
            self.selectedTab = 0
            self.lblNoData.isHidden = true
        }
        lblReviews.superview?.addTapGestureRecognizer {
            self.selectedTab = 1
            self.lblNoData.isHidden = self.ReviewListModule.data.count != 0
        }
    }
    
    func updateServcieUI() {
        self.APIGetServiceReviews()
        lblServiceName.text = self.ServiceDetailsObject.service_name
        lblServicePrice.text = "\(self.ServiceDetailsObject.service_price) SAR"
        imgService.kf.indicatorType = .activity
        imgService.kf.setImage(with: URL(string: self.ServiceDetailsObject.service_image))
        lblServiceDetail.text = self.ServiceDetailsObject.service_description
        cllDays.reloadData()
        self.lblOpeningTime.text = self.ServiceDetailsObject.store_avaibility[0].open_time
        self.lblClosingTime.text = self.ServiceDetailsObject.store_avaibility[0].close_time
    }

    
    func APIGetServiceReviews() {
        let param = ["service_id":self.ServiceDetailsObject.id] as [String:AnyObject]
        AFWrapper.requestPOSTURLWithJson(CONSTANT.URLS.GET_SERVICE_REVIEWS_API, params: param, headers: nil, success: { [self] json in
            print(json)
            self.ReviewListModule = Mapper<ReviewModel>().map(JSONObject: json.rawValue)!
            if self.ReviewListModule.status == 1 {
                tblReviews.reloadData()
            } else {
                //self.view.makeToast(ServiceDetailModule.message)
            }
        }, failure: { error in
            self.view.makeToast(error.localizedDescription)
        })
    }
    
    
    @IBAction func btnBackClk(_ sender: UIButton) {
        self.popVC()
    }
    
    @IBAction func btnNextClk(_ sender: UIButton) {
        let vc = SelectSavedCarVC.instantiate(fromAppStoryboard: .service_detail)
        vc.isFromBooking = true
        vc.selected_Service_Obj = self.ServiceDetailsObject
        self.moveToVC(vc)
    }
    
}

extension ServiceDetailVC: UITableViewDelegate, UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return self.ReviewListModule.data.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: ReviewCell.identifier, for: indexPath) as! ReviewCell
        cell.selectionStyle = .none
        let review = self.ReviewListModule.data[indexPath.row]
        cell.lblUser.text = review.username
        cell.lblReview.text = review.review
        cell.ratingView.rating = Double(review.rate)
        cell.imgUser.kf.indicatorType = .activity
        cell.imgUser.kf.setImage(with: URL(string: review.user_image), placeholder: UIImage(named: "profile-picture"))
        cell.reviewImageCollection.tag = indexPath.row
        
        // 1. Parse the GMT date string
        let inputFormatter = DateFormatter()
        inputFormatter.dateFormat = "E, dd MMM yyyy HH:mm:ss zzz"
        inputFormatter.locale = Locale(identifier: "en_US_POSIX")
        inputFormatter.timeZone = TimeZone(abbreviation: "GMT")

        if let date = inputFormatter.date(from: review.created_time) {
            
            // 2. Convert to local time and format
            let outputFormatter = DateFormatter()
            outputFormatter.dateFormat = "dd MMM yyyy, EEEE h:mm a"
            outputFormatter.locale = Locale.current
            outputFormatter.timeZone = TimeZone.current
            
            let localDateString = outputFormatter.string(from: date)
            print(localDateString) // 👉 "22 Aug 2025, Friday 5:29 PM"
            cell.lblDate.text = localDateString
        }
        
        cell.lblReview.isHidden = review.review == ""
        cell.reviewImageCollection.isHidden = review.review_images.count == 0
        
        return cell
    }
   
}

extension ServiceDetailVC: UICollectionViewDelegate, UICollectionViewDataSource , UICollectionViewDelegateFlowLayout {
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        if collectionView == cllDays{
            return self.ServiceDetailsObject.store_avaibility.count
        }else{
            return self.ReviewListModule.data[collectionView.tag].review_images.count
        }
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        
        if collectionView == cllDays
        {
            let cell = collectionView.dequeueReusableCell(withReuseIdentifier: WeekDaysCell.identifier, for: indexPath) as! WeekDaysCell
            cell.lblDay.text = self.ServiceDetailsObject.store_avaibility[indexPath.row].day
            
            if self.selectedDay == indexPath.row {
                cell.lblDay.textColor = UIColor(named: "splash")
                cell.lblDay.font = UIFont(name: "SFProText-Medium", size: 12)
            }else{
                cell.lblDay.textColor = UIColor(named: "label_color_1")
                cell.lblDay.font = UIFont(name: "SFProText-Regular", size: 12)
            }
            
            return cell
        }
        else
        {
            let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "ImageCollectionViewCell", for: indexPath) as! ImageCollectionViewCell
            cell.imgReview.kf.indicatorType = .activity
            cell.imgReview.kf.setImage(with: URL(string: self.ReviewListModule.data[collectionView.tag].review_images[indexPath.row].review_image))
            return cell
        }
      
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        if collectionView == cllDays{
            self.selectedDay = indexPath.row
            self.lblOpeningTime.text = self.ServiceDetailsObject.store_avaibility[indexPath.row].open_time
            self.lblClosingTime.text = self.ServiceDetailsObject.store_avaibility[indexPath.row].close_time
            self.cllDays.reloadData()
        }
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        if collectionView == cllDays{
            let label = UILabel(frame: CGRect.zero)
            label.text = self.ServiceDetailsObject.store_avaibility[indexPath.row].day
            label.sizeToFit()
            return CGSize(width: label.frame.width+20, height: 25)
        }else{
            return CGSize(width: 70, height: 70)
        }
    }
    
}
