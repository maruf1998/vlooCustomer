//
//  SelectTimeSlotVC.swift
//  vloo
//
//  Created by Maroofff   on 08/08/25.
//

import UIKit
import ObjectMapper
import SwiftyJSON
import SVProgressHUD

class SelectTimeSlotVC: UIViewController {

    @IBOutlet weak var dateCollectionView: UICollectionView!
    @IBOutlet weak var lblCurrentMonth: UILabel!
    @IBOutlet weak var cllTimeSlots: UICollectionView!
    
    @IBOutlet weak var btnLeftArrow: UIButton!
    @IBOutlet weak var btnRightArrow: UIButton!
    
    @IBOutlet weak var lblNoData: UILabel!
    
    var cllTimeSlotsObservation: NSKeyValueObservation?
    var currentMonth = Date() // Current month
    var datesInMonth: [Date] = [] // Dates to display
    var selectedDate: Date? // Selected date
    var selected_time_slot_index = -1
    let dateFormatter = DateFormatter()
    
    var TimeSlotModule : TimeSlotModel = TimeSlotModel()
    var SelectedDateString = ""
    var CurrentDateTime = Date()
    
    var selected_Service_Obj = ServiceListObject()
    var selected_Car_Obj = MyCarDetailObject()
    var selected_Address_Obj = AddressObject()
    var selected_Extras = ""
    var selected_Extras_Price = 0
    var BookServiceModule : BookingModel = BookingModel()
    
    var main_vc = UIViewController()
    var CheckoutModule : CheckoutModel = CheckoutModel()
    
    
    override func viewDidLoad() {
        super.viewDidLoad()

    }
    
    override func viewWillAppear(_ animated: Bool) {
        customSetup()
    }
    
    
    //MARK: --- Custom Functions
    func customSetup() {
        
        if UserDefaults.standard.value(forKey: CONSTANT.KEY.APP_LANGUAGE) as? String == "ar" {
            self.btnRightArrow.setImage(UIImage(named: "Path 1"), for: .normal)
            self.btnLeftArrow.setImage(UIImage(named: "Path 1 (1)"), for: .normal)
        } else {
            self.btnLeftArrow.setImage(UIImage(named: "Path 1"), for: .normal)
            self.btnRightArrow.setImage(UIImage(named: "Path 1 (1)"), for: .normal)
        }
        
        cllTimeSlotsObservation = cllTimeSlots.observe(\.contentSize, options: .new, changeHandler: { [weak self] (tv, _) in
            guard let self = self else { return }
           
        })
        updateMonthYearLabel()
        reloadDatesForCurrentMonth()
    }

    func updateMonthYearLabel() {
        dateFormatter.dateFormat = "MMMM, yyyy"
        lblCurrentMonth.text = dateFormatter.string(from: currentMonth)
        
        // Update button visibility
        updateButtonVisibility()
    }
    
    func updateButtonVisibility() {
        let calendar = Calendar.current
        let today = calendar.startOfDay(for: Date())
        
        // 1. Hide previous button if current month == today's month
        let todayComponents = calendar.dateComponents([.year, .month], from: today)
        let currentComponents = calendar.dateComponents([.year, .month], from: currentMonth)
        btnLeftArrow.isHidden = (todayComponents.year == currentComponents.year &&
                                     todayComponents.month == currentComponents.month)
        
//        // 2. Hide next button if moving forward goes beyond +30 days
//        if let maxDate = calendar.date(byAdding: .day, value: 30, to: today),
//           let nextMonth = calendar.date(byAdding: .month, value: 1, to: currentMonth) {
//            btnRightArrow.isHidden = nextMonth > maxDate
//        } else {
//            btnRightArrow.isHidden = false
//        }
    }
    
    func reloadDatesForCurrentMonth() {
        let calendar = Calendar.current
        guard let range = calendar.range(of: .day, in: .month, for: currentMonth) else { return }
        
        // Build all dates in current month
        let allDates = range.compactMap { day -> Date? in
            let components = calendar.dateComponents([.year, .month], from: currentMonth)
            return calendar.date(from: DateComponents(year: components.year, month: components.month, day: day))
        }
        
        // Filter: keep only today and future dates
        let today = calendar.startOfDay(for: Date())
        datesInMonth = allDates.filter { $0 >= today }
        
        // Set selected date = today
        selectedDate = today
        
        dateCollectionView.reloadData()
        
        // Scroll to today's index
        if let todayIndex = datesInMonth.firstIndex(of: today) {
            DispatchQueue.main.async {
                self.dateCollectionView.scrollToItem(at: IndexPath(item: todayIndex, section: 0), at: .centeredHorizontally, animated: false)
            }
        }
        
        // Call API for today
        callAPIForDate(today)
    }

    

    @IBAction func btnBack(_ sender: UIButton) {
        self.navigationController?.popViewController(animated: true)
    }
    
    @IBAction func btnNext(_ sender: UIButton) {
        if self.selected_time_slot_index < 0{
            self.view.makeToast("Please select the time slot when you want to get your car washed.".localized)
        }else{
            self.APIGeneratePaymentIntent()
            //self.APIServiceBooking()
        }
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
    
    
    private func callAPIForDate(_ date: Date) {
        dateFormatter.dateFormat = "yyyy-MM-dd"
        let formattedDate = dateFormatter.string(from: date)
        self.SelectedDateString = formattedDate
        APIGetServiceTimeSlot(slotDate: formattedDate)
    }

    //MARK: GET SERVICE SLOT API
    func APIGetServiceTimeSlot(slotDate: String) {
        let param = [
            "service_id": self.selected_Service_Obj.id,
            "address_id": self.selected_Address_Obj.id,
            "slot_date": slotDate
        ] as [String: AnyObject]

        AFWrapper.requestPOSTURLWithJson(CONSTANT.URLS.GET_SERVICE_TIMESLOT_API,
                                         params: param,
                                         headers: nil,
                                         success: { [weak self] json in
            guard let self = self else { return }
            self.TimeSlotModule = Mapper<TimeSlotModel>().map(JSONObject: json.rawValue) ?? TimeSlotModel()
            print(json)
            if self.TimeSlotModule.status == 1 {
                self.lblNoData.isHidden = self.TimeSlotModule.data.count != 0
                self.cllTimeSlots.reloadData()
            } else {
                self.cllTimeSlots.reloadData()
                self.view.makeToast(self.TimeSlotModule.message)
            }
        }, failure: { [weak self] error in
            self?.view.makeToast(error.localizedDescription)
        })
    }
        
    
    //MARK: Service Booking API
    func APIServiceBooking() {
        let param = [
            "service_id": self.selected_Service_Obj.id,
            "car_id": self.selected_Car_Obj.id,
            "address_id": self.selected_Address_Obj.id,
            "service_date": self.SelectedDateString,
            "slot_start_time": self.TimeSlotModule.data[self.selected_time_slot_index].start_time,
            "slot_end_time": self.TimeSlotModule.data[self.selected_time_slot_index].end_time,
            "extras_id":self.selected_Extras
        ] as [String: AnyObject]
        
        AFWrapper.requestPOSTURLWithJson(CONSTANT.URLS.SERVICE_BOOKING_API,
                                         params: param,
                                         headers: nil,
                                         success: { [weak self] json in
            guard let self = self else { return }
            self.BookServiceModule = Mapper<BookingModel>().map(JSONObject: json.rawValue) ?? BookingModel()
            print(json)
            if self.BookServiceModule.status == 1 {
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                    let vc = DashboardTabVC.instantiate(fromAppStoryboard: .dashboard)
                    LatestBookingObject = self.BookServiceModule.data
                    defaults.set(true, forKey: CONSTANT.KEY.is_booked)
                    self.navigationController?.pushViewController(vc, animated: true)
                }
            } else {
                self.view.makeToast(self.BookServiceModule.message)
            }
        }, failure: { [weak self] error in
            self?.view.makeToast(error.localizedDescription)
        })
    }
    
    
    //MARK: Generate Payment Intent API
    func APIGeneratePaymentIntent() {
        let total_Price = self.selected_Service_Obj.service_price + self.selected_Extras_Price
        let param = [
            "service_id": self.selected_Service_Obj.id,
            "car_id": self.selected_Car_Obj.id,
            "address_id": self.selected_Address_Obj.id,
            "service_date": self.SelectedDateString,
            "slot_start_time": self.TimeSlotModule.data[self.selected_time_slot_index].start_time,
            "slot_end_time":self.TimeSlotModule.data[self.selected_time_slot_index].end_time,
            "amount": total_Price
        ] as [String: AnyObject]
        AFWrapper.requestPOSTURLWithJson(CONSTANT.URLS.GENERATE_PAYMENT_INTENT_API,
                                         params: param,
                                         headers: nil,
                                         success: { [weak self] json in
            guard let self = self else { return }
            self.CheckoutModule = Mapper<CheckoutModel>().map(JSONObject: json.rawValue) ?? CheckoutModel()
            print(json)
            if self.CheckoutModule.status == 1 {
                let vc = WebViewVC.instantiate(fromAppStoryboard: .service_detail)
                vc.PaymentURL = self.CheckoutModule.checkoutUrl
                vc.selected_Service_Obj = self.selected_Service_Obj
                vc.selected_Car_Obj = self.selected_Car_Obj
                vc.selected_Address_Obj = self.selected_Address_Obj
                vc.selected_Extras = self.selected_Extras
                vc.SelectedDateString = self.SelectedDateString
                vc.StartTime = self.TimeSlotModule.data[self.selected_time_slot_index].start_time
                vc.EndTIme = self.TimeSlotModule.data[self.selected_time_slot_index].end_time
                self.moveToVC(vc)
            } else {
                self.view.makeToast(self.CheckoutModule.message)
            }
        }, failure: { [weak self] error in
            self?.view.makeToast(error.localizedDescription)
        })
    }
    
}


extension SelectTimeSlotVC: UICollectionViewDelegate, UICollectionViewDataSource, UICollectionViewDelegateFlowLayout {
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        if collectionView == dateCollectionView {
            return self.datesInMonth.count
        } else {
            return self.TimeSlotModule.data.count
        }
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
     
        if collectionView == dateCollectionView {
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
            
        } else {
            
            let cell = collectionView.dequeueReusableCell(withReuseIdentifier: TimeSlotsCell.identifier, for: indexPath) as! TimeSlotsCell
            cell.viewTimeSlot.borderColor = .get_custom_color(with: .timeSlotBorder)
            cell.lblTimeSlot.text = self.TimeSlotModule.data[indexPath.row].start_time + " - " + self.TimeSlotModule.data[indexPath.row].end_time
            
            let currentDateTime = Date()
            let twoHoursLater = Calendar.current.date(byAdding: .hour, value: self.TimeSlotModule.slot_disable_before , to: currentDateTime)!

            let dateFormatter = DateFormatter()
            dateFormatter.dateFormat = "yyyy-MM-dd HH:mm"
            dateFormatter.timeZone = TimeZone.current

            let item = "\(self.SelectedDateString) \(self.TimeSlotModule.data[indexPath.row].start_time)"
            if let date = dateFormatter.date(from: item) {
                
                if date <= twoHoursLater {
                    // Blocked slot (within 2 hours from now or in the past)
                    cell.viewTimeSlot.borderWidth = 0
                    cell.lblTimeSlot.textColor = .get_custom_color(with: .timeSlotText)
                    cell.viewTimeSlot.backgroundColor = .get_custom_color(with: .BlockedSlot)
                } else {
                    // Normal available/unavailable handling
                    if self.TimeSlotModule.data[indexPath.row].status == "Available" {
                        if indexPath.row == selected_time_slot_index {
                            cell.viewTimeSlot.borderWidth = 0
                            cell.lblTimeSlot.textColor = .white
                            cell.viewTimeSlot.backgroundColor = .get_custom_color(with: .splash_bg)
                        } else {
                            cell.viewTimeSlot.borderWidth = 1
                            cell.lblTimeSlot.textColor = .get_custom_color(with: .timeSlotText)
                            cell.viewTimeSlot.backgroundColor = .clear
                        }
                    } else {
                        cell.viewTimeSlot.borderWidth = 0
                        cell.lblTimeSlot.textColor = .get_custom_color(with: .timeSlotText)
                        cell.viewTimeSlot.backgroundColor = .get_custom_color(with: .BlockedSlot)
                    }
                }
            }
           
            return cell
        }
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        if collectionView == dateCollectionView {
            let width = ((collectionView.bounds.width/6) - 10)
            return CGSize(width: width, height: 70)
        } else {
            let width = ((collectionView.bounds.width - 20)/3)
            return CGSize(width: width, height: 40)
        }
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        if collectionView == dateCollectionView {
            let date = datesInMonth[indexPath.item]
            selectedDate = date
            dateCollectionView.reloadData()
            self.selected_time_slot_index = -1
            // Call API when date is changed
            callAPIForDate(date)
        }else {
            if self.TimeSlotModule.data[indexPath.row].status == "Available"{
                selected_time_slot_index = indexPath.row
                cllTimeSlots.reloadData()
            }
        }
    }
    
}
