//
//  PrivacyPolicyVC.swift
//  vloo
//
//  Created by Maroofff  on 09/12/24.
//

import UIKit
import WebKit
    
class PrivacyPolicyVC: UIViewController {
    
    @IBOutlet weak var lblPrivacyPolicy: UILabel!
    @IBOutlet weak var webView: WKWebView!
    
    let htmlString = """
    <!DOCTYPE html>
    <html>
    <head>
    <meta name="color-scheme" content="light dark">
    <style>
        body {
            background-color: transparent;
            color: inherit;
            font-family: -apple-system;
            font-size: 40px;   
            line-height: 1.6;
            padding: 10px;
        }
    </style>
    </head>
    <body>
        \(MasterDataModule.privacy_data.content)
    </body>
    </html>
    """

    
    override func viewDidLoad() {
        super.viewDidLoad()

      //  self.lblPrivacyPolicy.text = MasterDataModule.privacy_data.content
        webView.isOpaque = false
        webView.backgroundColor = .clear
        self.webView.loadHTMLString(htmlString, baseURL: nil)
    }
    
    @IBAction func btnBackClk(_ sender: UIButton) {
        self.popVC()
    }
}
