    //
    //  AFWrapper.swift
    //  Ski Instructor
    //
    //  Created by Azhar Shaikh on 9/21/19.
    //  Copyright © 2019 Azhar Shaikh. All rights reserved.
    //


import UIKit
import Alamofire
import SwiftyJSON
import ObjectMapper

class AFWrapper: NSObject {
    
    static let networkReachabilityManager = NetworkReachabilityManager()
    static let networkManager = NetworkManager.shared
    
        // Function to check network connectivity
    class func isConnectedToNetwork() -> Bool {
        return networkReachabilityManager?.isReachable ?? false
    }
    
//        // Function to show alert and redirect to Wi-Fi settings
//    class func showNoConnectionAlert() {
//        guard let topController = UIApplication.shared.windows.first?.rootViewController else { return }
//        
//        let alert = UIAlertController(
//            title: "No Internet Connection",
//            message: "Please connect to the internet.",
//            preferredStyle: .alert
//        )
//        
//        alert.addAction(UIAlertAction(title: "Settings", style: .default, handler: { _ in
//            if let url = URL(string: UIApplication.openSettingsURLString) {
//                UIApplication.shared.open(url, options: [:], completionHandler: nil)
//            }
//        }))
//        
//        alert.addAction(UIAlertAction(title: "Cancel", style: .cancel, handler: nil))
//        
//        topController.present(alert, animated: true, completion: nil)
//    }
    
    class func requestGETURL(_ strURL: String, success:@escaping (JSON) -> Void, failure:@escaping (Error) -> Void) {
        
            // Check network connection before making the request
//        guard isConnectedToNetwork() else {
//            showNoConnectionAlert()
//            let noConnectionError = NSError(domain: "", code: NSURLErrorNotConnectedToInternet, userInfo: [NSLocalizedDescriptionKey: "No Internet Connection"])
//            failure(noConnectionError)
//            return
//        }
            //        networkManager.startRequest(url: strURL, method: .get)
        AF.request(strURL, method: .get, encoding: JSONEncoding.default)
            .responseJSON { response in
                switch response.result {
                    case .success(let value):
                        let resJson = JSON(value)
                        success(resJson)
                    case .failure(let error):
                        print(error.localizedDescription)
                }
            }
    }
    
    class func requestGETURLWithHeader(_ strURL : String, params : [String : AnyObject]?, headers : [String : String]?, success:@escaping (JSON) -> Void, failure:@escaping (Error) -> Void){
        
            // Check network connection before making the request
//        guard isConnectedToNetwork() else {
//            showNoConnectionAlert()
//            let noConnectionError = NSError(domain: "", code: NSURLErrorNotConnectedToInternet, userInfo: [NSLocalizedDescriptionKey: "No Internet Connection"])
//            failure(noConnectionError)
//            return
//        }
        
        print(strURL)
        print(headers ?? [:])
        var header : HTTPHeaders = []
        if  UserDefaults.standard.value(forKey: "Token") != nil
        {
            header = ["Authorization" : UserDefaults.standard.value(forKey: "Token")  as?  String  ??  ""]
        }
            //        networkManager.startRequest(url: strURL, method: .get)
        AF.request(strURL, method: .get,  parameters: params, encoding: JSONEncoding.default, headers : header)
            .responseJSON { response in
                if let statusCode = response.response?.statusCode {
                    checkStatusCode(statusCode: statusCode)
                }
                switch response.result {
                    case .success(let value):
                        let resJson = JSON(value)
                        success(resJson)
                    case .failure(let error):
                        print(error.localizedDescription)
                }
            }
    }
    
    
    class func requestGetUrlWithParam(_ strURL : String, params : [String : AnyObject]?, headers : [String : String]?, success:@escaping (JSON) -> Void, failure:@escaping (Error) -> Void){
            // Check network connection before making the request
//        guard isConnectedToNetwork() else {
//            showNoConnectionAlert()
//            let noConnectionError = NSError(domain: "", code: NSURLErrorNotConnectedToInternet, userInfo: [NSLocalizedDescriptionKey: "No Internet Connection"])
//            failure(noConnectionError)
//            return
//        }
        print(strURL)
        var header : HTTPHeaders = []
        if  UserDefaults.standard.value(forKey: CONSTANT.USERDEFAULTS.token) != nil
        {
            header = ["Authorization" : UserDefaults.standard.value(forKey: CONSTANT.USERDEFAULTS.token)  as?  String  ??  ""]
        }
        
            //        networkManager.startRequest(url: strURL, method: .get)
        AF.request(strURL, method: .get,  parameters: params, encoding: JSONEncoding.default)
            .responseJSON { response in
                if let statusCode = response.response?.statusCode {
                    checkStatusCode(statusCode: statusCode)
                }
                switch response.result {
                    case .success(let value):
                        let resJson = JSON(value)
                        success(resJson)
                    case .failure(let error):
                        print(error)
                }
            }
    }
    class func requestDeleteUrlWithParam(_ strURL : String, params : [String : AnyObject]?, headers : [String : String]?, success:@escaping (JSON) -> Void, failure:@escaping (Error) -> Void){
        
            // Check network connection before making the request
//        guard isConnectedToNetwork() else {
//            showNoConnectionAlert()
//            let noConnectionError = NSError(domain: "", code: NSURLErrorNotConnectedToInternet, userInfo: [NSLocalizedDescriptionKey: "No Internet Connection"])
//            failure(noConnectionError)
//            return
//        }
        
        print(strURL)
        print(params!)
        var header : HTTPHeaders = []
        if  UserDefaults.standard.value(forKey: CONSTANT.USERDEFAULTS.token) != nil
        {
            header = ["Authorization" : UserDefaults.standard.value(forKey: CONSTANT.USERDEFAULTS.token)  as?  String  ??  ""]
        }
            //        networkManager.startRequest(url: strURL, method: .delete)
        AF.request(strURL, method: .delete,  parameters: params, encoding: JSONEncoding.default, headers : header)
            .responseJSON { response in
                if let statusCode = response.response?.statusCode {
                    checkStatusCode(statusCode: statusCode)
                }
                switch response.result {
                    case .success(let value):
                        let resJson = JSON(value)
                        success(resJson)
                    case .failure(let error):
                        print(error)
                }
            }
    }
    class func requestPOSTURLHeader(_ strURL : String, params : [String : AnyObject]?, headers : [String : String]?, success:@escaping (JSON) -> Void, failure:@escaping (Error) -> Void){
        
            // Check network connection before making the request
//        guard isConnectedToNetwork() else {
//            showNoConnectionAlert()
//            let noConnectionError = NSError(domain: "", code: NSURLErrorNotConnectedToInternet, userInfo: [NSLocalizedDescriptionKey: "No Internet Connection"])
//            failure(noConnectionError)
//            return
//        }
        
        print(strURL)
        print(params!)
        var header : HTTPHeaders = []
        if  UserDefaults.standard.value(forKey: "Token") != nil
        {
            header = ["authorization" : UserDefaults.standard.value(forKey: "Token")  as?  String  ??  ""]
        }
        print(header)
            //        networkManager.startRequest(url: strURL, method: .post)
        AF.request(strURL, method: .post,  parameters: params, headers : header)
            .responseJSON { response in
                
                    //                let responseData = String(data: response.data!, encoding: String.Encoding.utf8)
                    //               print(responseData)
                    //
                if let statusCode = response.response?.statusCode {
                    checkStatusCode(statusCode: statusCode)
                }
                switch response.result {
                    case .success(let value):
                        let resJson = JSON(value)
                        success(resJson)
                    case .failure(let error):
                        print(error.localizedDescription)
                }
            }
    }
    class func requestPOSTURL(_ strURL : String, params : [String : AnyObject]?, headers : [String : String]?, success:@escaping (JSON) -> Void, failure:@escaping (Error) -> Void){
        
            // Check network connection before making the request
//        guard isConnectedToNetwork() else {
//            showNoConnectionAlert()
//            let noConnectionError = NSError(domain: "", code: NSURLErrorNotConnectedToInternet, userInfo: [NSLocalizedDescriptionKey: "No Internet Connection"])
//            failure(noConnectionError)
//            return
//        }
        
        print(strURL)
        print(params!)
            //        networkManager.startRequest(url: strURL, method: .post)
        AF.request(strURL, method: .post,  parameters: params, headers : nil)
            .responseJSON { response in
                if let statusCode = response.response?.statusCode {
                    checkStatusCode(statusCode: statusCode)
                }
                switch response.result {
                    case .success(let value):
                        let resJson = JSON(value)
                        success(resJson)
                    case .failure(let error):
                        print(error.localizedDescription)
                }
            }
    }
    
    class func requestPOSTURLWithJson(_ strURL : String, params : [String : AnyObject]?, headers : [String : String]?, success:@escaping (JSON) -> Void, failure:@escaping (Error) -> Void){
        
            // Check network connection before making the request
//        guard isConnectedToNetwork() else {
//            showNoConnectionAlert()
//            let noConnectionError = NSError(domain: "", code: NSURLErrorNotConnectedToInternet, userInfo: [NSLocalizedDescriptionKey: "No Internet Connection"])
//            failure(noConnectionError)
//            return
//        }
        
        print(strURL)
        print(params!)
        var header : HTTPHeaders = []
        
        if  UserDefaults.standard.value(forKey: CONSTANT.USERDEFAULTS.token) != nil
        {
            header = ["Authorization" : UserDefaults.standard.value(forKey: CONSTANT.USERDEFAULTS.token)  as?  String  ??  ""]
        }
            //        networkManager.startRequest(url: strURL, method: .post)
            //        var header : HTTPHeaders = []
            //        if UserDefaults.standard.bool(forKey: "IstrialUser") == true{
            //            header = ["Authorization": ""]
            //
            //        }else{
            ////            header = ["Authorization": String.localizedStringWithFormat("%@",UserDefaults.standard.string(forKey: Constants.KEYS.TOKEN)! as String)]
            //        }
        
        AF.request(strURL, method: .post,  parameters: params, encoding: JSONEncoding.default, headers : header)
            .responseJSON { response in
                if let statusCode = response.response?.statusCode {
                    checkStatusCode(statusCode: statusCode)
                }
                switch response.result {
                    case .success(let value):
                        let resJson = JSON(value)
                        success(resJson)
                    case .failure(let error):
                        print(error.localizedDescription)
                        failure(error)
                }
            }
    }
    
    class func requestPUTURL(_ strURL : String, params : [String : AnyObject]?, headers : [String : String]?, success:@escaping (JSON) -> Void, failure:@escaping (Error) -> Void){
        
            // Check network connection before making the request
//        guard isConnectedToNetwork() else {
//            showNoConnectionAlert()
//            let noConnectionError = NSError(domain: "", code: NSURLErrorNotConnectedToInternet, userInfo: [NSLocalizedDescriptionKey: "No Internet Connection"])
//            failure(noConnectionError)
//            return
//        }
        
        print(strURL)
        print(params!)
        var header : HTTPHeaders = []
        if  UserDefaults.standard.value(forKey: CONSTANT.USERDEFAULTS.token) != nil
        {
            header = ["Authorization" : UserDefaults.standard.value(forKey: "Token")  as?  String  ??  ""]
        }
        
        print(header)
            //        networkManager.startRequest(url: strURL, method: .put)
        AF.request(strURL, method: .put,  parameters: params, headers : header)
            .responseJSON { response in
                if let statusCode = response.response?.statusCode {
                    checkStatusCode(statusCode: statusCode)
                }
                switch response.result {
                    case .success(let value):
                        let resJson = JSON(value)
                        success(resJson)
                    case .failure(let error):
                        print(error)
                }
            }
        
    }
    class func requestPUTURLWithJson(_ strURL : String, params : [String : AnyObject]?, headers : [String : String]?, success:@escaping (JSON) -> Void, failure:@escaping (Error) -> Void){
        
            // Check network connection before making the request
//        guard isConnectedToNetwork() else {
//            showNoConnectionAlert()
//            let noConnectionError = NSError(domain: "", code: NSURLErrorNotConnectedToInternet, userInfo: [NSLocalizedDescriptionKey: "No Internet Connection"])
//            failure(noConnectionError)
//            return
//        }
        
        print(strURL)
        print(params!)
        var header : HTTPHeaders = []
            //        networkManager.startRequest(url: strURL, method: .put)
        if  UserDefaults.standard.value(forKey: "Token") != nil
        {
            header = ["Authorization" : UserDefaults.standard.value(forKey: "Token")  as?  String  ??  ""]
        }
        AF.request(strURL, method: .put,  parameters: params, encoding: JSONEncoding.default, headers : header)
            .responseJSON { response in
                if let statusCode = response.response?.statusCode {
                    checkStatusCode(statusCode: statusCode)
                }
                switch response.result {
                    case .success(let value):
                        let resJson = JSON(value)
                        success(resJson)
                    case .failure(let error):
                        print(error)
                }
            }
        
        
        
    }
    
    class func uploadFormData(_ strURL: String,method: HTTPMethod, multipartFormDataBuilder: @escaping (MultipartFormData) -> Void, success: @escaping (JSON) -> Void, failure: @escaping (Error) -> Void) {
        
            // Check network connection before making the request
//        guard isConnectedToNetwork() else {
//            showNoConnectionAlert()
//            let noConnectionError = NSError(domain: "", code: NSURLErrorNotConnectedToInternet, userInfo: [NSLocalizedDescriptionKey: "No Internet Connection"])
//            failure(noConnectionError)
//            return
//        }
        
        guard let token = UserDefaults.standard.value(forKey: CONSTANT.USERDEFAULTS.token) as? String else {
                // Handle token not found error
            return
        }
        print(strURL)
        let headers: HTTPHeaders = ["Authorization": token,"Content-Type":"multipart/form-data"]
            //        networkManager.startRequest(url: strURL, method: .post)
        AF.upload(
            multipartFormData: { multipartFormData in
                multipartFormDataBuilder(multipartFormData)
            },
            to: strURL,
            method: method,
            headers: headers)
        .responseJSON { response in
            if let statusCode = response.response?.statusCode {
                checkStatusCode(statusCode: statusCode)
            }
            switch response.result {
                case .success(let value):
                    let resJson = JSON(value)
                    success(resJson)
                case .failure(let error):
                    failure(error)
            }
        }
    }
}

func checkStatusCode(statusCode:Int)
{
    if(statusCode == 401)
    {
        UIApplication.shared.applicationIconBadgeNumber = 0
        defaults.removeObject(forKey: CONSTANT.USERDEFAULTS.user_info)
        
        DispatchQueue.main.async {
            let app: AppDelegate = UIApplication.shared.delegate as! AppDelegate
            let storyboard = UIStoryboard(name: "Auth", bundle: nil)
            let navBar = storyboard.instantiateViewController(identifier: "LoginVC")
            app.window?.rootViewController = navBar
        }
      
        return
    }
}
