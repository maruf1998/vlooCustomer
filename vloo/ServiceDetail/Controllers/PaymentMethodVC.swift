//
//  PaymentMethodVC.swift
//  vloo
//
//  Created by Maroofff  on 09/12/24.
//

import UIKit

class PaymentMethodVC: UIViewController {

    @IBOutlet weak var tblPaymentMethods: UITableView!
    @IBOutlet weak var imgCreditCardsSelected: UIImageView!
    @IBOutlet weak var imgApplePaySelected: UIImageView!
    @IBOutlet weak var imgGooglePaySelected: UIImageView!
    
    var selected_index = 1
    override func viewDidLoad() {
        super.viewDidLoad()

        manageImageViewClicks()
    }
    
    func manageImageViewClicks() {
        imgApplePaySelected.superview?.addTapGestureRecognizer {
            self.selected_index = 2
            self.manageSelectioin()
        }
        imgGooglePaySelected.superview?.addTapGestureRecognizer {
            self.selected_index = 3
            self.manageSelectioin()
        }
        imgCreditCardsSelected.superview?.addTapGestureRecognizer {
            self.selected_index = 1
            self.manageSelectioin()
        }
    }
    
    func manageSelectioin() {
        imgApplePaySelected.image = selected_index == 2 ? UIImage(named: "radio_selected") : UIImage(named: "radio_unselected")
        imgGooglePaySelected.image = selected_index == 3 ? UIImage(named: "radio_selected") : UIImage(named: "radio_unselected")
        imgCreditCardsSelected.image = selected_index == 1 ? UIImage(named: "radio_selected") : UIImage(named: "radio_unselected")
        tblPaymentMethods.reloadData()
    }
    
    @IBAction func btnBackClk(_ sender: UIButton) {
        self.popVC()
    }
    
    @IBAction func btnProceedClk(_ sender: UIButton) {
        let vc = AddNewMethodVC.instantiate(fromAppStoryboard: .service_detail)
        vc.main_vc = self
        vc.modalTransitionStyle = .coverVertical
        vc.modalPresentationStyle = .overFullScreen
        self.present(vc, animated: true)
    }
    
}

extension PaymentMethodVC: UITableViewDelegate, UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return 1
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "CardCell", for: indexPath) as! CardCell
        cell.selectionStyle = .none
        cell.imgIcon.image = selected_index == indexPath.row ? UIImage(named: "radio_selected") : UIImage(named: "radio_unselected")
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        selected_index = indexPath.row
        manageSelectioin()
    }
}

class CardCell: UITableViewCell {
    
    @IBOutlet weak var lblCardName: UILabel!
    @IBOutlet weak var imgIcon: UIImageView!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
        
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
}
