//
//  UIImage+Extension.swift
//  FirstFaceApp
//
//  Created by Maroofff  on 23/02/24.
//

import Foundation
import UIKit
import SDWebImage
import ImageIO
import Kingfisher

extension UIImage {
    func resizeImage(targetSize: CGSize = CGSize(width: 800, height: 800 )) -> UIImage {
        let size = self.size
        
        let widthRatio  = targetSize.width  / size.width
        let heightRatio = targetSize.height / size.height
        
        // Figure out what our orientation is, and use that to form the rectangle
        var newSize: CGSize
        if(widthRatio > heightRatio) {
            newSize = CGSize(width: size.width * heightRatio, height: size.height * heightRatio)
        } else {
            newSize = CGSize(width: size.width * widthRatio, height: size.height * widthRatio)
        }
        
        // This is the rect that we've calculated out and this is what is actually used below
        let rect = CGRect(x: 0, y: 0, width: newSize.width, height: newSize.height)
        
        // Actually do the resizing to the rect using the ImageContext stuff
        UIGraphicsBeginImageContextWithOptions(newSize, false, 1.0)
        self.draw(in: rect)
        let newImage = UIGraphicsGetImageFromCurrentImageContext()
        UIGraphicsEndImageContext()
        
        return newImage ?? self
    }
    
    func updateImageOrientionUpSide() -> UIImage? {
        if self.imageOrientation == .up {
            return self
        }
        
        UIGraphicsBeginImageContextWithOptions(self.size, false, self.scale)
        self.draw(in: CGRect(x: 0, y: 0, width: self.size.width, height: self.size.height))
        if let normalizedImage:UIImage = UIGraphicsGetImageFromCurrentImageContext() {
            UIGraphicsEndImageContext()
            return normalizedImage
        }
        UIGraphicsEndImageContext()
        return nil
    }
    
    func resized(withPercentage percentage: CGFloat, isOpaque: Bool = true) -> UIImage? {
        let canvas = CGSize(width: size.width * percentage, height: size.height * percentage)
        let format = imageRendererFormat
        format.opaque = isOpaque
        return UIGraphicsImageRenderer(size: canvas, format: format).image {
            _ in draw(in: CGRect(origin: .zero, size: canvas))
        }
    }
    func resized(toWidth width: CGFloat, isOpaque: Bool = true) -> UIImage? {
        let canvas = CGSize(width: width, height: CGFloat(ceil(width/size.width * size.height)))
        let format = imageRendererFormat
        format.opaque = isOpaque
        return UIGraphicsImageRenderer(size: canvas, format: format).image {
            _ in draw(in: CGRect(origin: .zero, size: canvas))
        }
    }
}


//================================================================================

//MARK: - UIImageView {

extension UIImageView {
    
//    func setImage(strImg: String) {
//        guard let url = URL(string: strImg) else { return }
//        
//        // Calculate the size for resizing processor
//        let screenSize = self.bounds.size
//        let targetWidth = screenSize.width
//        let targetHeight = screenSize.height
//        let targetSize = CGSize(width: targetWidth, height: targetHeight)
//        
//        let processor = ResizingImageProcessor(referenceSize: targetSize, mode: .aspectFit)
//        |> RoundCornerImageProcessor(cornerRadius: 0)
//        
//        let cache = ImageCache.default
//        
//        // Check if the image is already cached
//        cache.isCached(forKey: url.absoluteString) { 
//            if isCached {
//                // Load image from cache if available
//                cache.retrieveImage(forKey: url.absoluteString) { result in
//                    switch result {
//                    case .success(let value):
//                        if let image = value.image {
//                            DispatchQueue.main.async {
//                                self.image = image // Set cached image directly
//                            }
//                        }
//                    case .failure(let error):
//                        print("Failed to retrieve cached image: \(error.localizedDescription)")
//                    }
//                }
//            } else {
//                // Image not cached, download and cache it
//                let progressView = UIProgressView(progressViewStyle: .default)
//                progressView.translatesAutoresizingMaskIntoConstraints = false
//                progressView.progressTintColor =  #colorLiteral(red: 0.2392156869, green: 0.6745098233, blue: 0.9686274529, alpha: 1)
//                self.addSubview(progressView)
//                
//                NSLayoutConstraint.activate([
//                    progressView.leadingAnchor.constraint(equalTo: self.leadingAnchor, constant: 10),
//                    progressView.trailingAnchor.constraint(equalTo: self.trailingAnchor, constant: -10),
//                    progressView.bottomAnchor.constraint(equalTo: self.bottomAnchor, constant: -10),
//                    progressView.heightAnchor.constraint(equalToConstant: 4)
//                ])
//                
//                progressView.isHidden = false
//                progressView.progress = 0.0
//                
//                DispatchQueue.main.async {
//                    self.kf.setImage(
//                        with: url,
//                        placeholder: UIImage(named: "app_logo"),
//                        options: [
//                            .processor(processor),
//                            .scaleFactor(UIScreen.main.scale),
//                            .transition(.fade(0.2)),
//                            .cacheOriginalImage,
//                            .memoryCacheExpiration(.seconds(300)),
//                            .diskCacheExpiration(.days(7)) // Keep images on disk for 7 days
//                        ],
//                        progressBlock: { receivedSize, totalSize in
//                            let progress = Float(receivedSize) / Float(totalSize)
//                            DispatchQueue.main.async {
//                                progressView.setProgress(progress, animated: true)
//                            }
//                        },
//                        completionHandler: { result in
//                            DispatchQueue.main.async {
//                                progressView.isHidden = true
//                                progressView.removeFromSuperview()
//                            }
//                            switch result {
//                            case .success(let value):
//                                print("Task done for: \(value.source.url?.absoluteString ?? "")")
//                            case .failure(let error):
//                                print("Job failed: \(error.localizedDescription)")
//                            }
//                        }
//                    )
//                }
//            }
//        }
//    }

    
    func setImage(strImg: String) {
        guard let url = URL(string: strImg) else { return }
        
        let screenSize = self.bounds.size
        let targetWidth = screenSize.width
        let targetHeight = screenSize.height //* (2/3)
        let targetSize = CGSize(width: targetWidth, height: targetHeight)
        
//        let processor = ResizingImageProcessor(referenceSize: targetSize, mode: .aspectFit)
//        |> RoundCornerImageProcessor(cornerRadius: 0)
        
        let progressView = UIProgressView(progressViewStyle: .default)
        progressView.translatesAutoresizingMaskIntoConstraints = false
        progressView.progressTintColor =  #colorLiteral(red: 0.2392156869, green: 0.6745098233, blue: 0.9686274529, alpha: 1)
        self.addSubview(progressView)
        
        NSLayoutConstraint.activate([
            progressView.leadingAnchor.constraint(equalTo: self.leadingAnchor, constant: 10),
            progressView.trailingAnchor.constraint(equalTo: self.trailingAnchor, constant: -10),
            progressView.bottomAnchor.constraint(equalTo: self.bottomAnchor, constant: -10),
            progressView.heightAnchor.constraint(equalToConstant: 4)
        ])
        
        progressView.isHidden = false
        progressView.progress = 0.0
        
        self.kf.indicatorType = .none // Remove activity indicator if present
        
        DispatchQueue.main.async {
            self.kf.setImage(
                with: url,
                placeholder: UIImage(named: "profile-picture"),
                options: [
//                    .processor(processor),
                    .scaleFactor(UIScreen.main.scale),
                    .transition(.fade(0.2)),
                    .cacheOriginalImage,
                    .memoryCacheExpiration(.seconds(300)),
                    .diskCacheExpiration(.days(7))
                ],
                progressBlock: { receivedSize, totalSize in
                    let progress = Float(receivedSize) / Float(totalSize)
                    DispatchQueue.main.async {
                        progressView.setProgress(progress, animated: true)
                    }
                },
                completionHandler: { result in
                    DispatchQueue.main.async {
                        progressView.isHidden = true
                        progressView.removeFromSuperview()
                    }
                    switch result {
                    case .success(let value):
                        print("Task done for: \(value.source.url?.absoluteString ?? "")")
                    case .failure(let error):
                        print("Job failed: \(error.localizedDescription)")
                    }
                }
            )
        }
    }
    
    func setImageWithoutDecodeImage(strImg : String) {
        if let url = URL(string: strImg) {
            let manager = SDWebImageDownloader.shared
            manager.config.downloadTimeout = 600
            
//            self.kf.setImage(with: url)

//            self.sd_setImage(with: url, placeholderImage: nil)
            self.sd_setImage(with: url, placeholderImage: nil, options: [.scaleDownLargeImages], completed: nil)
            /*if let url = URL(string: strImg) {
                self.kf.setImage( with: url, placeholder: nil,
                                  options: [
                                    .transition(.fade(1)),
//                                    .fromMemoryCacheOrRefresh,
                                    .cacheOriginalImage
//                                    .backgroundDecode
                                  ])
            }*/
        }
    }
    
    func setImgPixel(strImg : String) {
        if let url = URL(string: strImg) {
            let manager = SDWebImageDownloader.shared
            manager.config.downloadTimeout = 600
            self.sd_setImage(with: url, placeholderImage: nil)
            self.sd_setImage(with: url, placeholderImage: nil, options: .avoidDecodeImage, completed: nil)
        }
    }
    
}

//================================================================================

extension UIImage {
    public class func gif(data: Data) -> UIImage? {
        guard let source = CGImageSourceCreateWithData(data as CFData, nil) else {
            print("Image source is nil")
            return nil
        }

        return UIImage.animatedImageWithSource(source)
    }

    class func animatedImageWithSource(_ source: CGImageSource) -> UIImage? {
        let count = CGImageSourceGetCount(source)
        var images = [CGImage]()
        var duration: Double = 0.0

        for i in 0..<count {
            if let image = CGImageSourceCreateImageAtIndex(source, i, nil) {
                images.append(image)
                let delaySeconds = UIImage.delayForImageAtIndex(Int(i), source: source)
                duration += delaySeconds
            }
        }

        let animation = UIImage.animatedImage(with: images.map { UIImage(cgImage: $0) }, duration: duration)
        return animation
    }

    class func delayForImageAtIndex(_ index: Int, source: CGImageSource!) -> Double {
        var delay = 0.1

        let cfProperties = CGImageSourceCopyPropertiesAtIndex(source, index, nil)
        let gifProperties: CFDictionary = unsafeBitCast(
            CFDictionaryGetValue(cfProperties,
                                 Unmanaged.passUnretained(kCGImagePropertyGIFDictionary).toOpaque()),
            to: CFDictionary.self)

        var delayObject: AnyObject = unsafeBitCast(
            CFDictionaryGetValue(gifProperties,
                                 Unmanaged.passUnretained(kCGImagePropertyGIFUnclampedDelayTime).toOpaque()),
            to: AnyObject.self)
        if delayObject.doubleValue == 0 {
            delayObject = unsafeBitCast(
                CFDictionaryGetValue(gifProperties,
                                     Unmanaged.passUnretained(kCGImagePropertyGIFDelayTime).toOpaque()),
                to: AnyObject.self)
        }

        if let delay = delayObject as? Double, delay > 0 {
            return delay
        }

        return delay
    }
    
    func saveImageToTemporaryDirectory() -> URL? {
        let tempDirectory = FileManager.default.temporaryDirectory
        let fileName = UUID().uuidString + ".jpg"
        let fileURL = tempDirectory.appendingPathComponent(fileName)
        
        if let imageData = self.jpegData(compressionQuality: 0.65) {
            do {
                try imageData.write(to: fileURL)
                return fileURL
            } catch {
                print("Error saving image to temporary directory: \(error)")
            }
        }
        return nil
    }
    
    func fixOrientation() -> UIImage {
        guard imageOrientation != .up else { return self }
        
        UIGraphicsBeginImageContextWithOptions(size, false, scale)
        draw(in: CGRect(origin: .zero, size: size))
        let normalizedImage = UIGraphicsGetImageFromCurrentImageContext()
        UIGraphicsEndImageContext()
        
        return normalizedImage ?? self
    }
}

extension UIButton {
    func setSelected() {
        self.alpha = 0.3
        self.isEnabled = false
    }
    
    func setUnselected() {
        self.alpha = 1.0
        self.isEnabled = true
    }
}

extension URL {
    func convertCMYKImageToRGB() -> UIImage? {
        guard let imageSource = CGImageSourceCreateWithURL(self as CFURL, nil),
              let cgImage = CGImageSourceCreateImageAtIndex(imageSource, 0, nil) else {
            print("Failed to load CGImage from URL")
            return nil
        }

        // Ensure the image has an RGB color space
        let colorSpace = CGColorSpaceCreateDeviceRGB()
        let width = cgImage.width
        let height = cgImage.height
        let bitsPerComponent = 8
        let bytesPerRow = width * 4 // 4 bytes per pixel (RGBA)

        guard let context = CGContext(data: nil,
                                       width: width,
                                       height: height,
                                       bitsPerComponent: bitsPerComponent,
                                       bytesPerRow: bytesPerRow,
                                       space: colorSpace,
                                       bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue) else {
            print("Failed to create CGContext")
            return nil
        }

        context.draw(cgImage, in: CGRect(x: 0, y: 0, width: CGFloat(width), height: CGFloat(height)))

        guard let newCGImage = context.makeImage() else {
            print("Failed to create new CGImage")
            return nil
        }

        return UIImage(cgImage: newCGImage)
    }
}
