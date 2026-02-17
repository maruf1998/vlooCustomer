//
//  SuccessModel.swift
//  vloo
//
//  Created by Maroofff   on 04/08/25.
//


import Foundation
import ObjectMapper

class SuccessModel: NSObject, Mappable {
    
    var message = ""
    var status = 0
    var data = ""
    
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
