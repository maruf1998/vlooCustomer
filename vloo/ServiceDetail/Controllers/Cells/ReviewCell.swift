//
//  ReviewCell.swift
//  vloo
//
//  Created by Maroofff  on 08/12/24.
//

import UIKit
import Cosmos

class ReviewCell: UITableViewCell {
    public static let identifier = "ReviewCell"
    
    @IBOutlet weak var imgUser: UIImageView!
    @IBOutlet weak var lblUser: UILabel!
    @IBOutlet weak var ratingView: CosmosView!
    @IBOutlet weak var lblReview: UILabel!
    @IBOutlet weak var reviewImageCollection: UICollectionView!
    @IBOutlet weak var lblDate: UILabel!
    
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
        ratingView.rating = 4
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

}
