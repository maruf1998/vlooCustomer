//
//  AddCarModule.swift
//  vloo
//
//  Created by Maroofff   on 20/08/25.
//


import Foundation
import ObjectMapper

class AddCarModule: NSObject, Mappable {
    
    var message = ""
    var status = 0
    var data = MyCarDetailObject()
    
    override init() {
    }
    
    required init?(map: ObjectMapper.Map) {
        message <- map["message"]
        status <- map["status"]
        data <- map["car_data"]
    }
    
    func mapping(map: ObjectMapper.Map) {
        message <- map["message"]
        status <- map["status"]
        data <- map["car_data"]
    }
    
}
