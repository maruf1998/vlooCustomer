//
//  MenuViewController.swift
//  AKSwiftSlideMenu
//
//  Created by Ashish on 21/09/15.
//  Copyright (c) 2015 Kode. All rights reserved.
//

import UIKit

protocol SlideMenuDelegate {
    func slideMenuItemSelectedAtIndex(_ index : Int32, title : String)
}

class MenuViewController: BaseViewController {
    
    @IBOutlet weak var imgProfile: RoundImageView!
    @IBOutlet weak var lblName: UILabel!
    @IBOutlet weak var tblVw: UITableView!
    @IBOutlet weak var vwTable: UIView!
    @IBOutlet weak var viewTop: UIView!
    @IBOutlet var btnCloseMenuOverlay : UIButton!
    @IBOutlet weak var aspectRatio: NSLayoutConstraint!
    

    var arrImage = NSArray()
    var delegate : SlideMenuDelegate?
    var selectedIndx = Int()
    var btnMenu : UIButton!
    
    var MenuList = ["Wallet".localized,
                    "Add a Car".localized,
                    "My Orders".localized,
                    "About Us".localized,
                    "Contact Us".localized,
                    "Help".localized,
                    "Privacy and Conditions".localized,
                    "Sign Out".localized]
    var icons = ["wallet","car","my_orders","support","contact","help","privacy","sign_out"]
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        imgProfile.addTapGestureRecognizer {
            self.moveToVC(CreateAnAccountVC.instantiate(fromAppStoryboard: .location))
        }
//        tblVw.register(UINib(nibName: "SearchTableViewCell", bundle: nil), forCellReuseIdentifier: "SearchTableViewCell")
    }
    
    override func viewWillAppear(_ animated: Bool) {
        tblVw.reloadData()
    }
    
    @IBAction func onCloseMenuClick(_ button:UIButton!){
        btnMenu.tag = 0
        var strString = String()
        if (self.delegate != nil) {
            var index = Int32(button.tag)
            if(button == self.btnCloseMenuOverlay){
                index = -1
                strString = ""
            }
            else
            {
                strString = MenuList[Int(index)]
            }
            delegate?.slideMenuItemSelectedAtIndex(index, title: strString)
        }
        
        //MARK: - Check if the current view controller is part of a tab bar controller
            if let tabBarController = self.tabBarController {
                // This means the button is part of a view controller within a tab bar controller
                
                // Option 1: Hide the tab bar when the side menu is opened (when navigating to another view)
                self.hidesBottomBarWhenPushed = false
                
                // Option 2: Temporarily hide the tab bar (to make it disappear while the side menu is visible)
                tabBarController.tabBar.isHidden = false
            }
        
        UIView.animate(withDuration: 0.3, animations: { () -> Void in
            self.view.frame = CGRect(x: -UIScreen.main.bounds.size.width, y: 0, width: UIScreen.main.bounds.size.width,height: UIScreen.main.bounds.size.height)
            self.view.layoutIfNeeded()
            self.view.backgroundColor = .init(white: 1.0, alpha: 0.9)//UIColor.init(red: 243/255.0, green: 243/255.0, blue: 243/255.0, alpha: 1)
            }, completion: { (finished) -> Void in
                self.view.removeFromSuperview()
                self.removeFromParent()
        })
    }
    
    func updateAspectRatio(multiplier: CGFloat) {
        // Deactivate the current constraint
        if let currentAspectRatio = aspectRatio {
            view.removeConstraint(currentAspectRatio)
        }

        // Create a new aspect ratio constraint with the desired multiplier
        let newAspectRatio = NSLayoutConstraint(item: imgProfile as Any,
                                                attribute: .width,
                                                relatedBy: .equal,
                                                toItem: imgProfile,
                                                attribute: .height,
                                                multiplier: multiplier,
                                                constant: 0)

        // Add the new constraint
        newAspectRatio.isActive = true

        // Store the new constraint in the IBOutlet reference
        aspectRatio = newAspectRatio

        // Trigger layout updates
        view.layoutIfNeeded()
    }

}

extension MenuViewController : UITableViewDataSource, UITableViewDelegate {
    
    func numberOfSections(in tableView: UITableView) -> Int {
        return 1
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return MenuList.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell
    {
//        if indexPath.row == MenuList.count {
//            let cell = tableView.dequeueReusableCell(withIdentifier: "app_version", for: indexPath)
//            return cell
//        } else {
            let cell1 = tableView.dequeueReusableCell(withIdentifier: "SearchTableViewCell", for: indexPath) as! SearchTableViewCell
            cell1.selectionStyle = .none
            let path = MenuList[indexPath.row]
            let image = icons[indexPath.row]
            
            cell1.lblTitle.text = path
            cell1.imgIcon.image = UIImage(named: image)
        cell1.lblWalletAmount.isHidden = indexPath.row != 0
            return cell1
//        }
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        UserDefaults.standard.set(indexPath.row, forKey: "selectedindx")
        let btn = UIButton(type: UIButton.ButtonType.custom)
        btn.tag = indexPath.row
        if indexPath.row == MenuList.count {
            
        } else {
            self.onCloseMenuClick(btn)
        }
    }
    
}
