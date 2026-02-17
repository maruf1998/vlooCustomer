//
//  HomeScreenModel.swift
//  vloo
//
//  Created by Maroofff  on 10/04/25.
//

import Foundation
import ObjectMapper

class HomeScreenModel: NSObject, Mappable {
    
    var message = ""
    var request_list = [RequestListObject]()
    var services_list = [ServiceListObject]()
    var banner_list = [BannerListObject]()
    var notification_count = 0
    var status = 0
    
    override init() {
    }
    
    required init?(map: ObjectMapper.Map) {
        message <- map["message"]
        request_list <- map["request_list"]
        services_list <- map["services_list"]
        banner_list <- map["banner_list"]
        notification_count <- map["notification_count"]
        status <- map["status"]
    }
    
    func mapping(map: ObjectMapper.Map) {
        message <- map["message"]
        request_list <- map["request_list"]
        services_list <- map["services_list"]
        banner_list <- map["banner_list"]
        notification_count <- map["notification_count"]
        status <- map["status"]
    }
    
}


class BannerListObject: NSObject, Mappable {
    
    var id = 0
    var banner_image = ""
    
    override init() {
    }
    
    required init?(map: ObjectMapper.Map) {
        id <- map["id"]
        banner_image <- map["banner_image"]
    }
    
    func mapping(map: ObjectMapper.Map) {
        id <- map["id"]
        banner_image <- map["banner_image"]
    }
}


class ServiceListObject: NSObject, Mappable {
    
    var service_price = 0
    var service_image = ""
    var id = 0
    var service_description = ""
    var service_name = ""
    var store_avaibility = [StoreAvaibilityObject]()
    
    override init() {
    }
    
    required init?(map: ObjectMapper.Map) {
        service_price <- map["service_price"]
        service_image <- map["service_image"]
        id <- map["id"]
        service_description <- map["service_description"]
        service_name <- map["service_name"]
        store_avaibility <- map["store_avaibility"]
    }
    
    func mapping(map: ObjectMapper.Map) {
        service_price <- map["service_price"]
        service_image <- map["service_image"]
        id <- map["id"]
        service_description <- map["service_description"]
        service_name <- map["service_name"]
        store_avaibility <- map["store_avaibility"]
    }
}


class StoreAvaibilityObject: NSObject, Mappable {
    
    var close_time = ""
    var day = ""
    var open_time = ""
    
    override init() {
    }
    
    required init?(map: ObjectMapper.Map) {
        close_time <- map["close_time"]
        day <- map["day"]
        open_time <- map["open_time"]
    }
    
    func mapping(map: ObjectMapper.Map) {
        close_time <- map["close_time"]
        day <- map["day"]
        open_time <- map["open_time"]
    }
}


class RequestListObject: NSObject, Mappable {
    
    var address_long = ""
    var service_description = ""
    var house_no = ""
    var place_type = ""
    var car_year = ""
    var service_end_time = ""
    var car_model = ""
    var service_name = ""
    var user_address = ""
    var id = 0
    var car_colour_code = ""
    var service_image = ""
    var is_completed = false
    var service_date = ""
    var car_brand = ""
    var car_number_plate = ""
    var service_day = ""
    var place_id = ""
    var state = ""
    var city = ""
    var service_start_time = ""
    var service_price = 0
    var status = ""
    var address_lat = ""
    var order_id = ""
    var is_provider_completed = false
    var is_user_completed = false
    var user_data = UserDataObject()
    var service_stage = ServiceObject()
    var completed_data = CompleteDataObject()
    var isDetailShow = false
    var review_data = ReviewObject()
    
    override init() {
    }
    
    required init?(map: ObjectMapper.Map) {
        address_long <- map["address_long"]
        service_description <- map["service_description"]
        house_no <- map["house_no"]
        place_type <- map["place_type"]
        car_year <- map["car_year"]
        service_end_time <- map["service_end_time"]
        car_model <- map["car_model"]
        service_name <- map["service_name"]
        user_address <- map["user_address"]
        id <- map["id"]
        car_colour_code <- map["car_colour_code"]
        service_image <- map["service_image"]
        is_completed <- map["is_completed"]
        service_date <- map["service_date"]
        car_brand <- map["car_brand"]
        car_number_plate <- map["car_number_plate"]
        service_day <- map["service_day"]
        place_id <- map["place_id"]
        state <- map["state"]
        city <- map["city"]
        service_start_time <- map["service_start_time"]
        service_price <- map["service_price"]
        status <- map["status"]
        address_lat <- map["address_lat"]
        order_id <- map["order_id"]
        completed_data <- map["completed_data"]
        is_provider_completed <- map["is_provider_completed"]
        is_user_completed <- map["is_user_completed"]
        user_data <- map["user_data"]
        service_stage <- map["service_stage"]
        completed_data <- map["completed_data"]
        review_data <- map["review_data"]
    }
    
    func mapping(map: ObjectMapper.Map) {
        address_long <- map["address_long"]
        service_description <- map["service_description"]
        house_no <- map["house_no"]
        place_type <- map["place_type"]
        car_year <- map["car_year"]
        service_end_time <- map["service_end_time"]
        car_model <- map["car_model"]
        service_name <- map["service_name"]
        user_address <- map["user_address"]
        id <- map["id"]
        car_colour_code <- map["car_colour_code"]
        service_image <- map["service_image"]
        is_completed <- map["is_completed"]
        service_date <- map["service_date"]
        car_brand <- map["car_brand"]
        car_number_plate <- map["car_number_plate"]
        service_day <- map["service_day"]
        place_id <- map["place_id"]
        state <- map["state"]
        city <- map["city"]
        service_start_time <- map["service_start_time"]
        service_price <- map["service_price"]
        status <- map["status"]
        address_lat <- map["address_lat"]
        order_id <- map["order_id"]
        completed_data <- map["completed_data"]
        is_provider_completed <- map["is_provider_completed"]
        is_user_completed <- map["is_user_completed"]
        user_data <- map["user_data"]
        service_stage <- map["service_stage"]
        completed_data <- map["completed_data"]
        review_data <- map["review_data"]
    }
}


class CompletedDataObject : NSObject, Mappable {
    
    var before_image_one = ""
    var after_image_one = ""
    var before_image_two = ""
    var id = 0
    var after_image_two = ""
    
    override init() {
    }
    
    required init?(map: ObjectMapper.Map) {
        before_image_one <- map["before_image_one"]
        after_image_one <- map["after_image_one"]
        before_image_two <- map["before_image_two"]
        id <- map["id"]
        after_image_two <- map["after_image_two"]
    }
    
    func mapping(map: ObjectMapper.Map) {
        before_image_one <- map["before_image_one"]
        after_image_one <- map["after_image_one"]
        before_image_two <- map["before_image_two"]
        id <- map["id"]
        after_image_two <- map["after_image_two"]
    }
}


class UserDataObject: NSObject, Mappable {
    
    var image = ""
    var id = 0
    var name = ""
    var mobile = ""
    var countryCode = ""
    
    override init() {
    }
    
    required init?(map: ObjectMapper.Map) {
        image <- map["image"]
        id <- map["id"]
        name <- map["name"]
        mobile <- map["mobile"]
        countryCode <- map["countryCode"]
    }
    
    func mapping(map: ObjectMapper.Map) {
        image <- map["image"]
        id <- map["id"]
        name <- map["name"]
        mobile <- map["mobile"]
        countryCode <- map["countryCode"]
    }
    
}


class ServiceObject: NSObject, Mappable {
    
    var start_service_time = ""
    var is_service_completed = false
    var is_service_accepted = false
    var service_completed_time = ""
    var is_service_start = false
    var service_accepted_time = ""
    
    override init() {
    }
    
    required init?(map: ObjectMapper.Map) {
        start_service_time <- map["start_service_time"]
        is_service_completed <- map["is_service_completed"]
        is_service_accepted <- map["is_service_accepted"]
        service_completed_time <- map["service_completed_time"]
        is_service_start <- map["is_service_start"]
        service_accepted_time <- map["service_accepted_time"]
    }
    
    func mapping(map: ObjectMapper.Map) {
        start_service_time <- map["start_service_time"]
        is_service_completed <- map["is_service_completed"]
        is_service_accepted <- map["is_service_accepted"]
        service_completed_time <- map["service_completed_time"]
        is_service_start <- map["is_service_start"]
        service_accepted_time <- map["service_accepted_time"]
    }
    
}


class CompleteDataObject: NSObject, Mappable {
    
    var before_image_two = ""
    var before_image_one = ""
    var id = 0
    var after_image_two = ""
    var after_image_one = ""
    
    override init() {
    }
    
    required init?(map: ObjectMapper.Map) {
        before_image_two <- map["before_image_two"]
        before_image_one <- map["before_image_one"]
        id <- map["id"]
        after_image_two <- map["after_image_two"]
        after_image_one <- map["after_image_one"]
    }
    
    func mapping(map: ObjectMapper.Map) {
        before_image_two <- map["before_image_two"]
        before_image_one <- map["before_image_one"]
        id <- map["id"]
        after_image_two <- map["after_image_two"]
        after_image_one <- map["after_image_one"]
    }
    
}
