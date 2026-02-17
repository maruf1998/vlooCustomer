//
//  MoreVC.swift
//  vloo
//
//  Created by Maroofff  on 10/04/25.
//

import UIKit
import Kingfisher

class MoreVC: UIViewController {
    
    //MARK: - Outlets
    @IBOutlet weak var tblOptions: UITableView!
    @IBOutlet weak var imgProfile: RoundImageView!
    @IBOutlet weak var lblName: UILabel!
    @IBOutlet weak var lblNumber: UILabel!
    
    //MARK: - Variables
//    var MenuList = ["Add a Car".localized,
//                    "Add Address".localized,
//                    "My Orders".localized,
//                    "Change Language".localized,
//                    "About Us".localized,
//                    "Contact Us".localized,
//                    "Help".localized,
//                    "Privacy and Conditions".localized,
//                    "Sign Out".localized]
    var MenuList: [String] = []
    var icons = ["car","Address","my_orders", "change_language" ,"support","contact","help","privacy","sign_out"]

    
    override func viewDidLoad() {
        super.viewDidLoad()
        
    }
    
    override func viewWillAppear(_ animated: Bool) {
        //customSetup()
        setupMenuList()   // 🔥 Refresh localized strings
        customSetup()
        tblOptions.reloadData()
    }
    
    func setupMenuList() {
        MenuList = ["Add a Car".localized,
                    "Add Address".localized,
                    "My Orders".localized,
                    "Change Language".localized,
                    "About Us".localized,
                    "Contact Us".localized,
                    "Help".localized,
                    "Privacy and Conditions".localized,
                    "Sign Out".localized]
    }
    
    //MARK: - Custom Functions
    func customSetup() {
        self.lblName.text = RegisterModule.data.name
        self.lblNumber.text = RegisterModule.data.countryCode + " " + RegisterModule.data.mobile
        self.imgProfile.kf.indicatorType = .activity
        self.imgProfile.kf.setImage(with: URL(string: RegisterModule.data.image) , placeholder: UIImage(named: "profile-picture"))
    }

    @IBAction func btnProfile(_ sender: UIButton) {
        self.moveToVC(CreateAnAccountVC.instantiate(fromAppStoryboard: .location))
    }
    
}

extension MoreVC: UITableViewDataSource, UITableViewDelegate {
    
    func numberOfSections(in tableView: UITableView) -> Int {
        return 1
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return MenuList.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell{
        let cell1 = tableView.dequeueReusableCell(withIdentifier: "SearchTableViewCell", for: indexPath) as! SearchTableViewCell
        cell1.selectionStyle = .none
        let path = MenuList[indexPath.row]
        let image = icons[indexPath.row]
        
        cell1.lblTitle.text = path
        cell1.imgIcon.image = UIImage(named: image)
        cell1.lblWalletAmount.isHidden = true
        
        return cell1
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        if indexPath.row == 0 {
            self.moveToVC(SelectSavedCarVC.instantiate(fromAppStoryboard: .service_detail))
        } else if indexPath.row == 1 {
            let vc = AddressListVC.instantiate(fromAppStoryboard: .service_detail)
            vc.isFromMenu = true
            self.moveToVC(vc)
        } else if indexPath.row == 2 {
            self.moveToVC(OrderHistoryVC.instantiate(fromAppStoryboard: .side_menu))
        } else if indexPath.row == 3 {
            self.moveToVC(ChangeLanguageVC.instantiate(fromAppStoryboard: .side_menu))
        } else if indexPath.row == 4 {
            self.moveToVC(AboutUsVC.instantiate(fromAppStoryboard: .side_menu))
        } else if indexPath.row == 5 {
            self.moveToVC(ContactUsVC.instantiate(fromAppStoryboard: .side_menu))
        } else if indexPath.row == 6 {
            self.moveToVC(HelpVC.instantiate(fromAppStoryboard: .side_menu))
        } else if indexPath.row == 7 {
            self.moveToVC(PrivacyPolicyVC.instantiate(fromAppStoryboard: .side_menu))
        } else {
            self.showSignOutAlert(on: self)
        }
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 55
    }
    
    func showSignOutAlert(on viewController: UIViewController) {
        let alert = UIAlertController(title: "Sign Out".localized,
                                      message: "Are you sure you want to sign out?".localized,
                                      preferredStyle: .alert)
        let signOutAction = UIAlertAction(title: "Sign Out".localized, style: .destructive) { _ in
            defaults.removeObject(forKey: CONSTANT.USERDEFAULTS.user_info)
            self.moveToVC(LoginVC.instantiate(fromAppStoryboard: .auth))
        }
        let cancelAction = UIAlertAction(title: "Cancel".localized, style: .cancel, handler: nil)
        alert.addAction(signOutAction)
        alert.addAction(cancelAction)
        viewController.present(alert, animated: true, completion: nil)
    }

    
}
