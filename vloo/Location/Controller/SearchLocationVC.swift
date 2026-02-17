//
//  SearchLocationVC.swift
//  vloo
//
//  Created by Maroofff  on 11/04/25.
//

import UIKit
import MapKit


class SearchLocationVC: UIViewController {
    
    @IBOutlet weak var mapView: MKMapView!
    @IBOutlet weak var lblSelectedLocation: UILabel!
    
    
    var locationSelected: ((CLLocation) -> Void)?
    
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        self.modalTransitionStyle = .coverVertical
        self.modalPresentationStyle = .overFullScreen
        
        mapView.delegate = self
            // Center the map
        let centerCoordinate = CLLocationCoordinate2D(latitude: 37.7609, longitude: -122.4373) // Example: San Francisco area
        let region = MKCoordinateRegion(center: centerCoordinate,
                                        span: MKCoordinateSpan(latitudeDelta: 0.05, longitudeDelta: 0.05))
        mapView.setRegion(region, animated: true)
        
            // Add Default Annotation
        let annotation = MKPointAnnotation()
        annotation.coordinate = centerCoordinate
            //        annotation.title = "Custom Location"
            //        annotation.subtitle = "Using a default annotation with a custom image"
        mapView.addAnnotation(annotation)
        
    }
    
    @IBAction func btnBackClk(_ sender: UIButton) {
        self.popVC()
    }
    
    @IBAction func btnSearchClk(_ sender: UIButton) {
        let searchHelper = AppleAddressSearchController()
        searchHelper.openAddressAutoComplete(onViewController: self) { mapItem in
            if let place = mapItem {
                print("Selected place:", place.name ?? "", place.placemark.coordinate)
                self.lblSelectedLocation.text = place.name
            } else {
                print("User cancelled or no result")
            }
        }
    }
}

extension SearchLocationVC: MKMapViewDelegate  {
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
