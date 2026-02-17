//
//  InboxVC.swift
//  vloo
//
//  Created by Maroofff   on 23/08/25.
//

import UIKit
import ObjectMapper

class InboxVC: UIViewController {

    @IBOutlet weak var chatTablelist: UITableView!
    @IBOutlet weak var lblNoData: UILabel!
    
    var InboxModuleModel : InboxModel = InboxModel()
    
    override func viewDidLoad() {
        super.viewDidLoad()

        ApiGetInbox()
    }
    

    @IBAction func btnBackClk(_ sender: UIButton) {
        self.popVC()
    }
    
    
    //MARK: SUPPORT INBOX API
    func ApiGetInbox() {
        AFWrapper.requestGETURLWithHeader(CONSTANT.URLS.SUPPORT_INBOX_API, params: nil, headers: ["Authorization":UserDefaults.standard.string(forKey: CONSTANT.USERDEFAULTS.token)! ], success: { [self] json in
            print(json)
            self.InboxModuleModel = Mapper<InboxModel>().map(JSONObject: json.rawValue)!
            if self.InboxModuleModel.status == 1 {
                self.lblNoData.isHidden = self.InboxModuleModel.chat_list.count != 0
                self.chatTablelist.reloadData()
                self.scrollToBottom()
            } else {
                self.view.makeToast(self.InboxModuleModel.message)
            }
                
        }, failure: { error in
            self.view.makeToast(error.localizedDescription)
        })
    }
    
    func scrollToBottom(){
        DispatchQueue.main.async {
            if self.InboxModuleModel.chat_list.count > 2{
                let indexPath = IndexPath(row: self.InboxModuleModel.chat_list.count-1, section: 0)
                self.chatTablelist.scrollToRow(at: indexPath, at: .bottom, animated: true)
            }
        }
    }

}


extension InboxVC: UITableViewDelegate, UITableViewDataSource {
    
    func numberOfSections(in tableView: UITableView) -> Int {
        return 1
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return self.InboxModuleModel.chat_list.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        if self.InboxModuleModel.chat_list[indexPath.row].message_by == "User"
        {
            let cell : ChatTableViewCell = tableView.dequeueReusableCell(withIdentifier: "cell2") as! ChatTableViewCell
            cell.selectionStyle = .none
            cell.lblMessage.text = self.InboxModuleModel.chat_list[indexPath.row].Description
            cell.RequestID.text = "Request ID :".localized +  " \(self.InboxModuleModel.chat_list[indexPath.row].request_id)"
            
            // 1. Parse the GMT date string
            let inputFormatter = DateFormatter()
            inputFormatter.dateFormat = "E, dd MMM yyyy HH:mm:ss zzz"
            inputFormatter.locale = Locale(identifier: "en_US_POSIX")
            inputFormatter.timeZone = TimeZone(abbreviation: "GMT")

            if let date = inputFormatter.date(from: self.InboxModuleModel.chat_list[indexPath.row].created_time) {
                
                // 2. Convert to local time and format
                let outputFormatter = DateFormatter()
                outputFormatter.dateFormat = "dd MMM yyyy, EEEE h:mm a"
                outputFormatter.locale = Locale.current
                outputFormatter.timeZone = TimeZone.current
                
                let localDateString = outputFormatter.string(from: date)
                print(localDateString) // 👉 "22 Aug 2025, Friday 5:29 PM"
                cell.lblTime.text = localDateString
            }
            
            return cell
        }
        else
        {
            let cell : ChatTableViewCell = tableView.dequeueReusableCell(withIdentifier: "cell1") as! ChatTableViewCell
            cell.selectionStyle = .none
            cell.lblMessage.text = self.InboxModuleModel.chat_list[indexPath.row].Description
            
            // 1. Parse the GMT date string
            let inputFormatter = DateFormatter()
            inputFormatter.dateFormat = "E, dd MMM yyyy HH:mm:ss zzz"
            inputFormatter.locale = Locale(identifier: "en_US_POSIX")
            inputFormatter.timeZone = TimeZone(abbreviation: "GMT")

            if let date = inputFormatter.date(from: self.InboxModuleModel.chat_list[indexPath.row].created_time) {
                
                // 2. Convert to local time and format
                let outputFormatter = DateFormatter()
                outputFormatter.dateFormat = "dd MMM yyyy, EEEE h:mm a"
                outputFormatter.locale = Locale.current
                outputFormatter.timeZone = TimeZone.current
                
                let localDateString = outputFormatter.string(from: date)
                print(localDateString) // 👉 "22 Aug 2025, Friday 5:29 PM"
                cell.lblTime.text = localDateString
            }
            
            return cell
        }
    }

    
}



class ChatTableViewCell: UITableViewCell {
    
    @IBOutlet weak var imgChatProfile: UIImageView!
    @IBOutlet weak var lblTime: UILabel!
    @IBOutlet weak var lblMessage: UILabel!
    
    @IBOutlet weak var imgPDF: UIImageView!
    @IBOutlet weak var lblPdfSize: UILabel!
    
    @IBOutlet weak var RequestID: UILabel!
    
    override func prepareForReuse() {
        super.prepareForReuse()
        // Reset the cell when it is reused
    }
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
        // Configure the view for the selected state
    }
    
}

