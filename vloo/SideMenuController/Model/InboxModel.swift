//
//  InboxModel.swift
//  vloo
//
//  Created by Maroofff   on 23/08/25.
//


import Foundation
import ObjectMapper

class InboxModel: NSObject, Mappable {
    
    var message = ""
    var status = 0
    var chat_list = [InboxObject]()
    
    override init() {
    }
    
    required init?(map: ObjectMapper.Map) {
        message <- map["message"]
        status <- map["status"]
        chat_list <- map["chat_list"]
    }
    
    func mapping(map: ObjectMapper.Map) {
        message <- map["message"]
        status <- map["status"]
        chat_list <- map["chat_list"]
    }
    
}


class InboxObject: NSObject, Mappable {
    
    var message_by = ""
    var email = ""
    var id = 0
    var name = ""
    var created_time = ""
    var Description = ""
    var user_image = ""
    var username = ""
    var request_id = ""
    
    override init() {
    }
    
    required init?(map: ObjectMapper.Map) {
        message_by <- map["message_by"]
        email <- map["email"]
        id <- map["id"]
        name <- map["name"]
        created_time <- map["created_time"]
        Description <- map["description"]
        user_image <- map["user_image"]
        username <- map["username"]
        request_id <- map["request_id"]
    }
    
    func mapping(map: ObjectMapper.Map) {
        message_by <- map["message_by"]
        email <- map["email"]
        id <- map["id"]
        name <- map["name"]
        created_time <- map["created_time"]
        Description <- map["description"]
        user_image <- map["user_image"]
        username <- map["username"]
        request_id <- map["request_id"]
    }
    
}
