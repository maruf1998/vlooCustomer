//
//  ChatVC.swift
//  vloo
//
//  Created by Maroofff   on 28/08/25.
//

import UIKit
import FirebaseDatabase
import ObjectMapper
import SwiftyJSON

var activeChatUserId = ""

class ChatVC: UIViewController {
  
    @IBOutlet weak var lblTitle: UILabel!
    @IBOutlet weak var chatTablelist: UITableView!
    @IBOutlet var txtMessage: UITextField!
    @IBOutlet var topSpaceConstant: NSLayoutConstraint!
        
    @IBOutlet weak var btnSend: UIButton!
    
    
    var to_user_id = ""
    var to_user_name = ""
    var to_user_image = ""
    var to_user_firebase_token = ""
    var isFromMemberList: Bool = false
    var total_message_count = ""
    
    var chat = Chat()
    
    var ref: DatabaseReference!
    var chatRef: DatabaseReference!
    var tokenRef: DatabaseReference!
    
    var OrderDetails = RequestListObject()
    
    
    override func viewDidLoad() {
        super.viewDidLoad()

        self.txtMessage.delegate = self
        topSpaceConstant.constant = 0
        self.lblTitle.text = self.OrderDetails.user_data.name
        
        if to_user_id == "" {
            to_user_id = "0"
        }
        
        ref = Database.database().reference()
        activeChatUserId = self.to_user_id
    }
    
    override func viewWillAppear(_ animated: Bool)
    {
        super.viewWillAppear(animated)
        self.setChatListObjerver()
        
        if RegisterModule.data.active_language == "ar"{
            self.btnSend.setImage(UIImage(named: "Send_1"), for: .normal)
        }else{
            self.btnSend.setImage(UIImage(named: "Send"), for: .normal)
        }
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        
        if self.chatRef != nil {
            self.chatRef.removeAllObservers()
            self.tokenRef.removeAllObservers()
        }
        activeChatUserId = ""
    }
    

    @IBAction func btnBackClk(_ sender: UIButton) {
        self.popVC()
    }
    
    @IBAction func btnSend(_ sender: UIButton) {
        self.txtMessage.text = Utilities.trim( self.txtMessage.text!)
        
        if self.txtMessage.text == ""{
            self.view.makeToast("Please enter message.")
        }
        else{
            self.view.endEditing(true)
            self.sendMessage(message: self.txtMessage.text!, OrderDetails: "")
            self.txtMessage.text?.removeAll()
        }
    }
    
    func scrollToBottom(){
        DispatchQueue.main.async {
            if self.chat.list.count > 2{
                let indexPath = IndexPath(row: self.chat.list.count-1, section: 0)
                self.chatTablelist.scrollToRow(at: indexPath, at: .bottom, animated: true)
            }
        }
    }
    
    
}


extension ChatVC: UITableViewDelegate, UITableViewDataSource {
    
    func numberOfSections(in tableView: UITableView) -> Int {
        return 1
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return self.chat.list.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        let temp = self.chat.list[indexPath.row]
        
        if temp.from_user_id == "\(RegisterModule.data._id)"
        {
            let cell : ChatTableViewCell = tableView.dequeueReusableCell(withIdentifier: "cell2") as! ChatTableViewCell
            cell.selectionStyle = .none
            cell.lblMessage.text = temp.message
            cell.lblTime.text = Utilities.customeDateTimeFormatterForMessage(doubleFromStr(temp.time),isChat: true)
            cell.imgChatProfile.kf.indicatorType = .activity
            cell.imgChatProfile.kf.setImage(with: URL(string: RegisterModule.data.image), placeholder: UIImage(named: "profile-picture"))
            
            return cell
        }
        else
        {
            let cell : ChatTableViewCell = tableView.dequeueReusableCell(withIdentifier: "cell1") as! ChatTableViewCell
            cell.selectionStyle = .none
            cell.imgChatProfile.kf.indicatorType = .activity
            cell.imgChatProfile.kf.setImage(with: URL(string: self.OrderDetails.user_data.image), placeholder: UIImage(named: "profile-picture"))
            cell.lblMessage.text = temp.message
            cell.lblTime.text = Utilities.customeDateTimeFormatterForMessage(doubleFromStr(temp.time),isChat: true)
            
            return cell
        }
    }

    
}


extension ChatVC {
    
    //MARK: Send Message...
    func sendMessage(message: String, messageType: String = MessageType.textType, file_url: String = "",OrderDetails:String)
    {
        let time = Int(Date().timeIntervalSince1970 * 1000).description
        let chatKey = "\(self.OrderDetails.id)"
                
        let obj1 : [String:Any] =   ["user_id":  self.to_user_id,
                                     "user_name":self.to_user_name,
                                     "user_image":self.to_user_image,
                                     "last_chat_message": (messageType == MessageType.textType) ? message : "",
                                     "last_chat_time": doubleFromStr(time),
                                     "last_chat_from_user_id": "\(RegisterModule.data._id)"
        ]
        
        let obj2 : [String:Any] =    ["user_id":"\(RegisterModule.data._id)",
                                      "user_name":RegisterModule.data.name,
                                      "user_image":RegisterModule.data.image,
                                      "last_chat_message": (messageType == MessageType.textType) ? message : "",
                                      "last_chat_time":doubleFromStr(time),
                                      "last_chat_from_user_id": "\(RegisterModule.data._id)"
        ]
        
        let messageObj : [String:Any] =  ["message":message,
                                          "from_user_id":"\(RegisterModule.data._id)",
                                          "time":doubleFromStr(time),
                                          "message_type": messageType,
                                          "file_url": file_url,
                                          "order_details":OrderDetails
        ]
        
        print(obj1, obj2, messageObj)
        self.ref.child("chatlist").child("\(RegisterModule.data._id)").child(to_user_id).updateChildValues(obj1)
        self.ref.child("chatlist").child(to_user_id).child("\(RegisterModule.data._id)").updateChildValues(obj2)
        guard let key = self.ref.child("chat").child(chatKey).childByAutoId().key else { return }
        self.ref.child("chat").child(chatKey).child(key).setValue(messageObj)
       // self.sendPushNotification(to: to_user_firebase_token, title: to_user_name, body: message)
        
    }
    
    
    
    //MARK: Send Message...
    func setChatListObjerver() {
        
        var chatKey = "\(self.OrderDetails.id)"
       
        self.chatRef = self.ref.child("chat").child(chatKey)
        
        self.chatRef.observe(.value, with: { (snapshot) in
            
            if snapshot.value != nil {
                let json = JSON(snapshot.value!)
                self.chat.list = []
                self.chat.update(json)
                self.chat.list.sort(by: {obj1,obj2 in
                    return doubleFromStr(obj1.time) > doubleFromStr(obj2.time)
                })
                self.chat.list.reverse()
                self.chatTablelist.reloadData()
                
                if  self.chat.list.count > 0 {
                    self.setMessageCount(self.chat.list.count.description)
                }
                
            }
        })
        
        self.tokenRef = self.ref.child("firebase_token").child(to_user_id)
        
        self.tokenRef.observe(.value, with: { (snapshot) in
            if snapshot.value != nil {
                let json = JSON(snapshot.value!)
                self.to_user_firebase_token = strFromJSON(json["token"])
            }
        })
    }
    
    
    
    //MARK: Set Message Count...
    func setMessageCount(_ count: String) {
        
        let countObj : [String:Any] = ["total_message_count": intFromStr(count),
                                       "read_message_count": intFromStr(count)]
        let countObj2 : [String:Any] = ["total_message_count":intFromStr(count)]
        self.ref.child("chatlist").child("\(RegisterModule.data._id)").child(to_user_id).updateChildValues(countObj)
        self.ref.child("chatlist").child(to_user_id).child("\(RegisterModule.data._id)").updateChildValues(countObj2)
    }

    
    
    //MARK: Send Push Notification...
    func sendPushNotification(to token: String, title: String, body: String) {
        
        if (token == "" || title == "" || body == "") {
            return
        }
        let urlString = "https://fcm.googleapis.com/fcm/send"
        let url = NSURL(string: urlString)!
        let paramString: [String : Any] = ["to" : token,
                                           "notification" : ["title" : title, "body" : body, "sound" : "audio.mp3"],
                                           "data" : ["notification_type" : "new_message","from_user_id": RegisterModule.data._id]
        ]
        let request = NSMutableURLRequest(url: url as URL)
        request.httpMethod = "POST"
        request.httpBody = try? JSONSerialization.data(withJSONObject:paramString, options: [.prettyPrinted])
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        request.setValue("key=AAAAcHfexDE:APA91bF-kV0g5ud-nZNUw-q8BlrCk22lTAkj2rUQeMkLlPt722o8zLRVn7Q7O3yjOAx2V2fpaTbW4rsAVC5kzU_6zMbG_4EvNBnttdW16wynoo0rpwrnH9-TxtX3dwSHChJwOqKmHlXK", forHTTPHeaderField: "Authorization")
        let task =  URLSession.shared.dataTask(with: request as URLRequest)  { (data, response, error) in
            do {
                if let jsonData = data {
                    if let jsonDataDict  = try JSONSerialization.jsonObject(with: jsonData, options: JSONSerialization.ReadingOptions.allowFragments) as? [String: AnyObject] {
                        NSLog("Received data:\n\(jsonDataDict))")
                        print("Received data: ",jsonDataDict)
                    }
                }
            } catch let err as NSError {
                print(err.debugDescription)
            }
        }
        task.resume()
    }
    
}


extension ChatVC : UITextFieldDelegate {
    
    func textFieldDidEndEditing(_ textField: UITextField) {
        topSpaceConstant.constant = 0
    }
    
    func textFieldDidBeginEditing(_ textField: UITextField) {
        if UIDevice.current.hasNotch {
            topSpaceConstant.constant = 355
        }else{
            topSpaceConstant.constant = 270
        }
       
        self.chatTablelist.reloadData()
        scrollToBottom()
    }
    
    func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange, replacementString string: String) -> Bool {
        if UIDevice.current.hasNotch {
            topSpaceConstant.constant = 355
        }else{
            topSpaceConstant.constant = 270
        }
       
        return true
    }
   
}


