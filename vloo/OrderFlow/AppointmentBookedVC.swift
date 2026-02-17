//
//  AppointmentBookedVC.swift
//  vloo
//
//  Created by Maroofff  on 09/12/24.
//

import UIKit

class AppointmentBookedVC: UIViewController {
    
    @IBOutlet weak var popupView: UIView! // Your popup card
    
    var main_vc = UIViewController()
    var request_obj = RequestListObject()
    
    
    override func viewDidLoad() {
         super.viewDidLoad()
         self.view.backgroundColor = UIColor.black.withAlphaComponent(0.4)
         
         // Start hidden (small & transparent)
         popupView.transform = CGAffineTransform(scaleX: 0.8, y: 0.8)
         popupView.alpha = 0
        
     }
     
     override func viewDidAppear(_ animated: Bool) {
         super.viewDidAppear(animated)
        
         DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
             UIView.animate(withDuration: 0.4,
                            delay: 0,
                            usingSpringWithDamping: 0.6,
                            initialSpringVelocity: 1.0,
                            options: .curveEaseInOut,
                            animations: {
                 self.popupView.transform = .identity
                 self.popupView.alpha = 1
             }, completion: nil)
         }
     }

    @IBAction func btnCheckOrderStatus(_ sender: UIButton) {
        self.dismiss(animated: true) {
            let orderStatus = OrderStatusVC.instantiate(fromAppStoryboard: .order)
            orderStatus.main_vc = self.main_vc
            orderStatus.modalTransitionStyle = .crossDissolve
            orderStatus.modalPresentationStyle = .overFullScreen
            orderStatus.request_obj = self.request_obj
            self.main_vc.present(orderStatus, animated: true)
        }
    }
    
}
