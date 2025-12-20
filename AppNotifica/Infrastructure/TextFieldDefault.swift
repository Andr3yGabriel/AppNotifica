//
//  TextFieldDefault.swift
//  AppNotifica
//
//  Created by Andrey Goncalves on 18/11/25.
//

import Foundation
import UIKit

class TextFieldDefault: UITextField {
    // Construtor Padrão
    init(text: String) {
        super.init(frame: .zero)
        initDefault(text: text, keyboardType:.default, returnKeyType: .default)
    }
    
    // Construtor
    init(text: String, keyboardType: UIKeyboardType, returnKeyType: UIReturnKeyType) {
        super.init(frame: .zero)
        initDefault(text: text, keyboardType: keyboardType, returnKeyType: returnKeyType)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func initDefault(text: String, keyboardType: UIKeyboardType, returnKeyType: UIReturnKeyType) {
        self.backgroundColor = .textFieldBackgroundColor
        self.placeholder = text
        self.keyboardType = keyboardType
        self.returnKeyType = returnKeyType
        self.translatesAutoresizingMaskIntoConstraints = false
    }
}
