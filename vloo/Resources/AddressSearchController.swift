//
//  AddressSearchController.swift
//  RARA
//
//  Created by Raju Panwar on 31/03/17.
//  Copyright © 2017 Raju Panwar. All rights reserved.
//

import UIKit
import GooglePlaces

typealias AddressSearchResponse = (GMSPlace?) -> Void

class AddressSearchController: NSObject {

	var completion : AddressSearchResponse?
    
    var onDoneBlock : ((Bool) -> Void)?
	
	func openAddressAutoComplete(onViewController : UIViewController, completionHandler : AddressSearchResponse?)
	{
		self.completion = completionHandler
		let autocompleteController = GMSAutocompleteViewController()
        
       
		//let filter = GMSAutocompleteFilter()
	//	filter.country = "SGP"
       // filter.type = .address
		//autocompleteController.autocompleteFilter = filter
      //
        
        UINavigationBar.appearance().barTintColor = .black
		UINavigationBar.appearance().tintColor = UIColor.black
        UITextField.appearance(whenContainedInInstancesOf: [UISearchBar.self]).defaultTextAttributes = [NSAttributedString.Key.foregroundColor: UIColor.black]

		autocompleteController.delegate = self
		onViewController.present(autocompleteController, animated: true, completion: nil)
	}
}

extension AddressSearchController : GMSAutocompleteViewControllerDelegate
{
	func viewController(_ viewController: GMSAutocompleteViewController, didAutocompleteWith place: GMSPlace) {
		
		viewController.dismiss(animated: true) {
			
			if let comp = self.completion
			{
				comp(place)
			}
		}
	}
	
	func viewController(_ viewController: GMSAutocompleteViewController, didFailAutocompleteWithError error: Error)
	{
		// TODO: handle the error.
		print("Error: ", error.localizedDescription)
	}
	
	// User canceled the operation.
	func wasCancelled(_ viewController: GMSAutocompleteViewController)
	{
       // self.onDoneBlock!(false)
		viewController.dismiss(animated: true) {
			if let comp = self.completion
			{
				comp(nil)
			}
		}
	}
	
	func didRequestAutocompletePredictions(_ viewController: GMSAutocompleteViewController)
	{
		UIApplication.shared.isNetworkActivityIndicatorVisible = true
	}
	func didUpdateAutocompletePredictions(_ viewController: GMSAutocompleteViewController) {
		UIApplication.shared.isNetworkActivityIndicatorVisible = false
	}
}
