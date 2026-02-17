//
//  MasterDataModel.swift
//  vloo
//
//  Created by Maroofff   on 14/08/25.
//


import Foundation
import ObjectMapper

class MasterDataModel: NSObject, Mappable {
    
    var message = ""
    var status = 0
    var car_list = [CarBrandObject]()
    var faq_list = [FAQObject]()
    var privacy_data = PrivacyObject()
    var about_us_data = PrivacyObject()
    
    override init() {
    }
    
    required init?(map: ObjectMapper.Map) {
        message <- map["message"]
        status <- map["status"]
        car_list <- map["car_list"]
        faq_list <- map["faq_list"]
        privacy_data <- map["privacy_data"]
        about_us_data <- map["about_us_data"]
    }
    
    func mapping(map: ObjectMapper.Map) {
        message <- map["message"]
        status <- map["status"]
        car_list <- map["car_list"]
        faq_list <- map["faq_list"]
        privacy_data <- map["privacy_data"]
        about_us_data <- map["about_us_data"]
    }
    
}


class CarBrandObject: NSObject, Mappable {
    
    var id = 0
    var name = ""
    var car_models = [CarModelObject]()
    
    override init() {
    }
    
    required init?(map: ObjectMapper.Map) {
        id <- map["id"]
        name <- map["name"]
        car_models <- map["car_models"]
    }
    
    func mapping(map: ObjectMapper.Map) {
        id <- map["id"]
        name <- map["name"]
        car_models <- map["car_models"]
    }
    
}


class CarModelObject: NSObject, Mappable {
    
    var id = 0
    var year = ""
    var model = ""
    
    override init() {
    }
    
    required init?(map: ObjectMapper.Map) {
        id <- map["id"]
        year <- map["year"]
        model <- map["model"]
    }
    
    func mapping(map: ObjectMapper.Map) {
        id <- map["id"]
        year <- map["year"]
        model <- map["model"]
    }
    
}


class FAQObject: NSObject, Mappable {
    
    var id = 0
    var answer = ""
    var question = ""
    var selected = false
    
    override init() {
    }
    
    required init?(map: ObjectMapper.Map) {
        id <- map["id"]
        answer <- map["answer"]
        question <- map["question"]
    }
    
    func mapping(map: ObjectMapper.Map) {
        id <- map["id"]
        answer <- map["answer"]
        question <- map["question"]
    }
    
}

class PrivacyObject: NSObject, Mappable {

    var content = ""
    
    override init() {
    }
    
    required init?(map: ObjectMapper.Map) {
        content <- map["content"]
    }
    
    func mapping(map: ObjectMapper.Map) {
        content <- map["content"]
    }
    
}

