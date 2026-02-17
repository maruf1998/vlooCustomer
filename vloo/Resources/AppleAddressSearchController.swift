//
//  AppleAddressSearchController.swift
//  vloo
//
//  Created by Maroofff  on 11/04/25.
//

import UIKit
import MapKit

typealias ApplePlaceSearchResponse = (MKMapItem?) -> Void

class AppleAddressSearchController: NSObject {
    
    var completion: ApplePlaceSearchResponse?
    private var searchController: UISearchController?
    private var resultsController: AddressSearchResultsController?
    
    func openAddressAutoComplete(onViewController: UIViewController, completionHandler: @escaping ApplePlaceSearchResponse) {
        self.completion = completionHandler
        
        resultsController = AddressSearchResultsController()
        resultsController?.delegate = self
        
        searchController = UISearchController(searchResultsController: resultsController)
        searchController?.searchResultsUpdater = resultsController
        
        let searchVC = UIViewController()
        searchVC.view.backgroundColor = .systemBackground
        searchVC.navigationItem.searchController = searchController
        searchVC.navigationItem.title = "Search Address"
        searchVC.navigationItem.hidesSearchBarWhenScrolling = false
        
        let nav = UINavigationController(rootViewController: searchVC)
        onViewController.present(nav, animated: true, completion: nil)
    }
}

// MARK: - Address Result Delegate
extension AppleAddressSearchController: AddressSearchResultsDelegate {
    func didSelectMapItem(_ mapItem: MKMapItem) {
        searchController?.dismiss(animated: true) {
            self.completion?(mapItem)
        }
    }
}

// MARK: - AddressSearchResultsDelegate
protocol AddressSearchResultsDelegate: AnyObject {
    func didSelectMapItem(_ mapItem: MKMapItem)
}

class AddressSearchResultsController: UITableViewController, UISearchResultsUpdating {
    
    let searchCompleter = MKLocalSearchCompleter()
    var searchResults: [MKLocalSearchCompletion] = []
    weak var delegate: AddressSearchResultsDelegate?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        tableView.register(UITableViewCell.self, forCellReuseIdentifier: "cell")
        searchCompleter.delegate = self
    }
    
    func updateSearchResults(for searchController: UISearchController) {
        if let query = searchController.searchBar.text, !query.isEmpty {
            searchCompleter.queryFragment = query
        }
    }
    
    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return searchResults.count
    }

    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let item = searchResults[indexPath.row]
        let cell = tableView.dequeueReusableCell(withIdentifier: "cell", for: indexPath)
        cell.textLabel?.text = item.title + ", " + item.subtitle
        return cell
    }

    override func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let selectedResult = searchResults[indexPath.row]
        let searchRequest = MKLocalSearch.Request(completion: selectedResult)
        let search = MKLocalSearch(request: searchRequest)
        
        search.start { response, error in
            if let mapItem = response?.mapItems.first {
                self.delegate?.didSelectMapItem(mapItem)
            }
        }
    }
}

extension AddressSearchResultsController: MKLocalSearchCompleterDelegate {
    func completerDidUpdateResults(_ completer: MKLocalSearchCompleter) {
        self.searchResults = completer.results
        tableView.reloadData()
    }
}

