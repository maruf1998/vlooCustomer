//
//  SplashVC.swift
//  vloo
//
//  Created by Maroofff  on 30/11/24.
//

import UIKit
import AVKit

class SplashVC: UIViewController {
    
    //MARK: --- Outlets
    @IBOutlet weak var videoPlayerView: UIView!
    
    //MARK: --- Variables
    var player: AVPlayer?
    var playerLayer: AVPlayerLayer?
    
    override func viewDidLoad() {
        super.viewDidLoad()

        customSetup()
    }
    
    //MARK: --- Custom Functions
    func customSetup() {
        playSplashVideo()
        
        if UserDefaults.standard.value(forKey: CONSTANT.KEY.APP_LANGUAGE) == nil{
            changeLanguage("en")
            UIView.appearance().semanticContentAttribute = .forceLeftToRight
        }else{
            if UserDefaults.standard.value(forKey: CONSTANT.KEY.APP_LANGUAGE) as! String == "ar"{
                changeLanguage("ar")
                UIView.appearance().semanticContentAttribute = .forceRightToLeft
            }else{
                changeLanguage(UserDefaults.standard.value(forKey: CONSTANT.KEY.APP_LANGUAGE) as! String)
                UIView.appearance().semanticContentAttribute = .forceLeftToRight
            }
        }
    }
    
    private func playSplashVideo() {
        guard let videoPath = Bundle.main.path(forResource: "video", ofType: "mp4") else {
            print("Video file not found.")
            
            return
        }
        
            // Create the video player
        let videoURL = URL(fileURLWithPath: videoPath)
        player = AVPlayer(url: videoURL)
        playerLayer = AVPlayerLayer(player: player)
        
            // Configure player layer to fit `viewSplashVideo`
        playerLayer?.frame = videoPlayerView.bounds
        playerLayer?.videoGravity = .resizeAspectFill
        
            // Add the player layer to the view
        if let playerLayer = playerLayer {
            videoPlayerView.layer.addSublayer(playerLayer)
        }
        
            // Observe when the video ends
        NotificationCenter.default.addObserver(
            self,
            selector: #selector(videoDidFinishPlaying),
            name: .AVPlayerItemDidPlayToEndTime,
            object: player?.currentItem
        )
        
            // Play the video
        player?.play()
    }
    
    @objc private func videoDidFinishPlaying() {
            // Delay for 1 second before navigating
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
            if defaults.value(forKey: CONSTANT.USERDEFAULTS.user_info) == nil {
                self.moveToVC(IntroVC.instantiate(fromAppStoryboard: .auth))
            } else {
                self.moveToVC(DashboardTabVC.instantiate(fromAppStoryboard: .dashboard))
            }
        }
    }
    
}
