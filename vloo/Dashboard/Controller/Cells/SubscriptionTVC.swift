//
//  SubscriptionTVC.swift
//  vloo
//
//  Created by Maroofff  on 10/02/25.
//

import UIKit

class SubscriptionTVC: UITableViewCell {
    
    public static let identifier = "SubscriptionTVC"
    
    var cell_selected = Bool() {
        didSet {
            imgRadio.image = cell_selected ? UIImage(named: "radio_selected") : UIImage(named: "radio_unselected")
        }
    }
    
    @IBOutlet weak var imgRadio: UIImageView!
    @IBOutlet weak var lblPlanPrice: UILabel!

    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

}
