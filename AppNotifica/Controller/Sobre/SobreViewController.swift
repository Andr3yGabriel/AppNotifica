//
//  SobreViewController.swift
//  AppNotifica
//
//  Created by Andrey Goncalves on 20/12/25.
//

import Foundation
import UIKit

class SobreViewController: ViewControllerDefault {
    //MARK: - Closures
    
    //MARK: - Initialize
    lazy var sobreView: SobreView = {
        let sobreView = SobreView()
        return sobreView
    }()
    
    override func loadView() {
        self.view = sobreView
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        self.title = "Sobre"
    }
}
