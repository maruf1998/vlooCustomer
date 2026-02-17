//
//  HelpVC.swift
//  vloo
//
//  Created by Maroofff  on 09/12/24.
//

import UIKit

class HelpVC: UIViewController {
    
    @IBOutlet weak var tblHelpList: UITableView!
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
    }
    

    @IBAction func btnBackClk(_ sender: UIButton) {
        self.popVC()
    }
}

extension HelpVC: UITableViewDelegate, UITableViewDataSource {
    
    func numberOfSections(in tableView: UITableView) -> Int {
        return 1
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return MasterDataModule.faq_list.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: HelpCell.identifier, for: indexPath) as! HelpCell
        cell.selectionStyle = .none
        
        let faq = MasterDataModule.faq_list[indexPath.row]
        
        cell.lblHelpQuestion.text = faq.question
        cell.lblHelp.text = faq.answer
        cell.lblHelp.isHidden = !faq.selected
        
        if faq.selected {
            cell.imgArrow.image = UIImage(named: "arrow_back_ios")
        } else {
            if UserDefaults.standard.value(forKey: CONSTANT.KEY.APP_LANGUAGE) as? String == "ar" {
                cell.imgArrow.image = UIImage(named: "arrow_back_ios_2")
            } else {
                cell.imgArrow.image = UIImage(named: "arrow_back_ios_1")
            }
        }
        
        cell.btnSelect.tag = indexPath.row
        cell.btnSelect.addTarget(self, action: #selector(Select), for: .touchUpInside)
        
        return cell
    }
    
    @objc func Select(_ sender: UIButton) {
        MasterDataModule.faq_list[sender.tag].selected.toggle()
        self.tblHelpList.reloadData()
    }
    
}


class HelpCell: UITableViewCell {
    public static let identifier = "HelpCell"
    
    @IBOutlet weak var lblHelpQuestion: UILabel!
    @IBOutlet weak var lblHelp: UILabel!
    @IBOutlet weak var imgArrow: UIImageView!
    @IBOutlet weak var btnSelect: UIButton!
    
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
}
