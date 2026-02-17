//
//  FilePresenter.swift
//  FirstFaceApp
//
//  Created by Maroofff  on 11/06/24.
//

import UIKit
import AVKit
import PDFKit

class FilePresenter {
    static let shared = FilePresenter()

    private init() {}

    func openFile(at url: String,assetName: String, from viewController: UIViewController) {
        if let url_url = URL(string: url) {
            if url_url.containsGIF {
//                openGIF(at: url_url, gifName: assetName, from: viewController)
            } else if url_url.containsAudio {
                openAudio(at: url_url, from: viewController)
            } else if url_url.containsVideo || url_url.containsMovie {
                openVideo(at: url_url, from: viewController)
            } else if url_url.containsImage {
//                openImage(at: url, imageName: assetName, from: viewController)
            } else if url_url.containsPDF {
//                openPDF(at: url_url, pdfName: assetName, from: viewController)
            }
        }
        
        
//        switch fileType {
//        case .pdf:
//            openPDF(at: url, pdfName: assetName, from: viewController)
//        case .image:
//            openImage(at: url, imageName: assetName, from: viewController)
//        case .audio:
//            openAudio(at: url, from: viewController)
//        case .video:
//            openVideo(at: url, from: viewController)
//        case .gif:
//            openGIF(at: url, from: viewController)
//        case .unknown:
//            print("Unsupported file type")
//        }
    }
    
    func openVideo(at url: URL, from viewController: UIViewController) {
        let videoPlayerViewController = AVPlayerViewController()
        let player = AVPlayer(url: url)
        videoPlayerViewController.player = player
        viewController.present(videoPlayerViewController, animated: true) {
            player.play()
        }
    }

    func openAudio(at url: URL, from viewController: UIViewController) {
        let audioPlayerViewController = AVPlayerViewController()
        let player = AVPlayer(url: url)
        audioPlayerViewController.player = player
        viewController.present(audioPlayerViewController, animated: true) {
            player.play()
        }
    }
    
//    func openImage(at url: String,imageName: String , from viewController: UIViewController) {
//        let imageViewController = PhotoViewerVC.instantiate(fromAppStoryboard: .presentation)
//        imageViewController.assetUrl = url
//        imageViewController.image = nil
//        imageViewController.assetName = imageName
//        imageViewController.modalTransitionStyle = .crossDissolve
//        imageViewController.modalPresentationStyle = .overFullScreen
//        viewController.present(imageViewController, animated: true)
//    }

//    func openGIF(at url: URL,gifName: String, from viewController: UIViewController) {
//        let gifVC = GIFViewerVC.instantiate(fromAppStoryboard: .presentation)
//        gifVC.assetName = gifName
//        gifVC.gifURL = url
//        gifVC.modalTransitionStyle = .crossDissolve
//        gifVC.modalPresentationStyle = .overFullScreen
//        viewController.present(gifVC, animated: true)
//    }

//    func openPDF(at url: URL, pdfName: String, from viewController: UIViewController) {
//        let pdfViewController = PDFViewerVC.instantiate(fromAppStoryboard: .presentation)
////        pdfViewController.modalPresentationStyle = .overFullScreen
////        pdfViewController.modalTransitionStyle = .crossDissolve
//        pdfViewController.pdfString = url
//        pdfViewController.assetName = pdfName
//        viewController.navigationController?.pushViewController(pdfViewController, animated: true)
//    }

    func determineFileType(from url: URL) -> FileType {
        let pathExtension = url.pathExtension.lowercased()
        
        switch pathExtension {
        case "pdf":
            return .pdf
        case "jpg", "jpeg", "png", "jfif", "pjpeg", "pjp", "svg", "webp":
            return .image
        case "mp3", "wav", "aac", "aiff", "flac", "m4a", "ogg":
            return .audio
        case "mp4", "mov", "mkv":
            return .video
        case "gif":
            return .gif
        default:
            return .unknown
        }
    }
}

enum FileType {
    case pdf
    case image
    case audio
    case video
    case gif
    case unknown
}

