//
//  PreviewOrderVC.swift
//  vloo
//
//  Created by Maroofff  on 10/02/25.
//

import UIKit

class PreviewOrderVC: UIViewController {
    
    //MARK: -- Outlets
    @IBOutlet weak var extrasTableList: UITableView!
    
    var selected_Service_Obj = ServiceListObject()
    var selected_Car_Obj = MyCarDetailObject()
    var selected_Address_Obj = AddressObject()
    var selected_Date_Time = ""
    var appoinment_Date_Time = ""

    
    override func viewDidLoad() {
        super.viewDidLoad()

    }
    

    //MARK: --- Actions
    @IBAction func btnGoToPaymentClk(_ sender: UIButton) {
        self.navigationController?.pushViewController(PaymentMethodVC.instantiate(fromAppStoryboard: .service_detail), animated: true)
    }
    
    @IBAction func btnBackClk(_ sender: UIButton) {
        self.popVC()
    }

}


extension PreviewOrderVC: UITableViewDelegate, UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return 3
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: ExtraItemsCell.identifier, for: indexPath) as! ExtraItemsCell
//        let item = ExtraServicesModule.data[indexPath.section]
//        let itemImages = ["extra_item_1","extra_item_2","extra_item_3"]
//        let itemNames = ["Driving Gloves","Sweater Tissue","Freshener"]
//        cell.lblItem.text = item.name
//        cell.imgItem.setImage(strImg: item.image)   //.image = UIImage(named: itemImages[indexPath.section])
//        cell.isItemSelected = selectedExtras.contains(item._id)
        
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
      
    }
 
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 30
    }
}
