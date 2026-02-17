//
//  NoInternetVC.swift
//  InspireWellness
//
//  Created by Maroofff   on 16/06/25.
//


import UIKit

class NoInternetVC: UIViewController {
  
    @IBOutlet weak var imgGif: UIImageView!
    
    let appDelegate = UIApplication.shared.delegate as! AppDelegate
    
    override func viewDidLoad() {
        super.viewDidLoad()

        self.imgGif.loadGif(name: "NOIN")
    }
    

}
