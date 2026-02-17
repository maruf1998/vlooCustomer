//
//  CheckoutModel.swift
//  vloo
//
//  Created by Maroofff   on 25/08/25.
//


import Foundation
import ObjectMapper

class CheckoutModel: NSObject, Mappable {
    
    var status = 0
    var checkoutUrl = ""
    var message = ""

    override init() {
    }
    
    required init?(map: ObjectMapper.Map) {
        status <- map["status"]
        checkoutUrl <- map["checkoutUrl"]
        message <- map["message"]
    }
    
    func mapping(map: ObjectMapper.Map) {
        status <- map["status"]
        checkoutUrl <- map["checkoutUrl"]
        message <- map["message"]
    }
    
}
