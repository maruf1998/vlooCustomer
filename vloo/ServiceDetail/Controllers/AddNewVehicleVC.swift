//
//  AddNewVehicleVC.swift
//  vloo
//
//  Created by Maroofff   on 30/07/25.
//

import UIKit
import ObjectMapper
import DropDown
import SVProgressHUD
import Alamofire

class AddNewVehicleVC: UIViewController {

    @IBOutlet weak var txtCarBrand: UITextField!
    @IBOutlet weak var txtCarModel: UITextField!
    @IBOutlet weak var txtYear: UITextField!
    @IBOutlet weak var txtNumberPlate_text: UITextField!
    @IBOutlet weak var txtNumberPlatw_number: UITextField!
    @IBOutlet weak var imgCarColor: UIImageView!
    @IBOutlet weak var colorWell: UIColorWell!
    
    var AddCarModule : SuccessModel = SuccessModel()
    var selectedBrandId: Int = 0
    var selectedModelId: Int = 0
    var selectedHEXColor: String = ""
    
    override func viewDidLoad() {
        super.viewDidLoad()

        configureDropDownAppearance()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        updateBorderColors()
    }
    
    override func traitCollectionDidChange(_ previousTraitCollection: UITraitCollection?) {
        super.traitCollectionDidChange(previousTraitCollection)
        
        if self.traitCollection.hasDifferentColorAppearance(comparedTo: previousTraitCollection) {
            updateBorderColors()
            configureDropDownAppearance()
        }
    }
    

    @IBAction func btnBack(_ sender: UIButton) {
        self.navigationController?.popViewController(animated: true)
    }
    
    @IBAction func btnAddNewCar(_ sender: UIButton) {
        if self.txtCarBrand.text == "" {
            self.view.makeToast("Please select car brand.".localized)
        } else if self.txtCarModel.text == "" {
            self.view.makeToast("Please select car model.".localized)
        } else if self.txtYear.text == "" {
            self.view.makeToast("Please enter year.".localized)
        } else if self.txtNumberPlate_text.text == "" {
            self.view.makeToast("Please enter number plate text.".localized)
        } else if self.txtNumberPlatw_number.text == "" {
            self.view.makeToast("Please enter number plate text.".localized)
        } else if colorWell.selectedColor == nil {
            self.view.makeToast("Please select a color.".localized)
        } else {
            self.Add_Car_API()
        }
    }
    
    @IBAction func btnColorPickerClk(_ sender: UIButton) {
        let colorPickerVC = UIColorPickerViewController()
        colorPickerVC.delegate = self
            // Force reset to Grid mode by setting a new color
        let color = colorWell.selectedColor ?? UIColor.white
        colorPickerVC.selectedColor = color
        present(colorPickerVC, animated: true) {}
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
    
    func getModelsFromBrand() -> [CarModelObject] {
        guard let selectedBrand = MasterDataModule.car_list.first(where: {$0.id == selectedBrandId}) else { return [] }
        let models = selectedBrand.car_models
        return models
    }
    
}


extension AddNewVehicleVC: UIColorPickerViewControllerDelegate {
    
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


extension AddNewVehicleVC {
    
    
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
            self.AddCarModule = Mapper<SuccessModel>().map(JSONObject: JSON.rawValue)!
            if self.AddCarModule.status == 1 {
                self.view.makeToast(self.AddCarModule.message)
                self.navigationController?.popViewController(animated: true)
            }else{
                self.view.makeToast(self.AddCarModule.message)
            }
            
        }) { (Error) in
            print(Error)
            self.view.makeToast(Error.localizedDescription)
            SVProgressHUD.dismiss()
        }
    }
    
    
}
