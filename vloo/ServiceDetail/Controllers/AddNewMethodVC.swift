//
//  AddNewMethodVC.swift
//  vloo
//
//  Created by Maroofff  on 09/12/24.
//

import UIKit

class AddNewMethodVC: UIViewController {
    
    var main_vc = UIViewController()

    override func viewDidLoad() {
        super.viewDidLoad()

    }
    

    @IBAction func btnBackClk(_ sender: UIButton) {
        self.dismiss(animated: true)
    }

    @IBAction func btnBookNowClk(_ sender: UIButton) {
        self.dismiss(animated: true) {
            defaults.set(true, forKey: CONSTANT.KEY.is_booked)
            self.main_vc.moveToVC(DashboardTabVC.instantiate(fromAppStoryboard: .dashboard))
        }
    }
}
