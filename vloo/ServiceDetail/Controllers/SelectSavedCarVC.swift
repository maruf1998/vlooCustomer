//
//  SelectSavedCarVC.swift
//  vloo
//
//  Created by Maroofff  on 09/12/24.
//

import UIKit
import ObjectMapper
import SwiftyJSON
import SVProgressHUD

class SelectSavedCarVC: UIViewController {
    
    @IBOutlet weak var tblSavedCars: UITableView!
    @IBOutlet weak var btnNext: UIButton!
    @IBOutlet weak var lblTitle: UILabel!
    @IBOutlet weak var lblNoData: UILabel!
    
    var selectedIndex = -1
    var MyCarsListModule: MyCarListModel = MyCarListModel()
    var DeleteCarModule : SuccessModel = SuccessModel()
    var isFromBooking = false
    
    var selected_Service_Obj = ServiceListObject()
    
    
    override func viewDidLoad() {
        super.viewDidLoad()

        tblSavedCars.delegate = self
        tblSavedCars.dataSource = self
    }
    
    override func viewWillAppear(_ animated: Bool) {
        customSetup()
    }
    
    //MARK: -- Custom Functions
    func customSetup() {
        APIGetMyCars()
        
        if self.isFromBooking {
            self.lblTitle.text = "Select Car".localized
            self.btnNext.isHidden = false
        }else{
            self.lblTitle.text = "Saved Cars".localized
            self.btnNext.isHidden = true
        }
    }
    
    func APIGetMyCars() {
        AFWrapper.requestGETURLWithHeader(CONSTANT.URLS.CARS_API, params: nil, headers: nil, success: { [self] json in
            print(json)
            MyCarsListModule = Mapper<MyCarListModel>().map(JSONObject: json.rawValue)!
            if MyCarsListModule.status == 1 {
                self.lblNoData.isHidden = self.MyCarsListModule.data.count != 0
                tblSavedCars.reloadData()
            } else {
                self.view.makeToast(MyCarsListModule.message)
            }
        }, failure: { error in
            self.view.makeToast(error.localizedDescription)
        })
    }
    
    @IBAction func btnBackClk(_ sender: UIButton) {
        self.popVC()
    }
    
    @IBAction func btnNextClk(_ sender: UIButton) {
        if self.selectedIndex < 0{
            self.view.makeToast("Please select the car that you want to get washed.".localized)
        }else{
            let vc = AddressListVC.instantiate(fromAppStoryboard: .service_detail)
            vc.selected_Service_Obj = self.selected_Service_Obj
            vc.selected_Car_Obj = self.MyCarsListModule.data[self.selectedIndex]
            self.moveToVC(vc)
        }
    }
    
    @IBAction func btnAddNewCar(_ sender: UIButton) {
        let vc = AddNewVehicleVC.instantiate(fromAppStoryboard: .service_detail)
        self.moveToVC(vc)
    }
    
}

extension SelectSavedCarVC: UITableViewDelegate, UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return MyCarsListModule.data.count
    }
    
    func numberOfSections(in tableView: UITableView) -> Int {
        return 1
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "saved_car_cell", for: indexPath) as! ExtraItemsCell
        cell.selectionStyle = .none
        let vehicle = MyCarsListModule.data[indexPath.row]
        
        if self.isFromBooking {
            cell.imgCheckBox.image = self.selectedIndex == indexPath.row ? UIImage(named: "radio_selected") : UIImage(named: "radio_unselected")
            cell.selectView.isHidden = false
            cell.deleteView.isHidden = true
        }else{
            cell.imgCheckBox.isHidden = true
            cell.selectView.isHidden = true
            cell.deleteView.isHidden = false
        }
        
        cell.imgItem.tintColor = UIColor.hexStringToUIColor(hex: vehicle.colour_code)
        cell.lblItem.text = vehicle.car_brand
        cell.lblPrice.text = vehicle.car_model + ", " + vehicle.year
        
        cell.btnDelete.tag = indexPath.section
        cell.btnDelete.addTarget(self, action: #selector(Delete), for: .touchUpInside)
        
        return cell
    }
    
    @objc func Delete(_ sender: UIButton) {
        self.showDeleteAlert(on: self, CarID: self.MyCarsListModule.data[sender.tag].id)
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        if self.isFromBooking {
            self.selectedIndex = indexPath.row
            self.tblSavedCars.reloadData()
        }
    }
    
    func showDeleteAlert(on viewController: UIViewController, CarID:Int) {
        let alert = UIAlertController(title: "Delete".localized,
                                      message: "Are you sure you want to delete this car?".localized,
                                      preferredStyle: .alert)
        let signOutAction = UIAlertAction(title: "Delete".localized, style: .destructive) { _ in
            self.DeleteCar_API(CarID: CarID)
        }
        let cancelAction = UIAlertAction(title: "Cancel".localized, style: .cancel, handler: nil)
        alert.addAction(signOutAction)
        alert.addAction(cancelAction)
        viewController.present(alert, animated: true, completion: nil)
    }
    
    //MARK: --- DeleteCar_API
    func DeleteCar_API(CarID:Int)
    {
        SVProgressHUD.show()
        let Param = [  "car_id": CarID  ] as [String : Any]
        print(Param)
        AFWrapper.requestDeleteUrlWithParam(CONSTANT.URLS.CARS_API, params: Param as [String : AnyObject], headers: ["Content-Type" : "application/json" , "Authorization":UserDefaults.standard.string(forKey: CONSTANT.USERDEFAULTS.token)!], success: { (JSON) in
            SVProgressHUD.dismiss()
            print(JSON)
            self.DeleteCarModule = Mapper<SuccessModel>().map(JSONObject: JSON.rawValue)!
            if self.DeleteCarModule.status == 1 {
                self.APIGetMyCars()
            } else {
                self.view.makeToast(self.DeleteCarModule.message)
            }
            
        }) { (Error) in
            print(Error)
            SVProgressHUD.dismiss()
        }
    }
    
    
}
