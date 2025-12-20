//
//  RegisterViewController.swift
//  AppNotifica
//
//  Created by Andrey Goncalves on 20/12/25.
//

import Foundation
import UIKit

class RegisterViewController: ViewControllerDefault {
    //MARK: - Closures
    var onLoginTap: (() -> Void)?
    var onRegisterTap: (() -> Void)?
    
    //MARK: - Initialize
    lazy var registerView: RegisterView = {
        let registerView = RegisterView()
        
        registerView.onLoginTap = {
            self.onLoginTap?()
        }
        
        registerView.onRegisterTap = {
            self.onRegisterTap?()
        }
        return registerView
    }()
    
    override func loadView() {
        self.view = registerView
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        self.title = "Registrar"
    }
}
