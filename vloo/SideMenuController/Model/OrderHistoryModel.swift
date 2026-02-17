//
//  OrderHistoryModel.swift
//  vloo
//
//  Created by Maroofff   on 21/08/25.
//


import Foundation
import ObjectMapper

class OrderHistoryModel: NSObject, Mappable {
    
    var is_online = false
    var message = ""
    var status = 0
    var request_list = [RequestListObject]()
    var notification_count = 0
    
    override init() {
    }
    
    required init?(map: ObjectMapper.Map) {
        is_online <- map["is_online"]
        message <- map["message"]
        status <- map["status"]
        request_list <- map["request_list"]
        notification_count <- map["notification_count"]
    }
    
    func mapping(map: ObjectMapper.Map) {
        is_online <- map["is_online"]
        message <- map["message"]
        status <- map["status"]
        request_list <- map["request_list"]
        notification_count <- map["notification_count"]
    }
    
}


class RequestObject: NSObject, Mappable {
    
    var state = ""
    var accepted_time = ""
    var city = ""
    var extras_list = [ExtraObject]()
    var service_price = 0
    var status = ""
    var service_image = ""
    var car_brand = ""
    var address_long = ""
    var is_completed = false
    var place_id = ""
    var address_lat = ""
    var house_no = ""
    var service_start_time = ""
    var order_id = ""
    var service_description = ""
    var is_review = false
    var car_year = ""
    var service_end_time = ""
    var car_number_plate = ""
    var service_date = ""
    var service_day = ""
    var user_address = ""
    var place_type = ""
    var car_model = ""
    var service_name = ""
    var id = 0
    var car_colour_code = ""
    var isDetailShow = false
    var user_image = ""
    var username = ""
    var is_provider_completed = false
    var user_data = UserDataObject()
    var service_stage = ServiceObject()
    var completed_data = CompleteDataObject()
    
    override init() {
    }
    
    required init?(map: ObjectMapper.Map) {
        state <- map["state"]
        accepted_time <- map["accepted_time"]
        city <- map["city"]
        extras_list <- map["extras_list"]
        service_price <- map["service_price"]
        status <- map["status"]
        service_image <- map["service_image"]
        car_brand <- map["car_brand"]
        address_long <- map["address_long"]
        is_completed <- map["is_completed"]
        place_id <- map["place_id"]
        address_lat <- map["address_lat"]
        house_no <- map["house_no"]
        service_start_time <- map["service_start_time"]
        order_id <- map["order_id"]
        service_description <- map["service_description"]
        is_review <- map["is_review"]
        car_year <- map["car_year"]
        service_end_time <- map["service_end_time"]
        car_number_plate <- map["car_number_plate"]
        service_date <- map["service_date"]
        service_day <- map["service_day"]
        user_address <- map["user_address"]
        place_type <- map["place_type"]
        car_model <- map["car_model"]
        service_name <- map["service_name"]
        id <- map["id"]
        car_colour_code <- map["car_colour_code"]
        user_image <- map["user_image"]
        username <- map["username"]
        is_provider_completed <- map["is_provider_completed"]
        user_data <- map["user_data"]
        service_stage <- map["service_stage"]
        completed_data <- map["completed_data"]
    }
    
    func mapping(map: ObjectMapper.Map) {
        state <- map["state"]
        accepted_time <- map["accepted_time"]
        city <- map["city"]
        extras_list <- map["extras_list"]
        service_price <- map["service_price"]
        status <- map["status"]
        service_image <- map["service_image"]
        car_brand <- map["car_brand"]
        address_long <- map["address_long"]
        is_completed <- map["is_completed"]
        place_id <- map["place_id"]
        address_lat <- map["address_lat"]
        house_no <- map["house_no"]
        service_start_time <- map["service_start_time"]
        order_id <- map["order_id"]
        service_description <- map["service_description"]
        is_review <- map["is_review"]
        car_year <- map["car_year"]
        service_end_time <- map["service_end_time"]
        car_number_plate <- map["car_number_plate"]
        service_date <- map["service_date"]
        service_day <- map["service_day"]
        user_address <- map["user_address"]
        place_type <- map["place_type"]
        car_model <- map["car_model"]
        service_name <- map["service_name"]
        id <- map["id"]
        car_colour_code <- map["car_colour_code"]
        user_image <- map["user_image"]
        username <- map["username"]
        is_provider_completed <- map["is_provider_completed"]
        user_data <- map["user_data"]
        service_stage <- map["service_stage"]
        completed_data <- map["completed_data"]
    }
}


class ExtraObject: NSObject, Mappable {
    
    var image = ""
    var id = 0
    var name = ""
    var price = ""
    
    override init() {
    }
    
    required init?(map: ObjectMapper.Map) {
        image <- map["image"]
        id <- map["id"]
        name <- map["name"]
        price <- map["price"]
    }
    
    func mapping(map: ObjectMapper.Map) {
        image <- map["image"]
        id <- map["id"]
        name <- map["name"]
        price <- map["price"]
    }
    
}
