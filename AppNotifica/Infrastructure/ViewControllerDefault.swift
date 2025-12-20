//
//  ViewControllerDefault.swift
//  AppNotifica
//
//  Created by Andrey Goncalves on 20/12/25.
//

import Foundation
import UIKit

class ViewControllerDefault: UIViewController {
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        // Deixa o título superior grande
        self.navigationController?.navigationBar.prefersLargeTitles = true
        // Impede que o botão padrão de voltar apareça
        self.navigationItem.setHidesBackButton(true, animated: false)
        // Esconde o teclado ao clicar na tela
        let tap: UITapGestureRecognizer = UITapGestureRecognizer(target: self, action: #selector(self.dismissKeyboard))
        self.view.addGestureRecognizer(tap)
    }
    
    @objc
    private func dismissKeyboard() {
        self.view.endEditing(true)
    }
}
