//
//  OrderRouteTVC.swift
//  vloo
//
//  Created by Maroofff   on 28/08/25.
//


import UIKit

class OrderRouteTVC: UITableViewCell {
    
    @IBOutlet weak var innerDot : UIView!
    @IBOutlet weak var dotView:UIView!
    @IBOutlet weak var lineView: UIView!
    @IBOutlet weak var bgView: UIView!
    @IBOutlet weak var elevatedView: UIView!
    @IBOutlet weak var timeLbl: UILabel!
    @IBOutlet weak var statusLbl: UILabel!

    @IBOutlet weak var upperLineView: UIView!
    @IBOutlet weak var bottomLineView: UIView!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
        
        self.elevatedView.layer.cornerRadius = 10
        self.elevatedView.elevate(2)
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

    func drawDottedLine(start p0: CGPoint, end p1: CGPoint, view: UIView, color: UIColor) {
        DispatchQueue.main.async {
            let shapeLayer = CAShapeLayer()
            shapeLayer.strokeColor = color.cgColor
            shapeLayer.lineWidth = 3
            // Remove lineDashPattern to make it a solid line
            let path = CGMutablePath()
            path.addLines(between: [p0, p1])
            shapeLayer.path = path
            view.layer.addSublayer(shapeLayer)
        }
    }

    func addDottedLayer(view: UIView,color: CGColor) {
        let lineLayer = CAShapeLayer()
        lineLayer.strokeColor = color
        lineLayer.lineWidth = 2
        lineLayer.lineDashPattern = [6.2, 2]
        let path = CGMutablePath()
        path.addLines(between: [CGPoint(x: view.bounds.midX, y: view.bounds.minY),
                                CGPoint(x: view.bounds.midX, y: view.bounds.maxY)])
        lineLayer.path = path
        view.layer.addSublayer(lineLayer)
    }
}
