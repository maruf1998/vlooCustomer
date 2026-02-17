//
//  RegisterModel.swift
//  vloo
//
//  Created by Maroofff  on 09/04/25.
//

import Foundation
import ObjectMapper

class RegisterModel: NSObject, Mappable {
    
    var data = RegisterDataObject()
    var message = ""
    var status = 0
    
    override init() {
    }
    
    required init?(map: ObjectMapper.Map) {
        data <- map["data"]
        message <- map["message"]
        status <- map["status"]
    }
    
    func mapping(map: ObjectMapper.Map) {
        data <- map["data"]
        message <- map["message"]
        status <- map["status"]
    }
    
}

class RegisterDataObject: NSObject, Mappable {
    
    var _id = 0
    var countryCode = ""
    var deviceId = ""
    var deviceType = ""
    var email = ""
    var image = ""
    var last_login_date_and_time = ""
    var lat = ""
    var long = ""
    var mobile = ""
    var name = ""
    var notification_button = false
    var role = ""
    var token = ""
    var is_profile_completed = false
    var active_language = ""
    
    override init() {
    }
    
    required init?(map: ObjectMapper.Map) {
        _id <- map["_id"]
        countryCode <- map["countryCode"]
        deviceId <- map["deviceId"]
        deviceType <- map["deviceType"]
        email <- map["email"]
        image <- map["image"]
        last_login_date_and_time <- map["last_login_date_and_time"]
        lat <- map["lat"]
        long <- map["long"]
        mobile <- map["mobile"]
        name <- map["name"]
        notification_button <- map["notification_button"]
        role <- map["role"]
        token <- map["token"]
        is_profile_completed <- map["is_profile_completed"]
        active_language <- map["active_language"]
    }
    
    func mapping(map: ObjectMapper.Map) {
        _id <- map["_id"]
        countryCode <- map["countryCode"]
        deviceId <- map["deviceId"]
        deviceType <- map["deviceType"]
        email <- map["email"]
        image <- map["image"]
        last_login_date_and_time <- map["last_login_date_and_time"]
        lat <- map["lat"]
        long <- map["long"]
        mobile <- map["mobile"]
        name <- map["name"]
        notification_button <- map["notification_button"]
        role <- map["role"]
        token <- map["token"]
        is_profile_completed <- map["is_profile_completed"]
        active_language <- map["active_language"]
    }
    
}

