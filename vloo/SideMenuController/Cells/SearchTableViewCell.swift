//
//  SearchTableViewCell.swift
//  Shop
//
//  Created by Rahul.Mehndiratta on 11/8/17.
//  Copyright © 2017 RahulMehndiratta. All rights reserved.
//

import UIKit

class SearchTableViewCell: UITableViewCell {
    
    @IBOutlet var vwBG: UIView!
    @IBOutlet weak var imgIcon: UIImageView!
    @IBOutlet weak var lblTitle: UILabel!
    @IBOutlet weak var viewNotification: UIView!
    @IBOutlet weak var lblWalletAmount: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
        vwBG.layer.cornerRadius = 15
        vwBG.clipsToBounds = true
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
        // Configure the view for the selected state
    }
    
}
