//
//  AddressListVC.swift
//  vloo
//
//  Created by Maroofff   on 09/08/25.
//

import UIKit
import ObjectMapper
import SwiftyJSON
import SVProgressHUD

class AddressListVC: UIViewController {

    @IBOutlet weak var tblLocations: UITableView!
    @IBOutlet weak var lblTitle: UILabel!
    @IBOutlet weak var btnNext: UIButton!
    @IBOutlet weak var lblNoData: UILabel!
    
    var selectedAddressIndex = -1
    var AddressModule : AddressModel = AddressModel()
    var DeleteAddressModule : SuccessModel = SuccessModel()
    var isFromMenu = false
    
    var selected_Service_Obj = ServiceListObject()
    var selected_Car_Obj = MyCarDetailObject()
    var selected_Extras = ""
    var selected_Extras_Price = 0
    
    
    override func viewDidLoad() {
        super.viewDidLoad()

        APIGetAddress()
        
        if self.isFromMenu {
            self.lblTitle.text = "Saved Address".localized
            self.btnNext.isHidden = true
        }else{
            self.lblTitle.text = "Select Address".localized
            self.btnNext.isHidden = false
        }
        
    }
    

    @IBAction func btnBackClk(_ sender: UIButton) {
        self.navigationController?.popViewController(animated: true)
    }

    @IBAction func btnAddNewAddress(_ sender: UIButton) {
        let vc = AddNewAddressVC.instantiate(fromAppStoryboard: .service_detail)
        vc.onDoneBlock = { result in
            self.APIGetAddress()
        }
        self.moveToVC(vc)
    }
    
    @IBAction func btnNext(_ sender: UIButton) {
        if self.selectedAddressIndex < 0{
            self.view.makeToast("Please select the address where you want to get your car washed.".localized)
        }else{
            let vc = SelectTimeSlotVC.instantiate(fromAppStoryboard: .service_detail)
            vc.selected_Service_Obj = self.selected_Service_Obj
            vc.selected_Car_Obj = self.selected_Car_Obj
            vc.selected_Address_Obj = self.AddressModule.data[self.selectedAddressIndex]
            vc.selected_Extras = self.selected_Extras
            vc.selected_Extras_Price = self.selected_Extras_Price
            self.moveToVC(vc)
        }
    }
   
    
    func APIGetAddress() {
        AFWrapper.requestGETURLWithHeader(CONSTANT.URLS.ADDRESS_API, params: nil, headers: ["Content-Type" : "application/json" , "Authorization":UserDefaults.standard.string(forKey: CONSTANT.USERDEFAULTS.token)!], success: { [self] json in
            print(json)
            self.AddressModule = Mapper<AddressModel>().map(JSONObject: json.rawValue)!
            if self.AddressModule.status == 1 {
                self.lblNoData.isHidden = self.AddressModule.data.count != 0
                tblLocations.reloadData()
            } else {
                self.view.makeToast(self.AddressModule.message)
            }
        }, failure: { error in
            self.view.makeToast(error.localizedDescription)
        })
    }
    
}


extension AddressListVC: UITableViewDelegate, UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return self.AddressModule.data.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: SavedAddressCell.identifier, for: indexPath) as! SavedAddressCell
        cell.selectionStyle = .none
        cell.lblAddressTitle.text = self.AddressModule.data[indexPath.row].place_type
        cell.lblAddress.text = self.AddressModule.data[indexPath.row].house_no + ", " + self.AddressModule.data[indexPath.row].address
        
        if self.isFromMenu {
            cell.btnEdit.isHidden = false
            cell.btnDelete.isHidden = false
            cell.btnSelect.isHidden = true
            cell.imgSelected.isHidden = true
            cell.leadingContant.constant = 25
            cell.editView.isHidden = false
            cell.deleteView.isHidden = false
        }else{
            cell.btnEdit.isHidden = true
            cell.btnDelete.isHidden = true
            cell.btnSelect.isHidden = false
            cell.imgSelected.isHidden = false
            cell.leadingContant.constant = 50
            cell.editView.isHidden = true
            cell.deleteView.isHidden = true
            
            if self.selectedAddressIndex == indexPath.row {
                cell.imgAddressIcon.image = UIImage(named: "radio_selected")
            }else{
                cell.imgAddressIcon.image = UIImage(named: "radio_unselected")
            }
        }
       
        cell.btnEdit.tag = indexPath.row
        cell.btnEdit.addTarget(self, action: #selector(Edit), for: .touchUpInside)
        
        cell.btnSelect.tag = indexPath.row
        cell.btnSelect.addTarget(self, action: #selector(Select), for: .touchUpInside)
        
        cell.btnDelete.tag = indexPath.row
        cell.btnDelete.addTarget(self, action: #selector(Delete), for: .touchUpInside)
        
        return cell
    }
    

    @objc func Edit(_ sender: UIButton) {
        let vc = AddNewAddressVC.instantiate(fromAppStoryboard: .service_detail)
        vc.IsFromEdit = true
        vc.SelectedAddressObj = self.AddressModule.data[sender.tag]
        vc.onDoneBlock = { result in
            self.APIGetAddress()
        }
        self.moveToVC(vc)
    }
    
    @objc func Delete(_ sender: UIButton) {
        self.showDeleteAlert(on: self, AddressID: self.AddressModule.data[sender.tag].id)
    }
    
    @objc func Select(_ sender: UIButton) {
        self.selectedAddressIndex = sender.tag
        self.tblLocations.reloadData()
    }
    
    func showDeleteAlert(on viewController: UIViewController, AddressID:Int) {
        let alert = UIAlertController(title: "Delete".localized,
                                      message: "Are you sure you want to delete this address?".localized,
                                      preferredStyle: .alert)
        let signOutAction = UIAlertAction(title: "Delete".localized, style: .destructive) { _ in
            self.DeleteAddress_API(AddressID: AddressID)
        }
        let cancelAction = UIAlertAction(title: "Cancel".localized, style: .cancel, handler: nil)
        alert.addAction(signOutAction)
        alert.addAction(cancelAction)
        viewController.present(alert, animated: true, completion: nil)
    }
    
    //MARK: --- DeleteAddress_API
    func DeleteAddress_API(AddressID:Int)
    {
        SVProgressHUD.show()
        let Param = [  "address_id": AddressID  ] as [String : Any]
        print(Param)
        AFWrapper.requestDeleteUrlWithParam(CONSTANT.URLS.ADDRESS_API, params: Param as [String : AnyObject], headers: ["Content-Type" : "application/json" , "Authorization":UserDefaults.standard.string(forKey: CONSTANT.USERDEFAULTS.token)!], success: { (JSON) in
            SVProgressHUD.dismiss()
            print(JSON)
            self.DeleteAddressModule = Mapper<SuccessModel>().map(JSONObject: JSON.rawValue)!
            if self.DeleteAddressModule.status == 1 {
                self.APIGetAddress()
            } else {
                self.view.makeToast(self.DeleteAddressModule.message)
            }
            
        }) { (Error) in
            print(Error)
            SVProgressHUD.dismiss()
        }
    }
    
}
