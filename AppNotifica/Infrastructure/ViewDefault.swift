//
//  ViewDefault.swift
//  AppNotifica
//
//  Created by Andrey Goncalves on 20/12/25.
//

import Foundation
import UIKit

class ViewDefault: UIView {
    //MARK: - Initialize
    // Construtor da View
    override init(frame: CGRect) {
        super.init(frame: frame) // Chama o frame da superclasse
        self.backgroundColor = .viewBackgroundColor // Define o background como branco
        setupVisualElements() // Chama a função de inicialização dos componentes visuais na tela
    }
    
    // Função para inserir os elemetos visuais na View
    func setupVisualElements() {
        
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}
