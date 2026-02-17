//
//  SelectVehicleVC.swift
//  vloo
//
//  Created by Maroofff  on 08/12/24.
//

import UIKit
import DropDown
import ObjectMapper
import SVProgressHUD
import Alamofire

class SelectVehicleVC: UIViewController {
    
    //MARK: --- Outlets
    @IBOutlet weak var tblVehicles: UITableView!
    @IBOutlet weak var tblVehiclesHeightCnst: NSLayoutConstraint!
    @IBOutlet weak var imgAddVehicleRadio: UIImageView!
    @IBOutlet weak var txtCarBrand: UITextField!
    @IBOutlet weak var txtCarModel: UITextField!
    @IBOutlet weak var txtYear: UITextField!
    @IBOutlet weak var txtNumberPlate_text: UITextField!
    @IBOutlet weak var txtNumberPlatw_number: UITextField!
    @IBOutlet weak var tblExtras: UITableView!
    @IBOutlet weak var tblExtrasHeightCnst: NSLayoutConstraint!
    @IBOutlet weak var dateCollectionView: UICollectionView!
    @IBOutlet weak var lblCurrentMonth: UILabel!
    @IBOutlet weak var cllTimeSlots: UICollectionView!
    @IBOutlet weak var cllTimeSlotsHeightCnst: NSLayoutConstraint!
    @IBOutlet weak var imgCarColor: UIImageView!
    @IBOutlet weak var colorWell: UIColorWell!
    @IBOutlet weak var collServiceList: UICollectionView!
    @IBOutlet weak var tblSubscriptionList: UITableView!
    @IBOutlet weak var switchForServiceType: UISegmentedControl!
    @IBOutlet weak var viewServiceList: UIView!
    @IBOutlet weak var viewSubscriptionList: UIView!
    @IBOutlet weak var btnBack: UIButton!
    @IBOutlet weak var btnBackArrow: UIButton!
    
    @IBOutlet weak var serviceHeightConstant: NSLayoutConstraint!
    
    
    //MARK: -- Variables
    var isFromDetail: Bool = false
    var selectedVehicleObject = MyCarDetailObject()
    var selectedVehicleId: Int = 0 {
        didSet {
            tblVehicles.reloadData()
            imgAddVehicleRadio.image = selectedVehicleId == 0 ? UIImage(named: "radio_selected") : UIImage(named: "radio_unselected")
        }
    }
    var tblVehiclesObservation: NSKeyValueObservation?
    var tblExtrasObservation: NSKeyValueObservation?
    var cllTimeSlotsObservation: NSKeyValueObservation?
    var servicesObservation: NSKeyValueObservation?
    var currentMonth = Date() // Current month
    var datesInMonth: [Date] = [] // Dates to display
    var selectedDate: Date? // Selected date
    var selected_time_slot_index: Int?
    var selectedBrandId: Int = 0
    var selectedModelId: Int = 0
    var selectedHEXColor: String = ""
    var selectedPlanId: String? = nil
    
    let dateFormatter = DateFormatter()
    var selectedServiceId: Int = 0
    var selectedServiceIndex: Int = -1
    var MyCarsListModule: MyCarListModel = MyCarListModel()
    var ServiceListModule: ServiceListModel = ServiceListModel()
    var ExtraServicesModule: ExtraServicesModel = ExtraServicesModel()
    var SubscriptionPlanListModule: SubscriptionPlanListModel = SubscriptionPlanListModel()
    var AddCarModel : AddCarModule = AddCarModule()
    
    var bookingData = CarServiceBookingRequest()
    var selectedExtras: [Int] = []
    var selectedExtrasPrice = 0
    
    var selectedSegmentIndex = 0 {
        didSet {
            switchForServiceType.selectedSegmentIndex = selectedSegmentIndex
            viewServiceList.isHidden = selectedSegmentIndex == 1
            viewSubscriptionList.isHidden = selectedSegmentIndex == 0
            collServiceList.reloadData()
            tblSubscriptionList.reloadData()
        }
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()

        configureDropDownAppearance()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        customSetup()
    }
    
    //MARK: --- Custom Functions
    func customSetup() {
        self.btnBack.isHidden = !isFromDetail
        self.btnBackArrow.isHidden = !isFromDetail
        callApis()
        tblVehiclesObservation = tblVehicles.observe(\.contentSize, options: .new, changeHandler: { [weak self] (tv, _) in
            guard let self = self else { return }
            self.tblVehiclesHeightCnst.constant = tv.contentSize.height
        })
        cllTimeSlotsObservation = cllTimeSlots.observe(\.contentSize, options: .new, changeHandler: { [weak self] (tv, _) in
            guard let self = self else { return }
            self.cllTimeSlotsHeightCnst.constant = tv.contentSize.height
        })
        servicesObservation = collServiceList.observe(\.contentSize, options: .new, changeHandler: { [weak self] (tv, _) in
            guard let self = self else { return }
            self.serviceHeightConstant.constant = tv.contentSize.height
        })
        tblExtrasObservation = tblExtras.observe(\.contentSize, options: .new, changeHandler: { [weak self] (tv, _) in
            guard let self = self else { return }
            self.tblExtrasHeightCnst.constant = tv.contentSize.height
        })
        updateBorderColors()
        updateMonthYearLabel()
        reloadDatesForCurrentMonth()
        imgAddVehicleRadio.addTapGestureRecognizer {
            self.selectedVehicleId = 0
        }
    }
    
    func callApis() {
        APIGetMyCars()
        APIGetExtras()
    }
    
    func updateBorderColors() {
        var borderColor: UIColor?
        if self.traitCollection.userInterfaceStyle == .dark {
            print("Switched to Dark Mode")
                // Handle dark mode appearance changes
            borderColor = #colorLiteral(red: 1, green: 1, blue: 1, alpha: 0.15)
        } else {
            print("Switched to Light Mode")
                // Handle light mode appearance changes
            borderColor = #colorLiteral(red: 0.7725490196, green: 0.7725490196, blue: 0.7725490196, alpha: 1) //.get_custom_color(with: .label_color_1)
        }
        txtYear.superview?.borderColor = borderColor//.get_custom_color(with: .timeSlotBorder)
        txtCarBrand.superview?.borderColor = borderColor
        txtCarModel.superview?.borderColor = borderColor
        txtNumberPlate_text.superview?.borderColor = borderColor
        txtNumberPlatw_number.superview?.borderColor = borderColor
    }
    
    func updateMonthYearLabel() {
        dateFormatter.dateFormat = "MMMM, yyyy"
        lblCurrentMonth.text = dateFormatter.string(from: currentMonth)
    }
    
    func reloadDatesForCurrentMonth() {
            // Get all dates in the current month
        let calendar = Calendar.current
        guard let range = calendar.range(of: .day, in: .month, for: currentMonth) else { return }
        
        datesInMonth = range.map { day -> Date in
            let components = calendar.dateComponents([.year, .month], from: currentMonth)
            return calendar.date(from: DateComponents(year: components.year, month: components.month, day: day))!
        }
        
        dateCollectionView.reloadData()
    }
    
    override func traitCollectionDidChange(_ previousTraitCollection: UITraitCollection?) {
        super.traitCollectionDidChange(previousTraitCollection)
        
        if self.traitCollection.hasDifferentColorAppearance(comparedTo: previousTraitCollection) {
            updateBorderColors()
            configureDropDownAppearance()
        }
    
//        // Check if the user interface style has changed
//        if previousTraitCollection?.userInterfaceStyle != traitCollection.userInterfaceStyle {
//            updateBorderColor()
//        }
    }
    
    func getModelsFromBrand() -> [CarModelObject] {
        guard let selectedBrand = MasterDataModule.car_list.first(where: {$0.id == selectedBrandId}) else { return [] }
        let models = selectedBrand.car_models
        return models
    }

    
    func APIGetMyCars() {
        AFWrapper.requestGETURLWithHeader(CONSTANT.URLS.CARS_API, params: nil, headers: nil, success: { [self] json in
            print(json)
            MyCarsListModule = Mapper<MyCarListModel>().map(JSONObject: json.rawValue)!
            if MyCarsListModule.status == 1 {
                tblVehicles.reloadData()
            } else {
                self.view.makeToast(MyCarsListModule.message)
            }
        }, failure: { error in
            self.view.makeToast(error.localizedDescription)
        })
    }
    
    
    func APIGetExtras() {
        AFWrapper.requestGETURLWithHeader(CONSTANT.URLS.GET_EXTRAS_API, params: nil, headers: nil, success: { [self] json in
            print(json)
            ExtraServicesModule = Mapper<ExtraServicesModel>().map(JSONObject: json.rawValue)!
            if ExtraServicesModule.status == 1 {
                tblExtras.reloadData()
            } else {
                self.view.makeToast(ExtraServicesModule.message)
            }
        }, failure: { error in
            self.view.makeToast(error.localizedDescription)
        })
    }
    
    
    //MARK: --- Add_Car_API
    func Add_Car_API()
    {
        SVProgressHUD.show()
        let Param = [  "car_brand": self.selectedBrandId,
                       "car_model": self.selectedModelId,
                       "year": self.txtYear.text!,
                       "number_plate": "\(self.txtNumberPlate_text.text!) \(self.txtNumberPlatw_number.text!)",
                       "colour_code": self.selectedHEXColor  ] as [String : Any]
        print(Param)
        AFWrapper.requestPOSTURLWithJson(CONSTANT.URLS.CARS_API, params: Param as [String : AnyObject], headers: ["Content-Type" : "application/json" , "Authorization":UserDefaults.standard.string(forKey: CONSTANT.USERDEFAULTS.token)!], success: { (JSON) in
            SVProgressHUD.dismiss()
            print(JSON)
            self.AddCarModel = Mapper<AddCarModule>().map(JSONObject: JSON.rawValue)!
            if self.AddCarModel.status == 1 {
                
                self.txtCarBrand.text?.removeAll()
                self.txtCarModel.text?.removeAll()
                self.txtYear.text?.removeAll()
                self.txtNumberPlate_text.text?.removeAll()
                self.txtNumberPlatw_number.text?.removeAll()
                
                let vc = AddressListVC.instantiate(fromAppStoryboard: .service_detail)
                vc.selected_Service_Obj = HomeScreenModule.services_list[self.selectedServiceIndex]
                vc.selected_Car_Obj = self.AddCarModel.data
                vc.selected_Extras = self.selectedExtras.map { String($0) }.joined(separator: ",")
                vc.selected_Extras_Price = self.selectedExtrasPrice
                self.moveToVC(vc)
            }else{
                self.view.makeToast(self.AddCarModel.message)
            }
            
        }) { (Error) in
            print(Error)
            self.view.makeToast(Error.localizedDescription)
            SVProgressHUD.dismiss()
        }
    }

    
    func addExtrasToBookingData() {
        for id in selectedExtras {
            guard let extraItem = ExtraServicesModule.data.first(where: {$0.id == id}) else {return}
            let newExtra = Extra(extrasId: extraItem.id, extraName: extraItem.name)
            self.bookingData.extras?.append(newExtra)
        }
    }

    
    //MARK: --- Actions
    @IBAction func btnBackClk(_ sender: UIButton) {
        self.popVC()
    }
    
    @IBAction func switchForServiceTypeChanged(_ sender: UISegmentedControl) {
        selectedSegmentIndex = sender.selectedSegmentIndex
    }
    
    @IBAction func btnNextMonthClk(_ sender: UIButton) {
        currentMonth = Calendar.current.date(byAdding: .month, value: 1, to: currentMonth)!
        updateMonthYearLabel()
        reloadDatesForCurrentMonth()
    }
    
    @IBAction func btnPreviousMonthClk(_ sender: UIButton) {
        currentMonth = Calendar.current.date(byAdding: .month, value: -1, to: currentMonth)!
        updateMonthYearLabel()
        reloadDatesForCurrentMonth()
    }
    
    @IBAction func btnColorPickerClk(_ sender: UIButton) {
        let colorPickerVC = UIColorPickerViewController()
        colorPickerVC.delegate = self
            // Force reset to Grid mode by setting a new color
        let color = colorWell.selectedColor ?? UIColor.white
        colorPickerVC.selectedColor = color
        present(colorPickerVC, animated: true) {
        }
    }
    
    @IBAction func btnCarBrandClk(_ sender: UIButton) {
        let dropDown = DropDown()
        dropDown.anchorView = sender
        dropDown.direction = .bottom
        dropDown.dataSource = MasterDataModule.car_list.map({ $0.name })
        dropDown.cellHeight = 50
        dropDown.selectionAction = { [unowned self] (index: Int, item: String) in
            print("Selected item: \(item) at index: \(index)")
            selectedBrandId = MasterDataModule.car_list[index].id
            txtCarBrand.text = item
            // ✅ Clear previously selected model on brand change
            selectedModelId = 0
            txtCarModel.text = ""
        }
        dropDown.show()
    }
    
    @IBAction func btnCarModelClk(_ sender: UIButton) {
        if selectedBrandId == 0 {
            self.view.makeToast("Select car brand first!".localized)
            return
        }
        let dropDown = DropDown()
        let models = getModelsFromBrand() // Filter models based on selectedBrandId
        dropDown.anchorView = sender
        dropDown.direction = .bottom
        dropDown.dataSource = models.map({ $0.model})
        dropDown.cellHeight = 50
        dropDown.selectionAction = { [unowned self] (index: Int, item: String) in
            print("Selected item: \(item) at index: \(index)")
            selectedModelId = models[index].id // ✅ Don't overwrite selectedBrandId
            txtCarModel.text = item
        }
        dropDown.show()
    }
    
    @IBAction func btnYeatClk(_ sender: UIButton) {
        let dropDown = DropDown()
        dropDown.anchorView = sender
        dropDown.direction = .bottom
        let currentYear = Calendar.current.component(.year, from: Date())
        let last25YearsStrings = (0..<25).map { String(currentYear - $0) }
        dropDown.dataSource = last25YearsStrings
        dropDown.cellHeight = 50
        dropDown.selectionAction = { [unowned self] (index: Int, item: String) in
            print("Selected item: \(item) at index: \(index)")
            self.txtYear.text = last25YearsStrings[index]
        }
        dropDown.show()
    }
    
    
    func configureDropDownAppearance() {
        let isDarkMode = UITraitCollection.current.userInterfaceStyle == .dark
        DropDown.appearance().textColor = isDarkMode ? .white : .black
        DropDown.appearance().selectedTextColor = .white
        DropDown.appearance().backgroundColor = isDarkMode ? UIColor(red: 36/255, green: 36/255, blue: 36/255, alpha: 1) : .white
        DropDown.appearance().selectionBackgroundColor = UIColor.systemBlue.withAlphaComponent(0.8)
        DropDown.appearance().separatorColor = isDarkMode ? .darkGray : .lightGray
        DropDown.appearance().cornerRadius = 10
        DropDown.appearance().shadowColor = UIColor.black
        DropDown.appearance().cellHeight = 50
        DropDown.appearance().animationduration = 0.25
    }
    
    @IBAction func btnNextClk(_ sender: UIButton) {
        
        if self.selectedVehicleId == 0
        {
            if self.txtCarBrand.text == "" {
                self.view.makeToast("Please select car brand.".localized)
            } else if self.txtCarModel.text == "" {
                self.view.makeToast("Please select car model.".localized)
            } else if self.txtYear.text == "" {
                self.view.makeToast("Please select year.".localized)
            } else if self.txtNumberPlate_text.text == "" {
                self.view.makeToast("Please enter number plate.".localized)
            } else if self.txtNumberPlatw_number.text == "" {
                self.view.makeToast("Please enter number plate.".localized)
            } else if colorWell.selectedColor == nil {
                self.view.makeToast("Please select a color.".localized)
            } else if self.selectedServiceId == 0{
                self.view.makeToast("Please select a service.".localized)
            } else {
                self.Add_Car_API()
            }
        }
        else if self.selectedServiceId == 0{
            self.view.makeToast("Please select a service.".localized)
        } else {
            let vc = AddressListVC.instantiate(fromAppStoryboard: .service_detail)
            vc.selected_Service_Obj = HomeScreenModule.services_list[self.selectedServiceIndex]
            vc.selected_Car_Obj = self.selectedVehicleObject
            vc.selected_Extras = self.selectedExtras.map { String($0) }.joined(separator: ",")
            vc.selected_Extras_Price = self.selectedExtrasPrice
            self.moveToVC(vc)
        }
    }
    
}


extension SelectVehicleVC: UITableViewDelegate, UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return 1
    }
    
    func numberOfSections(in tableView: UITableView) -> Int {
        if tableView == tblVehicles {
            return MyCarsListModule.data.count
        } else if tableView == tblSubscriptionList {
            return SubscriptionPlanListModule.data.count
        } else {
            return ExtraServicesModule.data.count
        }
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        if tableView == tblVehicles {
            let cell = tableView.dequeueReusableCell(withIdentifier: VehicleTableCell.identifier, for: indexPath) as! VehicleTableCell
            let vehicle = MyCarsListModule.data[indexPath.section]
            cell.imgRadioButton.image = selectedVehicleId == vehicle.id ? UIImage(named: "radio_selected") : UIImage(named: "radio_unselected")
            cell.lblVehicleName.text = vehicle.car_brand + ", " + vehicle.car_model
            cell.imgVehicle.tintColor = UIColor.hexStringToUIColor(hex: vehicle.colour_code)
            return cell
        } else if tableView == tblSubscriptionList {
            let cell = tableView.dequeueReusableCell(withIdentifier: SubscriptionTVC.identifier) as! SubscriptionTVC
            cell.selectionStyle = .none
//            let plan = SubscriptionPlanListModule.data[indexPath.section]
//            cell.cell_selected = selectedPlanId == plan._id
//            cell.lblPlanPrice.text = "$ \(plan.rate)"
            return cell
        } else {
            let cell = tableView.dequeueReusableCell(withIdentifier: ExtraItemsCell.identifier, for: indexPath) as! ExtraItemsCell
            let item = ExtraServicesModule.data[indexPath.section]
            cell.lblItem.text = item.name
            cell.lblPrice.text = "\(item.price) SAR"
            cell.imgItem.kf.indicatorType = .activity
            cell.imgItem.kf.setImage(with: URL(string: item.image))
            cell.isItemSelected = selectedExtras.contains(item.id)
            return cell
        }
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        if tableView == tblVehicles {
            self.selectedVehicleObject = MyCarsListModule.data[indexPath.section]
            self.selectedVehicleId = MyCarsListModule.data[indexPath.section].id
        } else if tableView == tblSubscriptionList {
           // selectedPlanId = SubscriptionPlanListModule.data[indexPath.section]._id
            tblSubscriptionList.reloadData()
        } else {
            let item = ExtraServicesModule.data[indexPath.section]
            if selectedExtras.contains(item.id) {
                selectedExtras.removeAll(where: {$0 == item.id})
                self.selectedExtrasPrice = self.selectedExtrasPrice - item.price
            } else {
                selectedExtras.append(item.id)
                self.selectedExtrasPrice = self.selectedExtrasPrice + item.price
            }
            print(selectedExtras)
            print(selectedExtrasPrice)
            tblExtras.reloadData()
        }
    }
    
    func tableView(_ tableView: UITableView, viewForFooterInSection section: Int) -> UIView? {
        let view = UIView()
        view.backgroundColor = .clear
        return view
    }
    
    func tableView(_ tableView: UITableView, heightForFooterInSection section: Int) -> CGFloat {
        return 10
    }
}


extension SelectVehicleVC: UICollectionViewDelegate, UICollectionViewDataSource, UICollectionViewDelegateFlowLayout {
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        if collectionView == collServiceList {
            return HomeScreenModule.services_list.count
        } else if collectionView == dateCollectionView {
            return datesInMonth.count
        } else {
            return 9
        }
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        
        if collectionView == collServiceList
        {
            let cell = collectionView.dequeueReusableCell(withReuseIdentifier: ServiceListCVC.identifier, for: indexPath) as! ServiceListCVC
            let service = HomeScreenModule.services_list[indexPath.row]
            cell.cell_selected = selectedServiceId == service.id
            cell.lblServiceName.text = service.service_name
            cell.lblServiceDetails.text = service.service_description
            cell.lblServiceCost.text = "\(service.service_price) SAR"
            return cell
        }
        else if collectionView == dateCollectionView
        {
            let cell = collectionView.dequeueReusableCell(withReuseIdentifier: DateCell.identifier, for: indexPath) as! DateCell
            let date = datesInMonth[indexPath.item]
            if selectedDate == date {
                cell.lblDate.textColor = .white
                cell.viewDate.backgroundColor = .get_custom_color(with: .splash_bg)
                cell.lblDay.textColor = .get_custom_color(with: .splash_bg)
            } else {
                cell.lblDate.textColor = .get_custom_color(with: .label_color_1)
                cell.viewDate.backgroundColor = .get_custom_color(with: .textfield_bg_2)
                cell.lblDay.textColor = .get_custom_color(with: .label_color_1)
            }
            dateFormatter.dateFormat = "E"
            let day = dateFormatter.string(from: date)
            dateFormatter.dateFormat = "dd"
            let dayNumber = dateFormatter.string(from: date)
            cell.configure(with: dayNumber, day: day)
            return cell
        }
        else
        {
            let cell = collectionView.dequeueReusableCell(withReuseIdentifier: TimeSlotsCell.identifier, for: indexPath) as! TimeSlotsCell
            cell.viewTimeSlot.borderColor = .get_custom_color(with: .timeSlotBorder)
            cell.lblTimeSlot.text = "08:00 - 11:30"
            if indexPath.item == selected_time_slot_index {
                cell.viewTimeSlot.borderWidth = 0
                cell.lblTimeSlot.textColor = .white
                cell.viewTimeSlot.backgroundColor = .get_custom_color(with: .splash_bg)
            } else {
                cell.viewTimeSlot.borderWidth = 1
                cell.lblTimeSlot.textColor = .get_custom_color(with: .timeSlotText)
                cell.viewTimeSlot.backgroundColor = .clear
            }
            return cell
        }
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        if collectionView == collServiceList {
            let height = (UIScreen.main.bounds.width - 47) / 2
            return CGSize(width: height, height: height)
        } else if collectionView == dateCollectionView {
            let width = ((collectionView.bounds.width/6) - 10)
            return CGSize(width: width, height: 70)
        } else {
            let width = ((collectionView.bounds.width - 24)/3)
            return CGSize(width: width, height: 40)
        }
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        if collectionView == dateCollectionView {
            let date = datesInMonth[indexPath.item]
            selectedDate = date
            dateCollectionView.reloadData()
        } else if collectionView == collServiceList {
            self.selectedServiceIndex = indexPath.row
            self.selectedServiceId = HomeScreenModule.services_list[indexPath.row].id
            collServiceList.reloadData()
        } else {
            selected_time_slot_index = indexPath.item
            cllTimeSlots.reloadData()
        }
    }
}

class DateCell: UICollectionViewCell {
    public static let identifier = "DateCell"
    
    @IBOutlet weak var lblDate: UILabel!
    @IBOutlet weak var lblDay: UILabel!
    @IBOutlet weak var viewDate: UIView!
    
    func configure(with date: String, day: String) {
        lblDate.text = date
        lblDay.text = day
    }
}

class TimeSlotsCell: UICollectionViewCell {
    public static let identifier = "TimeSlotsCell"
    
    @IBOutlet weak var viewTimeSlot: UIView!
    @IBOutlet weak var lblTimeSlot: UILabel!
    
    override func traitCollectionDidChange(_ previousTraitCollection: UITraitCollection?) {
        super.traitCollectionDidChange(previousTraitCollection)
        
        if self.traitCollection.hasDifferentColorAppearance(comparedTo: previousTraitCollection) {
            if self.traitCollection.userInterfaceStyle == .dark {
                print("Switched to Dark Mode")
                    // Handle dark mode appearance changes
                borderColor = .get_custom_color(with: .label_color_1)
            } else {
                print("Switched to Light Mode")
                    // Handle light mode appearance changes
                borderColor = .get_custom_color(with: .label_color_1)
            }
            viewTimeSlot.borderColor = .get_custom_color(with: .timeSlotBorder)
        }
//        // Check if the user interface style has changed
//        if previousTraitCollection?.userInterfaceStyle != traitCollection.userInterfaceStyle {
//            updateBorderColor()
//        }
    }
}

extension SelectVehicleVC: UIColorPickerViewControllerDelegate {
    
    func colorPickerViewControllerDidFinish(_ viewController: UIColorPickerViewController) {
    }
    
    func colorPickerViewControllerDidSelectColor(_ viewController: UIColorPickerViewController) {
        self.colorWell.selectedColor = viewController.selectedColor
        self.imgCarColor.tintColor = viewController.selectedColor
        self.selectedHEXColor = hexStringFromColor(viewController.selectedColor)
    }
    
    func hexStringFromColor(_ color: UIColor) -> String {
        guard let components = color.cgColor.components else { return "" }
        let red = Int(components[0] * 255.0)
        let green = Int(components[1] * 255.0)
        let blue = Int(components[2] * 255.0)
        return String(format: "#%02X%02X%02X", red, green, blue)
    }
}

struct CarServiceBookingRequest: Codable {
    var myCarId: String?
    var vehicleType: String?
    var vehicleImage: String?
    var carBrand: String?
    var carModel: String?
    var year: String?
    var numberPlate: String?
    var carColor: String?
    var serviceType: Int?
    var serviceName: String?
    var subscriptionPlan: Bool?
    var date: String?
    var time: String?
    var paymentType: String?
    var serviceTypeFor: String?
    var address: String?
    var latitude: Double?
    var longitude: Double?
    var extras: [Extra]?
    var vehicleId: Int?
}

struct Extra: Codable {
    var extrasId: Int
    var extraName: String
}
