//
//  ReviewGivenVC.swift
//  vloo
//
//  Created by Maroofff  on 09/12/24.
//

import UIKit

class ReviewGivenVC: UIViewController {

    @IBOutlet weak var btnGoHome: UIButton!
    
    var isFromDetailSreen = false
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        self.modalTransitionStyle = .crossDissolve
        self.modalPresentationStyle = .overFullScreen
        
    }
    

    @IBAction func btnGoToHomeClk(_ sender: UIButton) {
        if self.isFromDetailSreen {
            self.dismiss(animated: true) {
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                    if let viewControllers = self.navigationController?.viewControllers {
                        for vc in viewControllers {
                            if vc is OrderHistoryVC {
                                self.navigationController?.popToViewController(vc, animated: true)
                                break
                            }
                        }
                    }
                }
            }
        }else{
            self.dismiss(animated: true)
        }
    }

}
