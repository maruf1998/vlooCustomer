//
//  AddressModel.swift
//  vloo
//
//  Created by Maroofff   on 09/08/25.
//


import Foundation
import ObjectMapper

class AddressModel: NSObject, Mappable {
    
    var message = ""
    var status = 0
    var data = [AddressObject]()
    
    override init() {
    }
    
    required init?(map: ObjectMapper.Map) {
        message <- map["message"]
        status <- map["status"]
        data <- map["address_list"]
    }
    
    func mapping(map: ObjectMapper.Map) {
        message <- map["message"]
        status <- map["status"]
        data <- map["address_list"]
    }
    
}


class AddressObject: NSObject, Mappable {
    
    var long = ""
    var address = ""
    var state = ""
    var city = ""
    var is_active = ""
    var place_type = ""
    var lat = ""
    var house_no = ""
    var place_id = ""
    var id = 0
    
    override init() {
    }
    
    required init?(map: ObjectMapper.Map) {
        long <- map["long"]
        address <- map["address"]
        city <- map["city"]
        state <- map["state"]
        is_active <- map["is_active"]
        place_type <- map["place_type"]
        lat <- map["lat"]
        house_no <- map["house_no"]
        place_id <- map["place_id"]
        id <- map["id"]
    }
    
    func mapping(map: ObjectMapper.Map) {
        long <- map["long"]
        address <- map["address"]
        city <- map["city"]
        state <- map["state"]
        is_active <- map["is_active"]
        place_type <- map["place_type"]
        lat <- map["lat"]
        house_no <- map["house_no"]
        place_id <- map["place_id"]
        id <- map["id"]
    }
    
}
