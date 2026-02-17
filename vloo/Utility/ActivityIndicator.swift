//
//  ActivityIndicator.swift
//  FirstFaceApp
//
//  Created by Maroofff  on 12/06/24.
//

import UIKit

class ActivityIndicator {
    static let shared = ActivityIndicator()
    
    private init() {}
    
    private var spinner: UIActivityIndicatorView?
    
    func show() {
        DispatchQueue.main.async {
            guard let window = UIApplication.shared.keyWindow else { return }
            
            if self.spinner == nil {
                self.spinner = UIActivityIndicatorView(style: .large)
                self.spinner?.color = #colorLiteral(red: 0.7921568627, green: 0.831372549, blue: 0.8705882353, alpha: 1)
                self.spinner?.backgroundColor = .clear
                self.spinner?.layer.cornerRadius = 10
            }
            
            guard let spinner = self.spinner else { return }
            
            if spinner.superview == nil {
                spinner.translatesAutoresizingMaskIntoConstraints = false
                window.addSubview(spinner)
                
                NSLayoutConstraint.activate([
                    spinner.centerXAnchor.constraint(equalTo: window.centerXAnchor),
                    spinner.centerYAnchor.constraint(equalTo: window.centerYAnchor),
                    spinner.widthAnchor.constraint(equalToConstant: 80),
                    spinner.heightAnchor.constraint(equalToConstant: 80)
                ])
            }
            
            spinner.startAnimating()
            window.bringSubviewToFront(spinner)
        }
    }
    
    func hide() {
        DispatchQueue.main.async {
            guard let window = UIApplication.shared.keyWindow else { return }
            self.spinner?.stopAnimating()
            self.spinner?.removeFromSuperview()
            self.spinner = nil
        }
    }
}
