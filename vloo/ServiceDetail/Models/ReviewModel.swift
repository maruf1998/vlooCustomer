//
//  ReviewModel.swift
//  vloo
//
//  Created by Maroofff   on 22/08/25.
//


import Foundation
import ObjectMapper

class ReviewModel: NSObject, Mappable {
    
    var message = ""
    var status = 0
    var data = [ReviewObject]()
    
    override init() {
    }
    
    required init?(map: ObjectMapper.Map) {
        message <- map["message"]
        status <- map["status"]
        data <- map["review_list"]
    }
    
    func mapping(map: ObjectMapper.Map) {
        message <- map["message"]
        status <- map["status"]
        data <- map["review_list"]
    }
    
}


class ReviewObject: NSObject, Mappable {
    
    var user_image = ""
    var username = ""
    var id = 0
    var review = ""
    var created_time = ""
    var review_images = [ImageModel]()
    var rate = 0
    
    override init() {
    }
    
    required init?(map: ObjectMapper.Map) {
        user_image <- map["user_image"]
        username <- map["username"]
        id <- map["id"]
        review <- map["review"]
        created_time <- map["created_time"]
        review_images <- map["review_images"]
        rate <- map["rate"]
    }
    
    func mapping(map: ObjectMapper.Map) {
        user_image <- map["user_image"]
        username <- map["username"]
        id <- map["id"]
        review <- map["review"]
        created_time <- map["created_time"]
        review_images <- map["review_images"]
        rate <- map["rate"]
    }
    
}


class ImageModel: NSObject, Mappable {
    
    var review_image = ""
    var id = 0
    
    override init() {
    }
    
    required init?(map: ObjectMapper.Map) {
        review_image <- map["review_image"]
        id <- map["id"]
    }
    
    func mapping(map: ObjectMapper.Map) {
        review_image <- map["review_image"]
        id <- map["id"]
    }
    
}
