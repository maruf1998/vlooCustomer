//
//  ContactUsVC.swift
//  vloo
//
//  Created by Maroofff  on 09/12/24.
//

import UIKit
import MapKit
import IQTextView
import ObjectMapper
import SVProgressHUD
import Alamofire

class ContactUsVC: UIViewController, UITextViewDelegate {
    
    @IBOutlet weak var mapView: MKMapView!
    
    @IBOutlet weak var txtEmail: UITextField!
    @IBOutlet weak var txtName: UITextField!
    @IBOutlet weak var txtDescription: IQTextView!
    
    var AddContactUsModule : SuccessModel = SuccessModel()
    
    
    override func viewDidLoad() {
        super.viewDidLoad()

        setupMap()
        
        self.txtDescription.delegate = self
        self.txtDescription.text = "Describe the problem you are having...".localized
    }
    
    func setupMap() {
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
    
    @IBAction func btnInbox(_ sender: UIButton) {
        let vc = InboxVC.instantiate(fromAppStoryboard: .side_menu)
        self.navigationController?.pushViewController(vc, animated: true)
    }
    
    @IBAction func btnSubmit(_ sender: UIButton) {
        if self.txtEmail.text == "" {
            self.view.makeToast("Please enter email.".localized)
        }else if self.isValidEmail(self.txtEmail.text!) == false{
            self.view.makeToast("Please enter valid email.".localized)
        } else if self.txtName.text == "" {
            self.view.makeToast("Please enter name.".localized)
        } else if self.txtDescription.text == "" || self.txtDescription.text == "Describe the problem you are having...".localized{
            self.view.makeToast("Please enter description.".localized)
        }else {
            self.ADD_Contact_Request_API()
        }
    }
    
    //MARK: --- ContactUs API
    func ADD_Contact_Request_API()
    {
        SVProgressHUD.show()
        let Param = [  "name": self.txtName.text!,
                       "email": self.txtEmail.text!,
                       "description": self.txtDescription.text! ] as [String : Any]
        print(Param)
        AFWrapper.requestPOSTURLWithJson(CONSTANT.URLS.CONTACT_US_API, params: Param as [String : AnyObject], headers: ["Content-Type" : "application/json" , "Authorization":UserDefaults.standard.string(forKey: CONSTANT.USERDEFAULTS.token)!], success: { (JSON) in
            SVProgressHUD.dismiss()
            print(JSON)
            self.AddContactUsModule = Mapper<SuccessModel>().map(JSONObject: JSON.rawValue)!
            if self.AddContactUsModule.status == 1 {
                self.view.makeToast(self.AddContactUsModule.message)
                self.navigationController?.popViewController(animated: true)
            }else{
                self.view.makeToast(self.AddContactUsModule.message)
            }
            
        }) { (Error) in
            print(Error)
            self.view.makeToast(Error.localizedDescription)
            SVProgressHUD.dismiss()
        }
    }
    
    
    func textViewDidEndEditing(_ textView: UITextView)  {
        if textView.text == "" {
            textView.text = "Describe the problem you are having...".localized
        }
    }
    
    func textViewDidBeginEditing(_ textView: UITextView)  {
        if textView.text == "Describe the problem you are having...".localized{
            textView.text = ""
        }
    }
    
}

extension ContactUsVC: MKMapViewDelegate {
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
