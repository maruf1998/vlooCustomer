//
//  ServiceListCVC.swift
//  vloo
//
//  Created by Maroofff  on 10/02/25.
//

import UIKit

class ServiceListCVC: UICollectionViewCell {
    
    public static let identifier = "ServiceListCVC"
    
    public static let selectedColorBg: UIColor = .get_custom_color(with: .splash_bg)
    public static let unselectedColorBg: UIColor = .get_custom_color(with: .textfield_bg_2)
    public static let selectedTextColor: UIColor = .get_custom_color(with: .White)
    public static let unselectedTextColor: UIColor = .get_custom_color(with: .label_color_1)
    
    var cell_selected = Bool() {
        didSet {
            viewBg.backgroundColor = cell_selected ? ServiceListCVC.selectedColorBg : ServiceListCVC.unselectedColorBg
            lblServiceName.textColor = cell_selected ? ServiceListCVC.selectedTextColor : ServiceListCVC.unselectedTextColor
            lblServiceDetails.textColor = cell_selected ? ServiceListCVC.selectedTextColor : ServiceListCVC.unselectedTextColor
            lblServiceCost.textColor = cell_selected ? ServiceListCVC.selectedTextColor : ServiceListCVC.unselectedTextColor
        }
    }
    
    @IBOutlet weak var viewBg: UIView!
    @IBOutlet weak var lblServiceName: UILabel!
    @IBOutlet weak var lblServiceDetails: UILabel!
    @IBOutlet weak var lblServiceCost: UILabel!
    
}
