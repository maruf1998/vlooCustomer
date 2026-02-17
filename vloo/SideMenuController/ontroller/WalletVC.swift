//
//  WalletVC.swift
//  vloo
//
//  Created by Maroofff  on 09/12/24.
//

import UIKit

class WalletVC: UIViewController {
    
    @IBOutlet weak var tblTransactions: UITableView!
    @IBOutlet weak var tblPaymentMethods: UITableView!
    @IBOutlet weak var transactionsViewHeight: NSLayoutConstraint!
    @IBOutlet weak var paymentViewHeight: NSLayoutConstraint!
    
    var tblTransactionsObservation: NSKeyValueObservation?
    var tblPaymentMethodsObservation: NSKeyValueObservation?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        
    }
    
    func customSetup() {
        tblTransactionsObservation = tblTransactions.observe(\.contentSize, options: .new, changeHandler: { [weak self] (tv, _) in
            guard let self = self else { return }
            self.transactionsViewHeight.constant = tv.contentSize.height + 24
        })
        
        tblPaymentMethodsObservation = tblPaymentMethods.observe(\.contentSize, options: .new, changeHandler: { [weak self] (tv, _) in
            guard let self = self else { return }
            self.paymentViewHeight.constant = tv.contentSize.height + 24
        })
        tblTransactions.reloadData()
        tblPaymentMethods.reloadData()
    }
    
    @IBAction func btnBackClk(_ sender: UIButton) {
        self.popVC()
    }
}

extension WalletVC: UITableViewDelegate, UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return 1
    }
    
    func numberOfSections(in tableView: UITableView) -> Int {
        if tableView == tblTransactions {
            return 3
        } else {
            return 1
        }
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let identifier = tableView == tblTransactions ? TransactionsCell.identifier_1 : TransactionsCell.identifier_2
        let cell = tableView.dequeueReusableCell(withIdentifier: identifier, for: indexPath) as! TransactionsCell
        cell.selectionStyle = .none
        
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
