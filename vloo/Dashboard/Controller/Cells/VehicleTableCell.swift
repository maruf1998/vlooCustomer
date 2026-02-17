//
//  VehicleTableCell.swift
//  vloo
//
//  Created by Maroofff  on 08/12/24.
//

import UIKit

class VehicleTableCell: UITableViewCell {
    public static let identifier = "VehicleTableCell"
    
    @IBOutlet weak var imgVehicle: UIImageView!
    @IBOutlet weak var lblVehicleName: UILabel!
    @IBOutlet weak var imgRadioButton: UIImageView!

    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

}
