//
//  NotificationModel.swift
//  vloo
//
//  Created by Maroofff   on 27/08/25.
//

import Foundation
import ObjectMapper

class NotificationModel: NSObject, Mappable {
    
    var message = ""
    var status = 0
    var notification_list = [NotificationObject]()
    
    override init() {
    }
    
    required init?(map: ObjectMapper.Map) {
        message <- map["message"]
        status <- map["status"]
        notification_list <- map["notification_list"]
    }
    
    func mapping(map: ObjectMapper.Map) {
        message <- map["message"]
        status <- map["status"]
        notification_list <- map["notification_list"]
    }
    
}

class NotificationObject: NSObject, Mappable {
    
    var date = ""
    var list = [NotificationDataObject]()
    
    override init() {
    }
    
    required init?(map: ObjectMapper.Map) {
        date <- map["date"]
        list <- map["list"]
    }
    
    func mapping(map: ObjectMapper.Map) {
        date <- map["date"]
        list <- map["list"]
    }
    
}

class NotificationDataObject: NSObject, Mappable {
    
    var created_time = ""
    var title = ""
    var id = 0
    var message = ""
    
    override init() {
    }
    
    required init?(map: ObjectMapper.Map) {
        created_time <- map["created_time"]
        title <- map["title"]
        id <- map["id"]
        message <- map["message"]
    }
    
    func mapping(map: ObjectMapper.Map) {
        created_time <- map["created_time"]
        title <- map["title"]
        id <- map["id"]
        message <- map["message"]
    }
    
}
