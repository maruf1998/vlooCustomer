//
//  ChangeLanguageVC.swift
//  vloo
//
//  Created by Maroofff   on 30/08/25.
//

import UIKit
import ObjectMapper
import SVProgressHUD
import Alamofire

class ChangeLanguageVC: UIViewController {

    @IBOutlet weak var imgEnglishSelected: UIImageView!
    @IBOutlet weak var imgArabicSelected: UIImageView!
    @IBOutlet weak var imgBengaliSelected: UIImageView!
    
    @IBOutlet weak var btnBak: UIButton!
    @IBOutlet weak var lblTitle: UILabel!
    @IBOutlet weak var btnSave: UIButton!
    
    var selected_index = 1
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
    }
    
    override func viewWillAppear(_ animated: Bool) {
        
        if RegisterModule.data.active_language == "ar"{
            changeLanguage(RegisterModule.data.active_language)
            UIView.appearance().semanticContentAttribute = .forceRightToLeft
            self.btnSave.setTitle("Save".localized, for: .normal)
            self.lblTitle.text = "Change Language".localized
            self.btnBak.setImage(UIImage(named: "Arrow - Right"), for: .normal)
            UIView.appearance().semanticContentAttribute = .forceRightToLeft
        }else{
            changeLanguage(RegisterModule.data.active_language)
            UIView.appearance().semanticContentAttribute = .forceLeftToRight
            self.btnSave.setTitle("Save".localized, for: .normal)
            self.lblTitle.text = "Change Language".localized
            self.btnBak.setImage(UIImage(named: "Arrow - Left"), for: .normal)
            UIView.appearance().semanticContentAttribute = .forceLeftToRight
        }
        
        if let lang = UserDefaults.standard.value(forKey: CONSTANT.KEY.APP_LANGUAGE) as? String {
            switch lang {
            case "en":
                selected_index = 1
                manageSelectioin()
            case "ar":
                selected_index = 2
                manageSelectioin()
            case "bn":
                selected_index = 3
                manageSelectioin()
            default:
                selected_index = 1
                manageSelectioin()
            }
        }
        
        manageImageViewClicks()
    }
    

    func manageImageViewClicks() {
        imgEnglishSelected.superview?.addTapGestureRecognizer {
            self.selected_index = 1
            self.manageSelectioin()
        }
        imgArabicSelected.superview?.addTapGestureRecognizer {
            self.selected_index = 2
            self.manageSelectioin()
        }
        imgBengaliSelected.superview?.addTapGestureRecognizer {
            self.selected_index = 3
            self.manageSelectioin()
        }
    }
    
    func manageSelectioin() {
        imgEnglishSelected.image = selected_index == 1 ? UIImage(named: "radio_selected") : UIImage(named: "radio_unselected")
        imgArabicSelected.image = selected_index == 2 ? UIImage(named: "radio_selected") : UIImage(named: "radio_unselected")
        imgBengaliSelected.image = selected_index == 3 ? UIImage(named: "radio_selected") : UIImage(named: "radio_unselected")
    }
 

    @IBAction func btnBackClk(_ sender: UIButton) {
        self.popVC()
    }
    
    @IBAction func btnSave(_ sender: UIButton) {
        
        let index = self.selected_index
        
        switch index {
        case 1:
            Change_Language_API(Lang: "en")
        case 2:
            Change_Language_API(Lang: "ar")
        case 3:
            Change_Language_API(Lang: "bn")
        default:
            Change_Language_API(Lang: "en")
        }
    }
    
    
    //MARK: --- Change_Language_API
    func Change_Language_API(Lang:String)
    {
        SVProgressHUD.show()
        let Param = [  "lang":Lang  ] as [String : Any]
        print(Param)
        AFWrapper.requestPOSTURLWithJson(CONSTANT.URLS.CHANGE_LANGUAGE_API, params: Param as [String : AnyObject], headers: ["Content-Type" : "application/json" , "Authorization":UserDefaults.standard.string(forKey: CONSTANT.USERDEFAULTS.token)!], success: { (JSON) in
            SVProgressHUD.dismiss()
            print(JSON)
            RegisterModule = Mapper<RegisterModel>().map(JSONObject: JSON.rawValue)!
            if RegisterModule.status == 1 {
                
                self.ApiGetMasterData()
                
                let data = NSKeyedArchiver.archivedData(withRootObject: JSON.rawValue)
                userDefaults.set(data, forKey: CONSTANT.USERDEFAULTS.user_info)
                userDefaults.set(RegisterModule.data.token, forKey: CONSTANT.USERDEFAULTS.token)
                
                if RegisterModule.data.active_language == "ar"{
                    changeLanguage(RegisterModule.data.active_language)
                    UIView.appearance().semanticContentAttribute = .forceRightToLeft
                }else{
                    changeLanguage(RegisterModule.data.active_language)
                    UIView.appearance().semanticContentAttribute = .forceLeftToRight
                }
                
                let vc = DashboardTabVC.instantiate(fromAppStoryboard: .dashboard)
                self.navigationController?.pushViewController(vc, animated: true)
               
            } else {
                self.view.makeToast(RegisterModule.message)
            }
            
        }) { (Error) in
            print(Error)
            self.view.makeToast(Error.localizedDescription)
            SVProgressHUD.dismiss()
        }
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
