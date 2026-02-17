//
//  DashboardTabVC.swift
//  vloo
//
//  Created by Maroofff  on 01/12/24.
//

import UIKit

class DashboardTabVC: UITabBarController {
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        if self.traitCollection.userInterfaceStyle == .dark {
            self.tabBar.tintColor = #colorLiteral(red: 1, green: 0.9999999404, blue: 1, alpha: 1)
            self.tabBar.unselectedItemTintColor = #colorLiteral(red: 0.6666666667, green: 0.6666666667, blue: 0.6666666667, alpha: 1)
        } else {
            self.tabBar.tintColor = #colorLiteral(red: 0, green: 0.8282964826, blue: 0.8514092565, alpha: 1)
            self.tabBar.unselectedItemTintColor = #colorLiteral(red: 1, green: 1, blue: 1, alpha: 0.8)
        }
    }
    
    override func traitCollectionDidChange(_ previousTraitCollection: UITraitCollection?) {
        super.traitCollectionDidChange(previousTraitCollection)
        
        if self.traitCollection.hasDifferentColorAppearance(comparedTo: previousTraitCollection) {
            if self.traitCollection.userInterfaceStyle == .dark {
                print("Switched to Dark Mode")
                    // Handle dark mode appearance changes
                self.tabBar.tintColor = #colorLiteral(red: 1, green: 0.9999999404, blue: 1, alpha: 1)
                self.tabBar.unselectedItemTintColor = #colorLiteral(red: 0.6666666667, green: 0.6666666667, blue: 0.6666666667, alpha: 1)
            } else {
                print("Switched to Light Mode")
                    // Handle light mode appearance changes
                self.tabBar.tintColor = #colorLiteral(red: 0, green: 0.8282964826, blue: 0.8514092565, alpha: 1)//.get_custom_color(with: .label_color_1)
                self.tabBar.unselectedItemTintColor = #colorLiteral(red: 1, green: 1, blue: 1, alpha: 0.8)
            }
        }
//        // Check if the user interface style has changed
//        if previousTraitCollection?.userInterfaceStyle != traitCollection.userInterfaceStyle {
//            updateBorderColor()
//        }
    }
    
    
}
