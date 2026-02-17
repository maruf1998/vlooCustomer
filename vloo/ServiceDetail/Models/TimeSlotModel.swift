//
//  TimeSlotModel.swift
//  vloo
//
//  Created by Maroofff   on 18/08/25.
//



import Foundation
import ObjectMapper

class TimeSlotModel: NSObject, Mappable {
    
    var message = ""
    var status = 0
    var data = [TimeSlotObject]()
    var slot_disable_before = 0
    
    override init() {
    }
    
    required init?(map: ObjectMapper.Map) {
        message <- map["message"]
        status <- map["status"]
        data <- map["slot_list"]
        slot_disable_before <- map["slot_disable_before"]
    }
    
    func mapping(map: ObjectMapper.Map) {
        message <- map["message"]
        status <- map["status"]
        data <- map["slot_list"]
        slot_disable_before <- map["slot_disable_before"]
    }
    
}


class TimeSlotObject: NSObject, Mappable {
    
    var end_time = ""
    var status = ""
    var start_time = ""
    
    override init() {
    }
    
    required init?(map: ObjectMapper.Map) {
        end_time <- map["end_time"]
        status <- map["status"]
        start_time <- map["start_time"]
    }
    
    func mapping(map: ObjectMapper.Map) {
        end_time <- map["end_time"]
        status <- map["status"]
        start_time <- map["start_time"]
    }
    
}
