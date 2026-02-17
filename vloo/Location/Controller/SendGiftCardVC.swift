//
//  SendGiftCardVC.swift
//  vloo
//
//  Created by Maroofff  on 10/12/24.
//

import UIKit

class SendGiftCardVC: UIViewController {
    
    class func instantiateWithGiftCards(gift_cards: [BannerListObject]) -> SendGiftCardVC {
        let vc = SendGiftCardVC.instantiate(fromAppStoryboard: .location)
        vc.gift_cards = gift_cards
        return vc
    }
    
    //MARK: - Outlets
    @IBOutlet weak var tblGifts: UITableView!
    
    //MARK: - Variables
    var gift_cards: [BannerListObject] = []

    override func viewDidLoad() {
        super.viewDidLoad()

        
    }
    

    //MARK: - Actions
    @IBAction func btnBackClk(_ sender: UIButton) {
        self.popVC()
    }

}

extension SendGiftCardVC: UITableViewDelegate, UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return 1
    }
    
    func numberOfSections(in tableView: UITableView) -> Int {
        return gift_cards.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "GiftCardCell", for: indexPath) as! GiftCardCell
        cell.selectionStyle = .none
//        let image = gift_cards[indexPath.section]
//        cell.image_gift.setImage(strImg: image.cardImage)//UIImage(named: image)
        return cell
    }
    
    func tableView(_ tableView: UITableView, viewForHeaderInSection section: Int) -> UIView? {
        let view = UIView()
        view.backgroundColor = .clear
        return view
    }
    
    func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
        return 10
    }
}

class GiftCardCell: UITableViewCell {
    
    @IBOutlet weak var image_gift: UIImageView!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
        
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
}
