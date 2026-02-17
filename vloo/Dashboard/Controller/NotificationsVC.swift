//
//  NotificationsVC.swift
//  vloo
//
//  Created by Maroofff  on 09/12/24.
//

import UIKit
import ObjectMapper
import SwiftyJSON
import SVProgressHUD

class NotificationsVC: UIViewController {
    
    @IBOutlet weak var tblNotifications: UITableView!
    @IBOutlet weak var lblNoData: UILabel!
    
    var NotificationModuleModel : NotificationModel = NotificationModel()
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        self.APINotificationsList()
    }
    
    
    @IBAction func btnBackClk(_ sender: UIButton) {
        self.popVC()
    }
    
    
    func APINotificationsList() {
        AFWrapper.requestGETURLWithHeader(CONSTANT.URLS.NOTIFICATIONS_API, params: nil, headers: ["Content-Type" : "application/json" , "Authorization":UserDefaults.standard.string(forKey: CONSTANT.USERDEFAULTS.token)!], success: { [self] json in
            print(json)
            self.NotificationModuleModel = Mapper<NotificationModel>().map(JSONObject: json.rawValue)!
            if self.NotificationModuleModel.status == 1 {
                self.lblNoData.isHidden = self.NotificationModuleModel.notification_list.count != 0
                tblNotifications.reloadData()
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.3, execute: {
                    self.tblNotifications.reloadData()
                })
            } else {
                self.view.makeToast(self.NotificationModuleModel.message)
            }
        }, failure: { error in
            self.view.makeToast(error.localizedDescription)
        })
    }
    
}

extension NotificationsVC: UITableViewDelegate, UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return 1
    }
    
    func numberOfSections(in tableView: UITableView) -> Int {
        return self.NotificationModuleModel.notification_list.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "NotificationsCell", for: indexPath) as! NotificationsCell
        cell.lblDate.text = formattedDateLabel(from: self.NotificationModuleModel.notification_list[indexPath.section].date)
        cell.Notifications = self.NotificationModuleModel.notification_list[indexPath.section].list
        cell.notificationTableView.delegate = cell
        cell.notificationTableView.dataSource = cell
        cell.notificationTableView.tag = indexPath.section
        cell.notificationTableView.reloadData()
        cell.viewNotificationsHeightCnst.constant = cell.notificationTableView.contentSize.height + 14
        return cell
    }
    
    func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
        return 10
    }
    
    func tableView(_ tableView: UITableView, viewForHeaderInSection section: Int) -> UIView? {
        let view = UIView()
        view.backgroundColor = .clear
        return view
    }
    
    func formattedDateLabel(from dateString: String) -> String {
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd"
        formatter.locale = Locale(identifier: "en_US_POSIX")
        
        guard let date = formatter.date(from: dateString) else {
            return dateString
        }
        
        let calendar = Calendar.current
        
        if calendar.isDateInToday(date) {
            return "Today".localized
        } else if calendar.isDateInYesterday(date) {
            return "Yesterday".localized
        } else {
            let displayFormatter = DateFormatter()
            displayFormatter.dateFormat = "d MMM, yyyy" // Example: 26 Aug, 2025
            return displayFormatter.string(from: date)
        }
    }

}

class NotificationsCell: UITableViewCell {
    
    @IBOutlet weak var lblDate: UILabel!
    @IBOutlet weak var viewNotificationsHeightCnst: NSLayoutConstraint!
    @IBOutlet weak var notificationTableView: UITableView!
    
    var Notifications = [NotificationDataObject]()
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
        // Configure the view for the selected state
    }
    
}

extension NotificationsCell: UITableViewDelegate, UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return 1
    }
    
    func numberOfSections(in tableView: UITableView) -> Int {
        return self.Notifications.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "NotificationMainCell", for: indexPath) as! TransactionsCell
        cell.selectionStyle = .none
        cell.label_main.text = self.Notifications[indexPath.section].message

        // 1. Parse the GMT date string
        let inputFormatter = DateFormatter()
        inputFormatter.dateFormat = "E, dd MMM yyyy HH:mm:ss zzz"
        inputFormatter.locale = Locale(identifier: "en_US_POSIX")
        inputFormatter.timeZone = TimeZone(abbreviation: "GMT")

        if let date = inputFormatter.date(from: self.Notifications[indexPath.section].created_time) {
            // 2. Convert to local time and format
            let outputFormatter = DateFormatter()
            outputFormatter.dateFormat = "dd MMM yyyy, EEEE h:mm a"
            outputFormatter.locale = Locale.current
            outputFormatter.timeZone = TimeZone.current
            
            let localDateString = outputFormatter.string(from: date)
            print(localDateString) // 👉 "22 Aug 2025, Friday 5:29 PM"
            cell.label_sub.text = localDateString
        }
        
        return cell
    }
    
    func tableView(_ tableView: UITableView, heightForFooterInSection section: Int) -> CGFloat {
        return 36
    }
    
    func tableView(_ tableView: UITableView, viewForFooterInSection section: Int) -> UIView? {
        let view = UIView()
        view.backgroundColor = .clear
        return view
    }
}
