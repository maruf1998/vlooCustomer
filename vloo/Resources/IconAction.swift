//
//  IconAction.swift
//  FirstFaceApp
//
//  Created by Maroofff  on 26/04/24.
//

import UIKit

class IconAction: UIAlertAction {
    private var icon: UIImage?
    
    convenience init(title: String?, style: UIAlertAction.Style, icon: UIImage?, handler: ((UIAlertAction) -> Void)?) {
        self.init(title: title, style: style, handler: handler)
        self.icon = icon
    }
    
    override func setValue(_ value: Any?, forKey key: String) {
        if key == "title" {
            super.setValue(value, forKey: key)
            let actionView = self.value(forKey: "view") as? UIControl
            let label = actionView?.subviews.compactMap { $0 as? UILabel }.first
            let imageView = UIImageView(image: icon)
            imageView.translatesAutoresizingMaskIntoConstraints = false
            actionView?.addSubview(imageView)
            
            NSLayoutConstraint.activate([
                imageView.centerYAnchor.constraint(equalTo: actionView!.centerYAnchor),
                imageView.leadingAnchor.constraint(equalTo: actionView!.leadingAnchor, constant: 12), // Adjust the position of the icon as needed
                imageView.widthAnchor.constraint(equalToConstant: 24), // Adjust the width of the icon as needed
                imageView.heightAnchor.constraint(equalToConstant: 24) // Adjust the height of the icon as needed
            ])
            
            label?.textAlignment = .left
            label?.numberOfLines = 0
            label?.lineBreakMode = .byWordWrapping
        } else {
            super.setValue(value, forKey: key)
        }
    }
}
