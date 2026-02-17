//
//  TransactionsCell.swift
//  vloo
//
//  Created by Maroofff  on 09/12/24.
//

import UIKit

class TransactionsCell: UITableViewCell {
    public static let identifier_1 = "TransactionsCell"
    public static let identifier_2 = "selected_payment_methods_cell"
    
    @IBOutlet weak var image_icon: UIImageView!
    @IBOutlet weak var label_main: UILabel!
    @IBOutlet weak var label_sub: UILabel!

    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

}
