//
//  FeaturedServiceCVC.swift
//  vloo
//
//  Created by Maroofff  on 05/12/24.
//

import UIKit
import SGSegmentedProgressBarLibrary

class FeaturedServiceCVC: UICollectionViewCell {
    public static let identifier = "FeaturedServiceCVC"
    
    @IBOutlet weak var imgService: UIImageView!
    @IBOutlet weak var lblServiceName: UILabel!
    @IBOutlet weak var lblServiceDetail: UILabel!
}



class BannerCollectionViewCell: UICollectionViewCell {
    public static let identifier = "BannerCollectionViewCell"
    
    @IBOutlet weak var imgBanner: UIImageView!
}



class StatusCollectionViewCell: UICollectionViewCell {
    public static let identifier = "StatusCollectionViewCell"
    
    @IBOutlet weak var lblWashingType: UILabel!
    @IBOutlet weak var lblDate: UILabel!
    @IBOutlet weak var lblAddress: UILabel!
    @IBOutlet weak var lblStatus: UILabel!
    @IBOutlet weak var statusBgView: UIView!
    @IBOutlet weak var lblCarModel: UILabel!
    
    @IBOutlet weak var viewSegmentBar: UIView!
    
    @IBOutlet weak var progress1: UIView!
    @IBOutlet weak var progress2: UIView!
    @IBOutlet weak var progress3: UIView!
    @IBOutlet weak var progress4: UIView!
    @IBOutlet weak var lblTotalProgree: UILabel!
    
    var cell: UITableView?
    var index = IndexPath()
    
    override func awakeFromNib() {
        super.awakeFromNib()
        
    }

    func setupProgressBar(step:Int) {
        if step == 0{
            self.progress1.backgroundColor = .get_custom_color(with: .progress_track_color)
            self.progress2.backgroundColor = .get_custom_color(with: .progress_track_color)
            self.progress3.backgroundColor = .get_custom_color(with: .progress_track_color)
            self.progress4.backgroundColor = .get_custom_color(with: .progress_track_color)
            self.lblTotalProgree.text = "0 %"
        } else if step == 1{
            self.progress1.backgroundColor = #colorLiteral(red: 0.3367936611, green: 0.7584007382, blue: 0.5621231794, alpha: 1)
            self.progress2.backgroundColor = .get_custom_color(with: .progress_track_color)
            self.progress3.backgroundColor = .get_custom_color(with: .progress_track_color)
            self.progress4.backgroundColor = .get_custom_color(with: .progress_track_color)
            self.lblTotalProgree.text = "25 %"
        } else if step == 2{
            self.progress1.backgroundColor = #colorLiteral(red: 0.3367936611, green: 0.7584007382, blue: 0.5621231794, alpha: 1)
            self.progress2.backgroundColor = #colorLiteral(red: 0.3367936611, green: 0.7584007382, blue: 0.5621231794, alpha: 1)
            self.progress3.backgroundColor = .get_custom_color(with: .progress_track_color)
            self.progress4.backgroundColor = .get_custom_color(with: .progress_track_color)
            self.lblTotalProgree.text = "50 %"
        } else if step == 3{
            self.progress1.backgroundColor = #colorLiteral(red: 0.3367936611, green: 0.7584007382, blue: 0.5621231794, alpha: 1)
            self.progress2.backgroundColor = #colorLiteral(red: 0.3367936611, green: 0.7584007382, blue: 0.5621231794, alpha: 1)
            self.progress3.backgroundColor = #colorLiteral(red: 0.3367936611, green: 0.7584007382, blue: 0.5621231794, alpha: 1)
            self.progress4.backgroundColor = .get_custom_color(with: .progress_track_color)
            self.lblTotalProgree.text = "75 %"
        } else {
            self.progress1.backgroundColor = #colorLiteral(red: 0.3367936611, green: 0.7584007382, blue: 0.5621231794, alpha: 1)
            self.progress2.backgroundColor = #colorLiteral(red: 0.3367936611, green: 0.7584007382, blue: 0.5621231794, alpha: 1)
            self.progress3.backgroundColor = #colorLiteral(red: 0.3367936611, green: 0.7584007382, blue: 0.5621231794, alpha: 1)
            self.progress4.backgroundColor = #colorLiteral(red: 0.3367936611, green: 0.7584007382, blue: 0.5621231794, alpha: 1)
            self.lblTotalProgree.text = "100 %"
        }
    }
    
}
