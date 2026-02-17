    //
    //  SelectLocationVC.swift
    //  vloo
    //
    //  Created by Maroofff  on 09/12/24.
    //

import UIKit
import MapKit
import GooglePlaces
import GoogleMaps

class SelectLocationVC: UIViewController, MapKitSearchDelegate , GMSMapViewDelegate {
    
    @IBOutlet weak var mapView: MKMapView!
    @IBOutlet weak var tblLocations: UITableView!
    
    @IBOutlet var mapVieww: UIView!
    
    var selectedLocationCoordinate: CLLocationCoordinate2D?
    var bookingData = CarServiceBookingRequest()
    var selectedAddressString = String()
    
    var addressSearch: AddressSearchController?
    var _addressPickup : GMSPlace?
    
    var GoogleMapView:GMSMapView!
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        mapView.delegate = self
            // Center the map
//        let workAnnotation = MKPointAnnotation()
//        workAnnotation.coordinate = CLLocationCoordinate2D(latitude: RegisterModule.data.workLocation.coordinates[0], longitude: RegisterModule.data.workLocation.coordinates[1])
//        workAnnotation.accessibilityHint = "1"
//        
//        let homeAnnotation = MKPointAnnotation()
//        homeAnnotation.coordinate = CLLocationCoordinate2D(latitude: RegisterModule.data.homelLocation.coordinates[0], longitude: RegisterModule.data.homelLocation.coordinates[1])
//        homeAnnotation.accessibilityHint = "1"
//        mapView.addAnnotation(homeAnnotation)
//        mapView.addAnnotation(workAnnotation)
//        
        
        SetUpMap()
    }
    
    func SetUpMap(){
        let camera = GMSCameraPosition.camera(withLatitude:22.9919657, longitude: 72.5368136, zoom: 20)
        GoogleMapView = GMSMapView.map(withFrame: CGRect(x: 0, y: 0, width: self.mapVieww.frame.width , height: self.mapVieww.frame.height), camera: camera)
        GoogleMapView.delegate = self
        self.mapVieww.addSubview(GoogleMapView)
       // self.mapVieww.bringSubviewToFront(pinImage)
    }
    
    
    //MARK: -- Custom Functions
    func centerMapForCoordinates(lat: Double,long: Double) {
        let centerCoordinate = CLLocationCoordinate2D(latitude: lat, longitude: long) // Example: San Francisco area
        let region = MKCoordinateRegion(center: centerCoordinate,
                                        span: MKCoordinateSpan(latitudeDelta: 0.05, longitudeDelta: 0.05))
        mapView.setRegion(region, animated: true)
        
            // Add Default Annotation
        let annotation = MKPointAnnotation()
        annotation.coordinate = centerCoordinate
        annotation.accessibilityHint = "custom_location"
            //        annotation.title = "Custom Location"
            //        annotation.subtitle = "Using a default annotation with a custom image"
        
        mapView.addAnnotation(annotation)
    }
    
    @IBAction func btnBackClk(_ sender: UIButton) {
        self.popVC()
    }
    
    @IBAction func btnSelectNewAddressClk(_ sender: UIButton) {
//        self.moveToVC(SearchLocationVC.instantiate(fromAppStoryboard: .location))
//        let mapKitSearch = MapKitSearchViewController(delegate: self)
//        mapKitSearch.tintColor = nil // Tints the close, userTracking and searchBar cursor colors.
//        mapKitSearch.markerTintColor = UIColor(named: "custom_green") // Tints map annotations and mapItem results.
//        mapKitSearch.completionEnabled = true // Enables search completions as you type.
//        mapKitSearch.geocodeEnabled = true // Enables geocoding when tapping on a map at street levels.
//        mapKitSearch.userLocationRequest = .authorizedAlways // Requests location permission on view load.
//        self.present(mapKitSearch, animated: true)
        
        
        let autocompleteController = GMSAutocompleteViewController()
        autocompleteController.delegate = self
        present(autocompleteController, animated: true, completion: nil)
        
        //self.searchText()
    }
    
    @IBAction func btnNextClk(_ sender: UIButton) {
        if self.selectedLocationCoordinate == nil {
            self.view.makeToast("Please select some location!")
        } else {
            let vc = PreviewOrderVC.instantiate(fromAppStoryboard: .service_list)
            self.bookingData.latitude = self.selectedLocationCoordinate?.latitude
            self.bookingData.longitude = self.selectedLocationCoordinate?.longitude
            self.bookingData.address = self.selectedAddressString
            self.navigationController?.pushViewController(vc, animated: true)
        }
    }
}

extension SelectLocationVC: MKMapViewDelegate {
        // MARK: - MKMapViewDelegate
    func mapView(_ mapView: MKMapView, viewFor annotation: MKAnnotation) -> MKAnnotationView? {
            // Check if the annotation is not the user location
        if annotation is MKPointAnnotation {
            let identifier = "DefaultAnnotationView"
            var annotationView = mapView.dequeueReusableAnnotationView(withIdentifier: identifier) as? MKPinAnnotationView
            
            if annotationView == nil {
                annotationView = MKPinAnnotationView(annotation: annotation, reuseIdentifier: identifier)
                annotationView?.canShowCallout = true // Show the callout with title and subtitle
            } else {
                annotationView?.annotation = annotation
            }
            
                // Set the custom image
            let image = UIImage(named: "custom_location_icon")
            let resizedImage = image?.resizeImage(targetSize: CGSize(width: 27, height: 33))
            annotationView?.image = resizedImage
            
            return annotationView
        }
        return nil
    }
}

extension SelectLocationVC: UITableViewDelegate, UITableViewDataSource {
    func numberOfSections(in tableView: UITableView) -> Int {
        return 2
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return 1
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: SavedAddressCell.identifier, for: indexPath) as! SavedAddressCell
        cell.selectionStyle = .none
//        if indexPath.section == 0 {
//            cell.coordinate = CLLocationCoordinate2D(latitude: RegisterModule.data.homelLocation.coordinates[0], longitude: RegisterModule.data.homelLocation.coordinates[1])
//        } else {
//            cell.coordinate = CLLocationCoordinate2D(latitude: RegisterModule.data.workLocation.coordinates[0], longitude: RegisterModule.data.workLocation.coordinates[1])
//        }
        cell.imgAddressIcon.image = cell.coordinate == selectedLocationCoordinate ? UIImage(named: "radio_selected") : UIImage(named: "radio_unselected")
        cell.lblAddressTitle.text = indexPath.section == 0 ? "Home" : "Work"
//        cell.lblAddress.text = indexPath.section == 0 ? RegisterModule.data.ad : RegisterModule.data.workLocation.type
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        guard let cell = tableView.dequeueReusableCell(withIdentifier: SavedAddressCell.identifier, for: indexPath) as? SavedAddressCell else {return}
        let centerCoordinate = cell.coordinate // Example: San Francisco area
        self.selectedLocationCoordinate = cell.coordinate
        let region = MKCoordinateRegion(center: centerCoordinate,
                                        span: MKCoordinateSpan(latitudeDelta: 0.05, longitudeDelta: 0.05))
        mapView.setRegion(region, animated: true)
        tblLocations.reloadData()
    }
    
    func tableView(_ tableView: UITableView, viewForHeaderInSection section: Int) -> UIView? {
        let view = UIView()
        view.backgroundColor = .clear
        return view
    }
    
    func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
        return 10
    }
}

class SavedAddressCell: UITableViewCell {
    public static let identifier = "SavedAddressCell"
    
    @IBOutlet weak var imgAddressIcon: UIImageView!
    @IBOutlet weak var lblAddressTitle: UILabel!
    @IBOutlet weak var lblAddress: UILabel!
    @IBOutlet weak var imgEdit: UIImageView!
    @IBOutlet weak var imgSelected: UIImageView!
    @IBOutlet weak var btnSelect: UIButton!
    @IBOutlet weak var btnEdit: UIButton!
    @IBOutlet weak var btnDelete: UIButton!
    
    @IBOutlet weak var leadingContant: NSLayoutConstraint!
    @IBOutlet weak var editView: UIView!
    @IBOutlet weak var deleteView: UIView!
    
    
    var coordinate = CLLocationCoordinate2D()
    
    override func awakeFromNib() {
        super.awakeFromNib()
            // Initialization code
        
    }
    
    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
        
            // Configure the view for the selected state
    }
}

extension SelectLocationVC {
    
    func mapKitSearch(_ mapKitSearchViewController: MapKitSearchViewController, mapItem: MKMapItem) {
        handleMapItem(mapItem)
    }
    
    func mapKitSearch(_ mapKitSearchViewController: MapKitSearchViewController, searchReturnedOneItem mapItem: MKMapItem) {
        handleMapItem(mapItem)
    }
    
    func mapKitSearch(_ mapKitSearchViewController: MapKitSearchViewController, userSelectedListItem mapItem: MKMapItem) {
        handleMapItem(mapItem)
    }
    
    func mapKitSearch(_ mapKitSearchViewController: MapKitSearchViewController, userSelectedGeocodeItem mapItem: MKMapItem) {
        handleMapItem(mapItem)
    }
    
    func mapKitSearch(_ mapKitSearchViewController: MapKitSearchViewController, userSelectedAnnotationFromMap mapItem: MKMapItem) {
        handleMapItem(mapItem)
    }
    
    private func handleMapItem(_ mapItem: MKMapItem) {
        let coordinate = mapItem.placemark.coordinate
        print("Latitude: \(coordinate.latitude)")
        print("Longitude: \(coordinate.longitude)")

        let placemark = mapItem.placemark
        var addressString = ""
        
        if let name = placemark.name {
            addressString += name + ", "
        }
        if let subThoroughfare = placemark.subThoroughfare {
            addressString += subThoroughfare + " "
        }
        if let thoroughfare = placemark.thoroughfare {
            addressString += thoroughfare + ", "
        }
        if let locality = placemark.locality {
            addressString += locality + ", "
        }
        if let administrativeArea = placemark.administrativeArea {
            addressString += administrativeArea + ", "
        }
        if let postalCode = placemark.postalCode {
            addressString += postalCode + ", "
        }
        if let country = placemark.country {
            addressString += country
        }

        print("Full address: \(addressString)")
        self.selectedAddressString = addressString

        // 🟢 Extract area (prefer subLocality or locality)
        let area = placemark.subLocality ?? placemark.locality ?? placemark.administrativeArea ?? ""
        print(placemark.subLocality)
        print(placemark.locality)
        print(placemark.administrativeArea)
        print("Extracted area: \(area)")
        
        // 🔍 Get Place ID of the area
        self.getPlaceID(from: area)

        self.selectedLocationCoordinate = coordinate
        self.centerMapForCoordinates(lat: coordinate.latitude, long: coordinate.longitude)
    }
    
    func getPlaceID(from address: String) {
        let apiKey = "AIzaSyA_viwXGfo9_uQpVidm7KGm_yduRorUia8"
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
                    print("✅ Place ID for area: \(placeID)")
                } else {
                    print("⚠️ No place ID found for area")
                }
            } catch {
                print("❌ JSON parse error: \(error.localizedDescription)")
            }
        }.resume()
    }


    
}



extension SelectLocationVC {
    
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
//                self.txtLocation.text = self._addressPickup?.formattedAddress
//                self.Latitude = (self._addressPickup?.coordinate.latitude)!
//                self.Longitude = (self._addressPickup?.coordinate.longitude)!
                
                let location = CLLocation(latitude: self._addressPickup?.coordinate.latitude ?? 0.0, longitude: self._addressPickup?.coordinate.longitude ?? 0.0)
                location.placemark { placemark, error in
                    guard let placemark = placemark else {
                        print("Error:", error ?? "nil")
                        return
                    }
                    print(placemark.country ?? "")
                    //self.Country = placemark.country ?? ""
                    
//                    if placemark.locality != nil {
//                        self.City = placemark.locality!
//                    }
//    
//                    if placemark.administrativeArea != nil{
//                        self.State = placemark.administrativeArea!
//                    }
                    
                }
            }
           
        })
    }
    
    
}


extension SelectLocationVC: GMSAutocompleteViewControllerDelegate {
    
    func viewController(_ viewController: GMSAutocompleteViewController, didAutocompleteWith place: GMSPlace) {
        dismiss(animated: true, completion: nil)
        print("Selected Place: \(place.name ?? "")")
        print("Address: \(place.formattedAddress ?? "")")
        print("Latitude: \(place.coordinate.latitude), Longitude: \(place.coordinate.longitude)")
    }

    func viewController(_ viewController: GMSAutocompleteViewController, didFailAutocompleteWithError error: Error) {
        dismiss(animated: true, completion: nil)
        print("Error: ", error.localizedDescription)
        print("Full Error: ", error)
    }

    func wasCancelled(_ viewController: GMSAutocompleteViewController) {
        dismiss(animated: true, completion: nil)
    }
}


extension CLLocation {
    func placemark(completion: @escaping (_ placemark: CLPlacemark?, _ error: Error?) -> ()) {
        CLGeocoder().reverseGeocodeLocation(self) { completion($0?.first, $1) }
    }
}
