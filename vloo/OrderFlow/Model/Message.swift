//
//  Message.swift
//  vloo
//
//  Created by Maroofff   on 28/08/25.
//


import Foundation
import SwiftyJSON

class Message {
    var list : [MessageData] = [MessageData]()
    
    func update (_ data : JSON)
    {
        for (_,obj) in data
        {
            if obj != JSON.null {
                let temp : MessageData = MessageData()
                temp.update(obj)
                self.list.append(temp)
            }
        }
    }
}

class MessageData {
    
    var user_id = ""
    var user_name = ""
    var user_image = ""
    var last_chat_message = ""
    var last_chat_time = ""
    var last_chat_from_user_id = ""
    var total_message_count = ""
    var read_message_count = ""
    
    func update(_ data: JSON) {
        
         user_id = strFromJSON(data["user_id"])
         user_name = strFromJSON(data["user_name"])
         user_image = strFromJSON(data["user_image"])
         last_chat_message = strFromJSON(data["last_chat_message"])
         last_chat_time = strFromJSON(data["last_chat_time"])
         last_chat_from_user_id = strFromJSON(data["last_chat_from_user_id"])
         total_message_count = strFromJSON(data["total_message_count"])
         read_message_count = strFromJSON(data["read_message_count"])
    }
    
}

class Chat {
    var list : [ChatData] = [ChatData]()
    
    
    func update (_ data : JSON)
    {
        for (_,obj) in data
        {
            if obj != JSON.null {
                let temp : ChatData = ChatData()
                temp.update(obj)
                self.list.append(temp)
            }
        }
    }
}


class ChatData {
    
    var from_user_id : String = ""
    var message: String = ""
    var time: String = ""
    var message_type: String = ""
    var file_url: String = ""
    var order_details: String = ""
    
    //text, video, image
    func update(_ data: JSON) {
        
         from_user_id = strFromJSON(data["from_user_id"])
         message = strFromJSON(data["message"])
         time = strFromJSON(data["time"])
         message_type = strFromJSON(data["message_type"])
        file_url = strFromJSON(data["file_url"])
        order_details = strFromJSON(data["order_details"])
         if message_type == "" {
            message_type = MessageType.textType
         }
        
        print(data)
        
    }
}

struct MessageType
{
    static let  textType = "text"
    static let  fileType = "file"
    static let  orderType = "order"
}







class ProductMessage {
    var list : [ProductMessageData] = [ProductMessageData]()
    
    func update (_ data : JSON)
    {
        for (_,obj) in data
        {
            if obj != JSON.null {
                let temp : ProductMessageData = ProductMessageData()
                temp.update(obj)
                self.list.append(temp)
            }
        }
    }
}

class ProductMessageData {
    
    var item_type = ""
    var product_id = ""
    var product_image = ""
    var product_max_price = ""
    var product_min_price = ""
    var product_name = ""
    var product_user_id = ""
    var Currency = ""
    
    func update(_ data: JSON) {
        
        item_type = strFromJSON(data["item_type"])
        product_id = strFromJSON(data["product_id"])
        product_image = strFromJSON(data["product_image"])
        product_max_price = strFromJSON(data["product_max_price"])
        product_min_price = strFromJSON(data["product_min_price"])
        product_name = strFromJSON(data["product_name"])
        product_user_id = strFromJSON(data["product_user_id"])
        Currency = strFromJSON(data["Currency"])
    }
    
}


