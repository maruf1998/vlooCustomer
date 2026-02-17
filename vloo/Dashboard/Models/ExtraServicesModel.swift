//
//  ExtraServicesModel.swift
//  vloo
//
//  Created by Maroofff  on 10/04/25.
//

import Foundation
import ObjectMapper

class ExtraServicesModel: NSObject, Mappable {
    
    var message = ""
    var status = 0
    var data = [ExtraServiceDetailObject]()
    
    override init() {
    }
    
    required init?(map: ObjectMapper.Map) {
        message <- map["message"]
        status <- map["status"]
        data <- map["extras_list"]
    }
    
    func mapping(map: ObjectMapper.Map) {
        message <- map["message"]
        status <- map["status"]
        data <- map["extras_list"]
    }
    
}

class ExtraServiceDetailObject: NSObject, Mappable {
    
    var id = 0
    var image = ""
    var name = ""
    var price = 0
   
    override init() {
    }
    
    required init?(map: ObjectMapper.Map) {
        id <- map["id"]
        image <- map["image"]
        name <- map["name"]
        price <- map["price"]
    }
    
    func mapping(map: ObjectMapper.Map) {
        id <- map["id"]
        image <- map["image"]
        name <- map["name"]
        price <- map["price"]
    }
    
}
