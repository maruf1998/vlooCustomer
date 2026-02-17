//
//  MyCarListModel.swift
//  vloo
//
//  Created by Maroofff  on 10/04/25.
//

import Foundation
import ObjectMapper

class MyCarListModel: NSObject, Mappable {
    
    var message = ""
    var status = 0
    var data = [MyCarDetailObject]()
    
    override init() {
    }
    
    required init?(map: ObjectMapper.Map) {
        message <- map["message"]
        status <- map["status"]
        data <- map["car_list"]
    }
    
    func mapping(map: ObjectMapper.Map) {
        message <- map["message"]
        status <- map["status"]
        data <- map["car_list"]
    }
    
}

class MyCarDetailObject: NSObject, Mappable {
    
    var number_plate = ""
    var car_model = ""
    var id = 0
    var colour_code = ""
    var year = ""
    var car_brand = ""
 
    override init() {
    }
    
    required init?(map: ObjectMapper.Map) {
        number_plate <- map["number_plate"]
        car_model <- map["car_model"]
        id <- map["id"]
        colour_code <- map["colour_code"]
        year <- map["year"]
        car_brand <- map["car_brand"]
    }
    
    func mapping(map: ObjectMapper.Map) {
        number_plate <- map["number_plate"]
        car_model <- map["car_model"]
        id <- map["id"]
        colour_code <- map["colour_code"]
        year <- map["year"]
        car_brand <- map["car_brand"]
    }
    
}

