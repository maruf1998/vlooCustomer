//
//  ExtraItemsCell.swift
//  vloo
//
//  Created by Maroofff  on 08/12/24.
//

import UIKit

class ExtraItemsCell: UITableViewCell {
    public static let identifier = "ExtraItemsCell"
    
    @IBOutlet weak var imgItem: UIImageView!
    @IBOutlet weak var lblItem: UILabel!
    @IBOutlet weak var lblPrice: UILabel!
    @IBOutlet weak var imgCheckBox: UIImageView!
    @IBOutlet weak var bgView: UIView!
    
    @IBOutlet weak var selectView: UIView!
    @IBOutlet weak var deleteView: UIView!
    
    @IBOutlet weak var btnDelete: UIButton!
    
    
    var isItemSelected: Bool = false {
        didSet {
            imgCheckBox.image = isItemSelected ? UIImage(named: "Checkmark_selected") : UIImage(named: "Checkmark")
            bgView.layer.borderColor = isItemSelected ? #colorLiteral(red: 0.3568627834, green: 0.8156862855, blue: 0.8431372643, alpha: 1) : #colorLiteral(red: 1, green: 1, blue: 1, alpha: 0)
        }
    }

    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

}
