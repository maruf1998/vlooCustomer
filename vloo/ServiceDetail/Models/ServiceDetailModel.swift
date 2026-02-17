//
//  ServiceDetailModel.swift
//  vloo
//
//  Created by Maroofff  on 10/04/25.
//

import Foundation
import ObjectMapper

class ServiceDetailModel: NSObject, Mappable {
    
    var message = ""
    var status = 0
    var data = BannerListObject()
    
    override init() {
    }
    
    required init?(map: ObjectMapper.Map) {
        message <- map["message"]
        status <- map["status"]
        data <- map["data"]
    }
    
    func mapping(map: ObjectMapper.Map) {
        message <- map["message"]
        status <- map["status"]
        data <- map["data"]
    }
    
}

class ServiceReviewModel: NSObject, Mappable {
    
    var message = ""
    var status = 0
    var data = [ServiceReviewDataObject]()
    
    override init() {
    }
    
    required init?(map: ObjectMapper.Map) {
        message <- map["message"]
        status <- map["status"]
        data <- map["data"]
    }
    
    func mapping(map: ObjectMapper.Map) {
        message <- map["message"]
        status <- map["status"]
        data <- map["data"]
    }
    
}

class ServiceReviewDataObject: NSObject, Mappable {
    
    var servicePlanId = ""
    var _id = ""
    var updatedAt = ""
    var userId = ReviewUserObject()
    var stars = 0
    var review_note = ""
    var createdAt = ""
    var __v = 0
    var already_review = false
    
    override init() {
    }
    
    required init?(map: ObjectMapper.Map) {
        servicePlanId <- map["servicePlanId"]
        _id <- map["_id"]
        updatedAt <- map["updatedAt"]
        userId <- map["userId"]
        stars <- map["stars"]
        review_note <- map["review_note"]
        createdAt <- map["createdAt"]
        __v <- map["__v"]
        already_review <- map["already_review"]
    }
    
    func mapping(map: ObjectMapper.Map) {
        servicePlanId <- map["servicePlanId"]
        _id <- map["_id"]
        updatedAt <- map["updatedAt"]
        userId <- map["userId"]
        stars <- map["stars"]
        review_note <- map["review_note"]
        createdAt <- map["createdAt"]
        __v <- map["__v"]
        already_review <- map["already_review"]
    }
    
}

class ReviewUserObject: NSObject, Mappable {
    
    var name = ""
    var image = ""
    var _id = ""
    
    override init() {
    }
    
    required init?(map: ObjectMapper.Map) {
        name <- map["name"]
        image <- map["image"]
        _id <- map["_id"]
    }
    
    func mapping(map: ObjectMapper.Map) {
        name <- map["name"]
        image <- map["image"]
        _id <- map["_id"]
    }
    
}
