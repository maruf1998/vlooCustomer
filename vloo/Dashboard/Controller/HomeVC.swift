//
//  HomeVC.swift
//  vloo
//
//  Created by Maroofff  on 01/12/24.
//

import UIKit
import SGSegmentedProgressBarLibrary
import ObjectMapper
import CoreLocation

var MasterDataModule : MasterDataModel = MasterDataModel()
var HomeScreenModule: HomeScreenModel = HomeScreenModel()
var LatestBookingObject = RequestListObject()

class HomeVC: BaseViewController {
    
    //MARK: --- Outlets
    @IBOutlet weak var lblLocation: UILabel!
    @IBOutlet weak var viewStatusBar: UIView!
    @IBOutlet weak var collFeaturedServices: UICollectionView!
    @IBOutlet weak var baneerCollectionList: UICollectionView!
    @IBOutlet weak var statusCollectionList: UICollectionView!
   
    @IBOutlet weak var lblNoServie: UILabel!
    
    //MARK: --- Variables
    var segmentBar: SGSegmentedProgressBar?
    var service_list = [Service]()
    
    var main_vc = UIViewController()
    
    var timer = Timer()
    var Counter = 0
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        if MasterDataModule.car_list.count == 0{
            ApiGetMasterData()
        }
        
        setUpLocation()
        customSetup()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        ApiHomeScreen()
        
        if defaults.bool(forKey: CONSTANT.KEY.is_booked) {
            defaults.set(false, forKey: CONSTANT.KEY.is_booked)
            
            let vc = AppointmentBookedVC.instantiate(fromAppStoryboard: .order)
            vc.main_vc = self
            vc.modalPresentationStyle = .overFullScreen
            vc.request_obj = LatestBookingObject
            self.present(vc, animated: false) // no default animation
        }
    }
    
    deinit {
        stopAutoScroll()
    }
    
    //MARK: --- Custom Functions
    func setUpLocation(){
        // Ask for location
        LocationManager.shared.requestLocation()
        // Get readable address
        LocationManager.shared.onLocationUpdate = { [weak self] address in
            DispatchQueue.main.async {
                self?.lblLocation.text = address
            }
        }
    }
    
    func customSetup() {
        self.addSlideMenuButton(btnShowMenu: self.btnSideMenu)
//        lblLocation.addTapGestureRecognizer {
//            self.moveToVC(SelectLocationVC.instantiate(fromAppStoryboard: .location))
//        }
    }
    
    func setupProgressBar() {
        let rect = CGRect(x: 0, y: 0, width: viewStatusBar.frame.width - 20, height: 4)

        self.segmentBar = SGSegmentedProgressBar(frame: rect, delegate: self, dataSource: self)
        self.segmentBar?.setProgressManually(index: 0, progressPercentage: 100.0)
        self.segmentBar?.setProgressManually(index: 1, progressPercentage: 100.0)
        self.viewStatusBar.addSubview(self.segmentBar!)
    }

    
    @IBAction func btnNotificationClk(_ sender: UIButton) {
        self.moveToVC(NotificationsVC.instantiate(fromAppStoryboard: .dashboard))
    }
    
    @IBAction func btnSendGiftCardClk(_ sender: UIButton) {
        self.moveToVC(SendGiftCardVC.instantiateWithGiftCards(gift_cards: HomeScreenModule.banner_list))
    }
    
    @IBAction func btnFaq(_ sender: UIButton) {
        self.moveToVC(HelpVC.instantiate(fromAppStoryboard: .side_menu))
    }
    
    
    //MARK: HOME SCREEN API
    func ApiHomeScreen() {
        AFWrapper.requestGETURLWithHeader(CONSTANT.URLS.HOME_SCREEN_API, params: nil, headers: ["Authorization":UserDefaults.standard.string(forKey: CONSTANT.USERDEFAULTS.token)! ], success: { [self] json in
            print(json)
            HomeScreenModule = Mapper<HomeScreenModel>().map(JSONObject: json.rawValue)!
            if HomeScreenModule.status == 1 {
                
                startAutoScroll()
                
                self.lblNoServie.isHidden = HomeScreenModule.request_list.count != 0
                
                collFeaturedServices.reloadData()
                baneerCollectionList.reloadData()
                statusCollectionList.reloadData()
            } else {
                self.view.makeToast(HomeScreenModule.message)
            }
                
        }, failure: { error in
            self.view.makeToast(error.localizedDescription)
        })
    }
    
    private func startAutoScroll() {
        stopAutoScroll() // just in case
        timer = Timer.scheduledTimer(timeInterval: 2.5,
                                     target: self,
                                     selector: #selector(changeImage),
                                     userInfo: nil,
                                     repeats: true)
        RunLoop.main.add(timer, forMode: .common) // ensures smooth scrolling while interacting
    }
    
    private func stopAutoScroll() {
        timer.invalidate()
    }
    
    @objc private func changeImage() {
        guard HomeScreenModule.banner_list.count > 0 else { return }
        
        let nextIndex = Counter % HomeScreenModule.banner_list.count
        let indexPath = IndexPath(item: nextIndex, section: 0)
        
        baneerCollectionList.scrollToItem(at: indexPath, at: .centeredHorizontally, animated: true)
        
        Counter += 1
    }
    
    
    //MARK: MASTER DATA API
    func ApiGetMasterData() {
        AFWrapper.requestGETURLWithHeader(CONSTANT.URLS.MASTER_DATA_API, params: nil, headers: ["Authorization":UserDefaults.standard.string(forKey: CONSTANT.USERDEFAULTS.token)! ], success: { [self] json in
            print(json)
            MasterDataModule = Mapper<MasterDataModel>().map(JSONObject: json.rawValue)!
        }, failure: { error in
            self.view.makeToast(error.localizedDescription)
        })
    }
    
    
}

extension HomeVC: SGSegmentedProgressBarDelegate, SGSegmentedProgressBarDataSource {
    
    func segmentedProgressBarFinished(finishedIndex: Int, isLastIndex: Bool) {
    }
    
    func segmentedProgressViewFinished(finishedIndex: Int, isLastIndex: Bool) {
    }

    var numberOfSegments: Int {
        return 5
    }

    var segmentDuration: TimeInterval {
        return 0 // seconds
    }

    var paddingBetweenSegments: CGFloat {
        return 2 // gap between segments
    }

    var trackColor: UIColor {
        return .get_custom_color(with: .progress_track_color)
    }

    var progressColor: UIColor {
        return #colorLiteral(red: 0.3367936611, green: 0.7584007382, blue: 0.5621231794, alpha: 1)
    }
    
    var roundCornerType: SGCornerType {
        return .roundCornerBar(cornerRadious: 2)
    }
}

struct Service {
    var image: String
    var service_name: String
    var service_detail: String
    var service_price: String
}

extension HomeVC: UICollectionViewDelegate, UICollectionViewDataSource, UICollectionViewDelegateFlowLayout {
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        
        if collectionView == self.baneerCollectionList{
            return HomeScreenModule.banner_list.count
        }else if collectionView == self.statusCollectionList{
            return HomeScreenModule.request_list.count
        }else{
            return HomeScreenModule.services_list.count
        }
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        
        if collectionView == self.baneerCollectionList
        {
            let cell = collectionView.dequeueReusableCell(withReuseIdentifier: BannerCollectionViewCell.identifier, for: indexPath) as! BannerCollectionViewCell
            cell.imgBanner.kf.indicatorType = .activity
            cell.imgBanner.kf.setImage(with: URL(string: HomeScreenModule.banner_list[indexPath.row].banner_image))
            return cell
        }
        else if collectionView == self.statusCollectionList
        {
            let cell = collectionView.dequeueReusableCell(withReuseIdentifier: StatusCollectionViewCell.identifier, for: indexPath) as! StatusCollectionViewCell
            cell.lblWashingType.text = HomeScreenModule.request_list[indexPath.row].service_name
            cell.lblStatus.text = HomeScreenModule.request_list[indexPath.row].status
            cell.lblCarModel.text = HomeScreenModule.request_list[indexPath.row].car_model
            cell.lblDate.text = self.formatDateTime(dateString: HomeScreenModule.request_list[indexPath.row].service_date, timeString: HomeScreenModule.request_list[indexPath.row].service_start_time)
            cell.lblAddress.text = HomeScreenModule.request_list[indexPath.row].house_no + ", " + HomeScreenModule.request_list[indexPath.row].user_address
           
            if HomeScreenModule.request_list[indexPath.row].status == "Pending"{
                cell.statusBgView.backgroundColor = #colorLiteral(red: 0.2, green: 0.5176470588, blue: 0.5921568627, alpha: 1)
                cell.setupProgressBar(step: 1)
            }else if HomeScreenModule.request_list[indexPath.row].status == "In Progress"{
                cell.statusBgView.backgroundColor = #colorLiteral(red: 0.8119328022, green: 0.6863687038, blue: 0.1911256611, alpha: 1)
                if HomeScreenModule.request_list[indexPath.row].service_stage.is_service_start == false{
                    cell.setupProgressBar(step: 2)
                }else{
                    cell.setupProgressBar(step: 3)
                }
            }else if HomeScreenModule.request_list[indexPath.row].status == "Completed"{
                cell.statusBgView.backgroundColor = #colorLiteral(red: 0.3367936611, green: 0.7584007382, blue: 0.5621231794, alpha: 1)
                cell.setupProgressBar(step: 4)
            }else if HomeScreenModule.request_list[indexPath.row].status == "Cancelled"{
                cell.statusBgView.backgroundColor = #colorLiteral(red: 1, green: 0.3176470588, blue: 0.1843137255, alpha: 1)
                cell.setupProgressBar(step: 0)
            }
                        
            return cell
        }
        else
        {
            let cell = collectionView.dequeueReusableCell(withReuseIdentifier: FeaturedServiceCVC.identifier, for: indexPath) as! FeaturedServiceCVC
            let service = HomeScreenModule.services_list[indexPath.row]
            cell.imgService.kf.indicatorType = .activity
            cell.imgService.kf.setImage(with: URL(string: service.service_image))
            cell.lblServiceName.text = service.service_name
            let serviceDetailText = service.service_description
            let servicePriceText = " \(service.service_price) SAR"

            // Create attributes for service price text
            let servicePriceAttributes: [NSAttributedString.Key: Any] = [
                .foregroundColor: #colorLiteral(red: 0.3367936611, green: 0.7584007382, blue: 0.5621231794, alpha: 1)
            ]

            // Create attributed strings
            let serviceDetailAttributedString = NSAttributedString(string: serviceDetailText)
            let servicePriceAttributedString = NSAttributedString(string: servicePriceText, attributes: servicePriceAttributes)

            // Combine both attributed strings
            let combinedAttributedString = NSMutableAttributedString()
            combinedAttributedString.append(serviceDetailAttributedString)
            combinedAttributedString.append(servicePriceAttributedString)

            // Set the combined attributed string to the label
            cell.lblServiceDetail.attributedText = combinedAttributedString
            
            return cell
        }
       
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        let width = collectionView.bounds.width
        if collectionView == self.baneerCollectionList{
            return CGSize(width: width, height: 146)
        }else if collectionView == self.statusCollectionList{
            return CGSize(width: width, height: 150)
        }else{
            return CGSize(width: 226, height: 220)
        }
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        if collectionView == self.collFeaturedServices{
            let vc = ServiceDetailVC.instantiate(fromAppStoryboard: .service_detail)
            vc.ServiceDetailsObject = HomeScreenModule.services_list[indexPath.row]
            self.moveToVC(vc)
        }else if collectionView == self.statusCollectionList{
            let vc = OrderStatusVC.instantiate(fromAppStoryboard: .order)
            vc.main_vc = self
            vc.request_obj = HomeScreenModule.request_list[indexPath.row]
            vc.modalPresentationStyle = .overFullScreen
            self.present(vc, animated: false) // no default animation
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



