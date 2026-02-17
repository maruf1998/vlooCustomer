//
//  BookingModel.swift
//  vloo
//
//  Created by Maroofff   on 20/08/25.
//


import Foundation
import ObjectMapper

class BookingModel: NSObject, Mappable {
    
    var message = ""
    var status = 0
    var data = RequestListObject()
    
    override init() {
    }
    
    required init?(map: ObjectMapper.Map) {
        message <- map["message"]
        status <- map["status"]
        data <- map["request_data"]
    }
    
    func mapping(map: ObjectMapper.Map) {
        message <- map["message"]
        status <- map["status"]
        data <- map["request_data"]
    }
    
}
