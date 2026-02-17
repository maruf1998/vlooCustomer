//
//  PDFViewController.swift
//  FirstFaceApp
//
//  Created by Maroofff  on 27/04/24.
//

import UIKit
import PDFKit

class PDFViewController: UIViewController {
    
    var pdfView: PDFView!
    var pdfURL: URL!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        // Create PDFView instance
        pdfView = PDFView(frame: view.bounds)
        pdfView.autoresizingMask = [.flexibleWidth, .flexibleHeight]
        view.addSubview(pdfView)
        
        // Load PDF from URL
        if let url = pdfURL {
            if let document = PDFDocument(url: url) {
                pdfView.document = document
            }
        }
    }
}

