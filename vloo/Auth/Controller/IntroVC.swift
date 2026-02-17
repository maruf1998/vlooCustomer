//
//  IntroVC.swift
//  vloo
//
//  Created by Maroofff  on 30/11/24.
//

import UIKit

class IntroVC: UIViewController {
    
    //MARK: --- Outlets
    
    override func viewDidLoad() {
        super.viewDidLoad()

    }
    
    
    //MARK: --- Actions
    @IBAction func btnGetStartedClk(_ sender: UIButton) {
        
//        Task {
//            try await Task.sleep(nanoseconds: 2_000_000_000) /// DELAYING FOR 2 SECONDS FOR DEMO PURPOSE.
//            if #available(iOS 16.2, *) {
//                LiveActivityManager.shared.createLiveActivityRequest()
//            } else {
//                // Fallback on earlier versions
//            }
//        }
        
        self.moveToVC(LoginVC.instantiate(fromAppStoryboard: .auth))
    }
}
