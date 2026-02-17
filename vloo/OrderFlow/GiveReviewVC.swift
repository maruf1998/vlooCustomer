//
//  GiveReviewVC.swift
//  vloo
//
//  Created by Maroofff  on 09/12/24.
//

import UIKit
import Lightbox
import OpalImagePicker
import Photos
import Alamofire
import SVProgressHUD
import ObjectMapper
import IQTextView
import Cosmos

class GiveReviewVC: UIViewController , UITextViewDelegate {
    
    @IBOutlet weak var btnUploadPhotos: UIButton!
    @IBOutlet weak var imageCollectionList: UICollectionView!
    @IBOutlet weak var txtDescription: IQTextView!
    @IBOutlet weak var ratingView: CosmosView!
    
    var main_vc = UIViewController()
    var SelectedImages = [UIImage]()
    var request_obj = RequestListObject()
    var RatingModule : SuccessModel = SuccessModel()
    var isFromOrderList = false
    var onDoneBlock : ((Bool) -> Void)?
    
    var isFromDetailSreen = false
    
    
    override func viewDidLoad() {
        super.viewDidLoad()

        self.modalTransitionStyle = .crossDissolve
        self.modalPresentationStyle = .overFullScreen
        
        self.txtDescription.delegate = self
        self.txtDescription.text = "Write here...".localized
    }
    
    override func viewWillAppear(_ animated: Bool) {
        self.imageCollectionList.isHidden = self.SelectedImages.count == 0
        if self.traitCollection.userInterfaceStyle == .dark {
            btnUploadPhotos.borderColor = #colorLiteral(red: 0.9999999404, green: 1, blue: 1, alpha: 1)
        } else {
            btnUploadPhotos.borderColor = #colorLiteral(red: 0.3568627451, green: 0.8156862745, blue: 0.8431372549, alpha: 1)
        }
    }
    
    override func traitCollectionDidChange(_ previousTraitCollection: UITraitCollection?) {
        super.traitCollectionDidChange(previousTraitCollection)
        
        if self.traitCollection.hasDifferentColorAppearance(comparedTo: previousTraitCollection) {
            if self.traitCollection.userInterfaceStyle == .dark {
                btnUploadPhotos.borderColor = #colorLiteral(red: 0.9999999404, green: 1, blue: 1, alpha: 1)
            } else {
                btnUploadPhotos.borderColor = #colorLiteral(red: 0.3568627451, green: 0.8156862745, blue: 0.8431372549, alpha: 1)
            }
        }

    }

    @IBAction func btnSkipClk(_ sender: UIButton) {
        self.dismiss(animated: true)
    }

    @IBAction func btnSubmitClk(_ sender: UIButton) {
        if self.ratingView.rating == 0{
            self.view.makeToast("Please select rating.".localized)
        } else if self.txtDescription.text! == "" || self.txtDescription.text == "Write here...".localized{
            self.view.makeToast("Please enter review.".localized)
        } else{
            self.AddRating_API()
        }
    }
    
    @IBAction func btnUploadClk(_ sender: UIButton) {
        if SelectedImages.count < 4 {
            RequestAccessImages()
        } else {
            self.view.makeToast("You can select Maximum 4 Images.".localized)
        }
    }
    
    
    //MARK: --- AddRating_API
    func AddRating_API()
    {
        SVProgressHUD.show()
        let parameters = [ "request_id": "\(self.request_obj.id)" ,
                           "rate": "\(self.ratingView.rating)" ,
                           "review": self.txtDescription.text! ] as [String : Any]
        print(parameters)
        
        let timestamp = NSDate().timeIntervalSince1970
        AF.upload(
            multipartFormData: { multipartFormData in
                
                for (key, value) in parameters {
                    if let temp = value as? String {
                        multipartFormData.append(temp.data(using: .utf8)!, withName: key )
                    }
                }
                
                for i in 0..<self.SelectedImages.count{
                    let imgData1 = self.SelectedImages[i].jpegData(compressionQuality: 1.0)!
                    multipartFormData.append(imgData1, withName:"images" , fileName:"\(timestamp)image.jpeg", mimeType: "image/jpeg")
                }
            
            },
            to: "\(CONSTANT.URLS.ADD_RATING_API)", method: .post , headers: ["Authorization":UserDefaults.standard.string(forKey: CONSTANT.USERDEFAULTS.token)! ])
        .response { resp in
            print(resp)
            guard let data = resp.data else { return }
            do {
                let json = try JSONSerialization.jsonObject(with: data, options: .allowFragments) as! [String:Any]
                print(json)
                SVProgressHUD.dismiss()
                self.RatingModule = Mapper<SuccessModel>().map(JSONObject: json)!
                if self.RatingModule.status == 1 {
                    
                    if self.isFromOrderList {
                        self.onDoneBlock!(true)
                        self.dismiss(animated: true)
                    }else{
                        self.dismiss(animated: true) {
                            let vc = ReviewGivenVC.instantiate(fromAppStoryboard: .order)
                            vc.isFromDetailSreen = self.isFromDetailSreen
                            vc.modalTransitionStyle = .crossDissolve
                            vc.modalPresentationStyle = .overFullScreen
                            self.main_vc.present(vc, animated: true)
                        }
                    }
                   
                }else{
                    self.view.makeToast(self.RatingModule.message)
                }
            } catch let error as NSError {
                SVProgressHUD.dismiss()
                self.view.makeToast(error.localizedDescription)
                print(error)
            }
        }
    }
    
    
    func textViewDidEndEditing(_ textView: UITextView)  {
        if textView.text == "" {
            textView.text = "Write here...".localized
        }
    }
    
    func textViewDidBeginEditing(_ textView: UITextView)  {
        if textView.text == "Write here...".localized{
            textView.text = ""
        }
    }
    
}


extension GiveReviewVC: UICollectionViewDelegateFlowLayout, UICollectionViewDataSource {
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        return CGSize(width: 80, height: 80)
    }
    
    func collectionView (_ collectionView: UICollectionView, numberOfItemsInSection InSectionsection: Int) -> Int {
        return SelectedImages.count
    }
    
    func collectionView (_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell : ImageCollectionViewCell = collectionView.dequeueReusableCell(withReuseIdentifier: "ImageCollectionViewCell", for: indexPath as IndexPath) as! ImageCollectionViewCell
        cell.backgroundColor = UIColor.clear
        cell.imgReview.image = SelectedImages[indexPath.row]
        cell.btnDelete.addTarget(self, action: #selector(deleteTapped), for: .touchUpInside)
        cell.btnDelete.tag = indexPath.row
        
        return cell
    }
    
    @objc func deleteTapped(_ sender: UIButton) {
        SelectedImages.remove(at: sender.tag)
        self.imageCollectionList.isHidden = self.SelectedImages.count == 0
        self.imageCollectionList.reloadData()
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        var MyLightBox : [LightboxImage] = []
        let light =  LightboxImage(image: (SelectedImages[indexPath.row]))
        MyLightBox.append(light)
        let controller = LightboxController(images: MyLightBox)
        controller.dynamicBackground = true
        controller.goTo(indexPath.row)
        present(controller, animated: true, completion: nil)
    }
    
}


extension GiveReviewVC : OpalImagePickerControllerDelegate {
    
    func imagePickerDidCancel(_ picker: OpalImagePickerController) {
        //Cancel action?
        presentedViewController?.dismiss(animated: true, completion: nil)
    }
    
    func imagePicker(_ picker: OpalImagePickerController, didFinishPickingAssets assets: [PHAsset]) {
        DispatchQueue.main.async{
            picker.dismiss(animated: true) {
                let imageManager = PHImageManager.init()
                let options = PHImageRequestOptions.init()
                options.deliveryMode = .highQualityFormat
                options.resizeMode = .exact
                options.isSynchronous = true
                options.isNetworkAccessAllowed = true
                
                for asset: PHAsset in assets
                {
                    self.SelectedImages.append(self.getUIImage(asset: asset)!)
                    self.imageCollectionList.isHidden = self.SelectedImages.count == 0
                    self.imageCollectionList.reloadData()
                    print(self.SelectedImages.count)
                }
            }
        }
    }
    
    func RequestAccessImages(){
        PHPhotoLibrary.requestAuthorization({
            (status) in
            switch (status)
            {
            case .authorized:
                DispatchQueue.main.async
                {
                    let imagePicker = OpalImagePickerController()
                    imagePicker.allowedMediaTypes = Set([PHAssetMediaType.image])
                    imagePicker.imagePickerDelegate = self
                    
                    if self.SelectedImages.count == 0{
                        imagePicker.maximumSelectionsAllowed = 4
                    }else if self.SelectedImages.count == 1 {
                        imagePicker.maximumSelectionsAllowed = 3
                    }else if self.SelectedImages.count == 2 {
                        imagePicker.maximumSelectionsAllowed = 2
                    }else if self.SelectedImages.count == 3 {
                        imagePicker.maximumSelectionsAllowed = 1
                    }
                    self.present(imagePicker, animated: true, completion: nil)
                }
            case .notDetermined:
                AVCaptureDevice.requestAccess(for: .video) { (granted) in
                    if (granted)
                    {
                        DispatchQueue.main.async
                        {
                            let imagePicker = OpalImagePickerController()
                            imagePicker.allowedMediaTypes = Set([PHAssetMediaType.image])
                            imagePicker.imagePickerDelegate = self
                            
                            if self.SelectedImages.count == 0{
                                imagePicker.maximumSelectionsAllowed = 4
                            }else if self.SelectedImages.count == 1 {
                                imagePicker.maximumSelectionsAllowed = 3
                            }else if self.SelectedImages.count == 2 {
                                imagePicker.maximumSelectionsAllowed = 2
                            }else if self.SelectedImages.count == 3 {
                                imagePicker.maximumSelectionsAllowed = 1
                            }
                            self.present(imagePicker, animated: true, completion: nil)
                        }
                    }
                    
                }
            case .denied:
                self.camDenied()
            case .restricted:
                let alert = UIAlertController(title: "Restricted".localized,
                                              message: "You've been restricted from using the camera on this device. Without camera access you can't select images.".localized,
                                              preferredStyle: .alert)
                
                let okAction = UIAlertAction(title: "OK".localized, style: .default, handler: nil)
                alert.addAction(okAction)
                self.present(alert, animated: true, completion: nil)
            case .limited:
                break
            @unknown default:
                fatalError()
            }
        })
    }
    
    
    func camDenied()
    {
        DispatchQueue.main.async
        {
            var alertText = "It looks like your privacy settings are preventing us from accessing your camera to Upload Images. You can fix this by doing the following:\n\n1. Close this app.\n\n2. Open the Settings app.\n\n3. Scroll to the bottom and select this app in the list.\n\n4. Allow Access.\n\n5. Open this app and try again.".localized
            var alertButton = "OK".localized
            var CancelButton = "Cancel".localized
            var goAction = UIAlertAction(title: alertButton, style: .default, handler: nil)
            let CanceAction = UIAlertAction(title: CancelButton, style: .default, handler:nil
            )
            if UIApplication.shared.canOpenURL(URL(string: UIApplication.openSettingsURLString)!)
            {
                alertText = "It looks like your privacy settings are preventing us from accessing your camera to Upload Images. You can fix this by doing the following:\n\n1. Touch the Go button below to open the Settings app.\n\n2. Allow Access.\n\n3. Open this app and try again.".localized
                alertButton = "Go".localized
                goAction = UIAlertAction(title: alertButton, style: .default, handler: {(alert: UIAlertAction!) -> Void in
                    UIApplication.shared.open(URL(string: UIApplication.openSettingsURLString)!, options: [:], completionHandler: nil)
                })
            }
            let alert = UIAlertController(title: "Error".localized, message: alertText, preferredStyle: .alert)
            alert.addAction(goAction)
            alert.addAction(CanceAction)
            self.present(alert, animated: true, completion: nil)
        }
    }
    
    func getUIImage(asset: PHAsset) -> UIImage? {
        return asset.getAssetThumbnail()
    }
    
}


class ImageCollectionViewCell : UICollectionViewCell {
    
    @IBOutlet weak var imgReview: UIImageView!
    @IBOutlet weak var btnDelete: UIButton!
    
}

extension PHAsset {
    func getAssetThumbnail() -> UIImage {
        let manager = PHImageManager.default()
        let option = PHImageRequestOptions()
        var thumbnail = UIImage()
        option.version = .original
        option.isSynchronous = true
        option.isNetworkAccessAllowed = true
        manager.requestImage(for: self,
                             targetSize: CGSize(width: self.pixelWidth, height: self.pixelHeight),
                             contentMode: .aspectFit,
                             options: option,
                             resultHandler: {(result, info) -> Void in
            thumbnail = result!
        })
        return thumbnail
    }
}
