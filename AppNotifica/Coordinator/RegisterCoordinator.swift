//
//  RegisterCoordinator.swift
//  AppNotifica
//
//  Created by Andrey Goncalves on 20/12/25.
//

import Foundation
import UIKit

class RegisterCoordinator: Coordinator {
    var navigationController: UINavigationController
    
    init(navigationController: UINavigationController) {
        self.navigationController = navigationController
    }
    
    func start() {
        let viewController = RegisterViewController()
        self.navigationController.pushViewController(viewController, animated: true)
        
        viewController.onLoginTap = {
            self.gotoLogin()
        }
        
        viewController.onRegisterTap = {
            self.goToHome()
        }
    }
    
    func gotoLogin() {
        self.navigationController.popViewController(animated: true)
    }
    
    func goToHome() {
        let coordinator = HomeCoordinator(navigationController: self.navigationController)
        coordinator.start()
    }
}
