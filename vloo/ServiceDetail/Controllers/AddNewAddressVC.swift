//
//  AddNewAddressVC.swift
//  vloo
//
//  Created by Maroofff   on 09/08/25.
//

import UIKit
import GoogleMaps
import ObjectMapper
import SwiftyJSON
import GooglePlaces
import SVProgressHUD
import DropDown

var CurLat = 0.0
var CurLong = 0.0

class AddNewAddressVC: UIViewController , GMSMapViewDelegate{
    
    @IBOutlet var mapView: UIView!
    @IBOutlet var pinImage: UIImageView!
    
    @IBOutlet weak var txtHouseNo: UITextField!
    @IBOutlet weak var txtAddress: UITextField!
    @IBOutlet weak var txtName: UITextField!
    
    @IBOutlet weak var saveBtnView: UIView!
    @IBOutlet weak var btnSave: UIButton!
    
    @IBOutlet weak var btnBack: UIButton!
    
    
    var GoogleMapView:GMSMapView!
    var geoCoder :CLGeocoder!
    
    var locationManager = CLLocationManager()
    var addressSearch: AddressSearchController?
    var _addressPickup : GMSPlace?
    var Latitude = 0.0
    var Longitude = 0.0
    var City = ""
    var State = ""
    var PlaceID = ""
    
    var AddAddressModule : SuccessModel = SuccessModel()
    var onDoneBlock : ((Bool) -> Void)?
    
    var IsFromEdit = false
    var SelectedAddressObj = AddressObject()
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        geoCoder = CLGeocoder()
        locationManager.delegate = self
        configureDropDownAppearance()
        
        if IsFromEdit {
            // Fill fields from existing address
            self.txtName.text = self.SelectedAddressObj.place_type
            self.txtHouseNo.text = self.SelectedAddressObj.house_no
            self.txtAddress.text = self.SelectedAddressObj.address
            self.Latitude = Double(self.SelectedAddressObj.lat) ?? 0.0
            self.Longitude = Double(self.SelectedAddressObj.long) ?? 0.0
            self.City = self.SelectedAddressObj.city
            self.State = self.SelectedAddressObj.state
            self.btnSave.setTitle("Update".localized, for: .normal)
            self.PlaceID = self.SelectedAddressObj.place_id
            
            // Show the map directly for the saved coordinates
            self.SetUpMap()
            
        } else {
            self.btnSave.setTitle("Save".localized, for: .normal)
            
            // Request location only for "add new" flow
            locationManager.requestWhenInUseAuthorization()
            locationManager.startUpdatingLocation()
        }
    }
    
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated) // No need for semicolon
        
    }
    
    
    @IBAction func btnBack(_ sender: UIButton) {
        self.navigationController?.popViewController(animated: true)
    }
    
    @IBAction func btnSearchAddress(_ sender: UIButton) {
        self.searchText()
    }
    
    @IBAction func btnSaveAddress(_ sender: UIButton) {
        if self.txtName.text == ""{
            self.view.makeToast("Please enter name of address.".localized)
        }else if self.txtHouseNo.text == ""{
            self.view.makeToast("Please enter house No, Building Name.".localized)
        }else if self.txtAddress.text == ""{
            self.view.makeToast("Please select Address.".localized)
        }else{
            if IsFromEdit {
                self.UpdateAddress_API(AddID: self.SelectedAddressObj.id)
            } else {
                self.SaveAddress_API()
            }
        }
    }
    
    @IBAction func btnCurrentLocation(_ sender: UIButton) {
        self.Latitude = CurLat
        self.Longitude = CurLong
        self.SetUpMap()
    }
    
    @IBAction func btnAddressTypeClk(_ sender: UIButton) {
        let dropDown = DropDown()
        dropDown.anchorView = sender
        dropDown.direction = .bottom
        dropDown.dataSource = ["Home","Work","Other"]
        dropDown.cellHeight = 50
        dropDown.selectionAction = { [unowned self] (index: Int, item: String) in
            print("Selected item: \(item) at index: \(index)")
            self.txtName.text = ["Home","Work","Other"][index]
        }
        dropDown.show()
    }

    func SetUpMap() {
        let camera = GMSCameraPosition.camera(withLatitude: self.Latitude, longitude: self.Longitude, zoom: 20)
        GoogleMapView = GMSMapView.map(withFrame: CGRect(x: 0, y: 0, width: self.mapView.frame.width, height: self.mapView.frame.height), camera: camera)
        GoogleMapView.delegate = self
        
        // 🌗 Apply dark or light mode style
        if traitCollection.userInterfaceStyle == .dark {
            if let styleURL = Bundle.main.url(forResource: "customDarkMapStyle", withExtension: "json") {
                GoogleMapView.mapStyle = try? GMSMapStyle(contentsOfFileURL: styleURL)
            }
        } else {
            GoogleMapView.mapStyle = nil // Light mode (default Google Maps)
        }
        
        self.mapView.addSubview(GoogleMapView)
        self.mapView.bringSubviewToFront(pinImage)
    }
    
    override func traitCollectionDidChange(_ previousTraitCollection: UITraitCollection?) {
        super.traitCollectionDidChange(previousTraitCollection)
        
        if previousTraitCollection?.userInterfaceStyle != traitCollection.userInterfaceStyle {
            SetUpMap() // Reload map with correct style
            configureDropDownAppearance()
        }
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
    
    func mapView(_ mapView: GMSMapView, idleAt position: GMSCameraPosition) {
        
        let lat = position.target.latitude
        let lng = position.target.longitude
        
        // Create Location
        let location = CLLocation(latitude: lat, longitude: lng)
        
        // Geocode Location
        geoCoder.reverseGeocodeLocation(location) { (placemarks, error) in
            if let placemarks = placemarks{
                if let location = placemarks.first?.location{
                    
                    if let addressDict = (placemarks.first?.addressDictionary as? NSDictionary){
                        let dict = JSON(addressDict)
                        //   self.cityTextField.text = dict["City"].stringValue
                        print(dict["City"].stringValue)
                        print(dict["State"].stringValue)
                        print(dict["Country"].stringValue)
                        print(dict["ZIP"].stringValue)
                        print(dict["Name"].stringValue)
                        print(lat)
                        print(lng)
                        var address:String = ""
                        for data in dict["FormattedAddressLines"].arrayValue{
                            if address == ""{
                                address = data.stringValue
                            }else{
                                address = address+", "+data.stringValue
                            }
                        }
                        print(address)
                        
                        // here you will get the Address.
                        self.txtAddress.text = address
                        self.Latitude = lat
                        self.Longitude = lng
                        self.City = dict["City"].stringValue
                        self.State = dict["State"].stringValue
                        
                        let area = placemarks.first?.subLocality ?? ""
                        print("subLocality:", placemarks.first?.subLocality ?? "nil")
                        print("locality:", placemarks.first?.locality ?? "nil")
                        print("administrativeArea:", placemarks.first?.administrativeArea ?? "nil")
                        print("Extracted area:", area)
                        // 🔍 Get Place ID of the area
                        self.getPlaceID(from: area)
                    }
                }
            }
            
        }
    }
    
    
    func getPlaceID(from address: String) {
        let apiKey = "AIzaSyCiQeJiR_y-RIOTrq67HRfbrtlwse3nlQs"
        let encodedAddress = address.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) ?? ""
        let urlString = "https://maps.googleapis.com/maps/api/geocode/json?address=\(encodedAddress)&key=\(apiKey)"
        
        guard let url = URL(string: urlString) else {
            print("❌ Invalid URL")
            return
        }
        
        URLSession.shared.dataTask(with: url) { data, response, error in
            if let error = error {
                print("❌ Request error: \(error.localizedDescription)")
                return
            }
            
            guard let data = data else {
                print("❌ No data returned")
                return
            }
            
            do {
                if let json = try JSONSerialization.jsonObject(with: data) as? [String: Any],
                   let results = json["results"] as? [[String: Any]],
                   let firstResult = results.first,
                   let placeID = firstResult["place_id"] as? String {
                    self.PlaceID = placeID
                    print("✅ Place ID for area: \(placeID)")
                } else {
                    print("⚠️ No place ID found for area")
                }
            } catch {
                print("❌ JSON parse error: \(error.localizedDescription)")
            }
        }.resume()
    }
    
    
    //MARK: --- Search Location
    func searchText()
    {
        addressSearch = nil
        addressSearch = AddressSearchController()
        addressSearch?.openAddressAutoComplete(onViewController: self, completionHandler: { (place) in
            
            var bounds = GMSCoordinateBounds()
            self._addressPickup = place
            if self._addressPickup?.formattedAddress != nil{
                bounds = bounds.includingCoordinate((self._addressPickup?.coordinate)!)
                self.Latitude = (self._addressPickup?.coordinate.latitude)!
                self.Longitude = (self._addressPickup?.coordinate.longitude)!
                self.SetUpMap()
            }
        })
    }
    
    
    
    //MARK: --- SaveAddress_API
    func SaveAddress_API()
    {
        SVProgressHUD.show()
        let Param = [  "place_type": self.txtName.text!,
                       "lat": "\(self.Latitude)",
                       "long": "\(self.Longitude)",
                       "place_id": self.PlaceID,
                       "house_no": "\(self.txtHouseNo.text!)",
                       "address": "\(self.txtAddress.text!)",
                       "city": self.City,
                       "state": self.State  ] as [String : Any]
        print(Param)
        AFWrapper.requestPOSTURLWithJson(CONSTANT.URLS.ADDRESS_API, params: Param as [String : AnyObject], headers: ["Content-Type" : "application/json" , "Authorization":UserDefaults.standard.string(forKey: CONSTANT.USERDEFAULTS.token)!], success: { (JSON) in
            SVProgressHUD.dismiss()
            print(JSON)
            self.AddAddressModule = Mapper<SuccessModel>().map(JSONObject: JSON.rawValue)!
            if self.AddAddressModule.status == 1
            {
                self.view.makeToast(self.AddAddressModule.message)
                self.onDoneBlock!(true)
                self.navigationController?.popViewController(animated: true)
            }
            else{
                self.view.makeToast(self.AddAddressModule.message)
            }
            
        }) { (Error) in
            print(Error)
            SVProgressHUD.dismiss()
        }
    }
    
    
    //MARK: --- UpdateAddress_API
    func UpdateAddress_API(AddID:Int)
    {
        SVProgressHUD.show()
        let Param = [  "place_type": self.txtName.text!,
                       "lat": "\(self.Latitude)",
                       "long": "\(self.Longitude)",
                       "place_id": self.PlaceID,
                       "house_no": "\(self.txtHouseNo.text!)",
                       "address": "\(self.txtAddress.text!)",
                       "city": self.City,
                       "state": self.State,
                       "address_id": AddID  ] as [String : Any]
        print(Param)
        AFWrapper.requestPUTURLWithJson(CONSTANT.URLS.ADDRESS_API, params: Param as [String : AnyObject], headers: ["Content-Type" : "application/json" , "Authorization":UserDefaults.standard.string(forKey: CONSTANT.USERDEFAULTS.token)!], success: { (JSON) in
            SVProgressHUD.dismiss()
            print(JSON)
            self.AddAddressModule = Mapper<SuccessModel>().map(JSONObject: JSON.rawValue)!
            if self.AddAddressModule.status == 1
            {
                self.view.makeToast(self.AddAddressModule.message)
                self.onDoneBlock!(true)
                self.navigationController?.popViewController(animated: true)
            }
            else{
                self.view.makeToast(self.AddAddressModule.message)
            }
            
        }) { (Error) in
            print(Error)
            SVProgressHUD.dismiss()
        }
    }
    
}



extension AddNewAddressVC : CLLocationManagerDelegate {
    
    // MARK: - CLLocationManagerDelegate
//    func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
//        if let location = locations.last {
//            CurLat = location.coordinate.latitude
//            CurLong = location.coordinate.longitude
//            print("Latitude: \(CurLat), Longitude: \(CurLong)")
//        }
//    }
    
    func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
        guard !IsFromEdit else { return }
        if let location = locations.last {
            CurLat = location.coordinate.latitude
            CurLong = location.coordinate.longitude
            self.Latitude = CurLat
            self.Longitude = CurLong
            
            print("Latitude: \(CurLat), Longitude: \(CurLong)")
            
            // Show map
            self.SetUpMap()
            
            // Get address details (same as idleAt)
            geoCoder.reverseGeocodeLocation(location) { (placemarks, error) in
                if let placemark = placemarks?.first {
                    if let addressDict = placemark.addressDictionary as? NSDictionary {
                        let dict = JSON(addressDict)
                        
                        var address = ""
                        for data in dict["FormattedAddressLines"].arrayValue {
                            if address.isEmpty {
                                address = data.stringValue
                            } else {
                                address += ", \(data.stringValue)"
                            }
                        }
                        
                        self.txtAddress.text = address
                        self.City = dict["City"].stringValue
                        self.State = dict["State"].stringValue
                        
                        let area = placemark.subLocality ?? ""
                        self.getPlaceID(from: area)
                    }
                }
            }
            
            // Stop location updates if you only need it once
            locationManager.stopUpdatingLocation()
        }
    }

    
    func locationManager(_ manager: CLLocationManager, didFailWithError error: Error) {
        print("Error getting location: \(error.localizedDescription)")
    }
    
}
