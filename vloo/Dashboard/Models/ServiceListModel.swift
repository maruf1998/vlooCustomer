//
//  ServiceListModel.swift
//  vloo
//
//  Created by Maroofff  on 10/04/25.
//

import Foundation
import ObjectMapper

class ServiceListModel: NSObject, Mappable {
    
    var status = 0
    var message = ""
    var data = [BannerListObject]()
    
    override init() {
    }
    
    required init?(map: ObjectMapper.Map) {
        status <- map["status"]
        message <- map["message"]
        data <- map["data"]
    }
    
    func mapping(map: ObjectMapper.Map) {
        status <- map["status"]
        message <- map["message"]
        data <- map["data"]
    }
    
}
