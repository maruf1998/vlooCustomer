//
//  SubscriptionPlanListModel.swift
//  vloo
//
//  Created by Maroofff  on 11/04/25.
//

import Foundation
import ObjectMapper

class SubscriptionPlanListModel: NSObject, Mappable {
    
    var message = ""
    var status = 0
    var data = [BannerListObject]()
    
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
