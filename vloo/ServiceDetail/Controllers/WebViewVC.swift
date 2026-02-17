//
//  WebViewVC.swift
//  vloo
//
//  Created by Maroofff   on 25/08/25.
//


import UIKit
import WebKit
import ObjectMapper
import SwiftyJSON
import SVProgressHUD

class WebViewVC: UIViewController , WKNavigationDelegate, WKUIDelegate{
    
    @IBOutlet weak var webView: WKWebView!
    
    var PaymentURL = ""
    
    var selected_Service_Obj = ServiceListObject()
    var selected_Car_Obj = MyCarDetailObject()
    var selected_Address_Obj = AddressObject()
    var selected_Extras = ""
    var SelectedDateString = ""
    var StartTime = ""
    var EndTIme = ""
    var BookServiceModule : BookingModel = BookingModel()
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
//        // Set the navigation delegate
//        webView.navigationDelegate = self
//        webView.uiDelegate = self
//
//        // Load the URL
//        if let url = URL(string: PaymentURL) {
//            let request = URLRequest(url: url)
//            webView.load(request)
//        }
        
        // ✅ Create configuration
              let config = WKWebViewConfiguration()
              config.preferences.javaScriptEnabled = true
              config.websiteDataStore = .default() // allow cookies & storage
              
              // ✅ Create WKWebView programmatically
              webView = WKWebView(frame: .zero, configuration: config)
              webView.translatesAutoresizingMaskIntoConstraints = false
              webView.navigationDelegate = self
              webView.uiDelegate = self
              webView.allowsBackForwardNavigationGestures = true
              
              // ✅ Add to view hierarchy
              view.addSubview(webView)
              
              // ✅ Constrain to edges
              NSLayoutConstraint.activate([
                  webView.topAnchor.constraint(equalTo: view.topAnchor),
                  webView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
                  webView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
                  webView.bottomAnchor.constraint(equalTo: view.bottomAnchor)
              ])
              
              // ✅ Load Payment URL
              if let url = URL(string: PaymentURL) {
                  let request = URLRequest(url: url)
                  webView.load(request)
              }
    }
    
    @IBAction func btnBack(_ sender: UIButton) {
        self.navigationController?.popViewController(animated: true)
    }
    
    // WKNavigationDelegate method to detect URL changes
    func webView(_ webView: WKWebView, didFinish navigation: WKNavigation!) {
        if let currentURL = webView.url?.absoluteString {
            print("Loaded URL: \(currentURL)")
            
            if currentURL.contains("payment_success") {
                // Extract track_id from path
                if let range = currentURL.range(of: "track_id=") {
                    let trackId = String(currentURL[range.upperBound...])
                    print("Extracted Track ID: \(trackId)")
                    self.APIServiceBooking(paymentID: trackId)
                } else {
                    print("track_id not found in URL")
                }
                
            } else if currentURL.contains("paymentcancel") {
                self.view.makeToast("Payment cancel.".localized)
                self.navigationController?.popViewController(animated: true)
            }
        }
    }

    
    // WKUIDelegate method to handle JavaScript alerts
    func webView(_ webView: WKWebView, runJavaScriptAlertPanelWithMessage message: String, initiatedByFrame frame: WKFrameInfo, completionHandler: @escaping () -> Void) {
        let alert = UIAlertController(title: nil, message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK".localized, style: .default, handler: { _ in
            completionHandler()
        }))
        self.present(alert, animated: true, completion: nil)
    }
    
    // WKUIDelegate method to handle JavaScript confirm dialogs
    func webView(_ webView: WKWebView, runJavaScriptConfirmPanelWithMessage message: String, initiatedByFrame frame: WKFrameInfo, completionHandler: @escaping (Bool) -> Void) {
        let alert = UIAlertController(title: nil, message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK".localized, style: .default, handler: { _ in
            completionHandler(true)
        }))
        alert.addAction(UIAlertAction(title: "Cancel".localized, style: .cancel, handler: { _ in
            completionHandler(false)
        }))
        self.present(alert, animated: true, completion: nil)
    }
    
    // WKUIDelegate method to handle JavaScript prompt dialogs
    func webView(_ webView: WKWebView, runJavaScriptTextInputPanelWithPrompt prompt: String, defaultText: String?, initiatedByFrame frame: WKFrameInfo, completionHandler: @escaping (String?) -> Void) {
        let alert = UIAlertController(title: nil, message: prompt, preferredStyle: .alert)
        alert.addTextField { textField in
            textField.text = defaultText
        }
        alert.addAction(UIAlertAction(title: "OK".localized, style: .default, handler: { _ in
            completionHandler(alert.textFields?.first?.text)
        }))
        alert.addAction(UIAlertAction(title: "Cancel".localized, style: .cancel, handler: { _ in
            completionHandler(nil)
        }))
        self.present(alert, animated: true, completion: nil)
    }
        
    
    //MARK: Service Booking API
    func APIServiceBooking(paymentID:String) {
        let param = [
            "service_id": self.selected_Service_Obj.id,
            "car_id": self.selected_Car_Obj.id,
            "address_id": self.selected_Address_Obj.id,
            "service_date": self.SelectedDateString,
            "slot_start_time": self.StartTime,
            "slot_end_time": self.EndTIme,
            "extras_id":self.selected_Extras,
            "payment_id":paymentID
        ] as [String: AnyObject]
        
        AFWrapper.requestPOSTURLWithJson(CONSTANT.URLS.SERVICE_BOOKING_API,
                                         params: param,
                                         headers: nil,
                                         success: { [weak self] json in
            guard let self = self else { return }
            self.BookServiceModule = Mapper<BookingModel>().map(JSONObject: json.rawValue) ?? BookingModel()
            print(json)
            if self.BookServiceModule.status == 1 {
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                    let vc = DashboardTabVC.instantiate(fromAppStoryboard: .dashboard)
                    LatestBookingObject = self.BookServiceModule.data
                    defaults.set(true, forKey: CONSTANT.KEY.is_booked)
                    self.navigationController?.pushViewController(vc, animated: true)
                }
            } else {
                self.view.makeToast(self.BookServiceModule.message)
            }
        }, failure: { [weak self] error in
            self?.view.makeToast(error.localizedDescription)
        })
    }
    
    
}
