//
//  LoginView.swift
//  AppNotifica
//
//  Created by Andrey Goncalves on 18/11/25.
//

import Foundation
import UIKit

class LoginView: ViewDefault {
    //MARK: - Closures
    var onRegisterTap: (() -> Void)?
    var onLoginTap: (() -> Void)?
    
    //MARK: - Properties
    // Cria a imagem do login
    var imageLogin = ImageDefault(image: "logo-login")
    
    // Cria a label abaixo da imagem do login
    var imageLabel = LabelDefault(text: "Registre e gerencie as ocorrências do seu IF", font: UIFont.systemFont(ofSize: 17, weight: .light))
    
    // Cria o campo de inserir e-mail
    var emailTextField = TextFieldDefault(text: "E-mail", keyboardType: .emailAddress, returnKeyType: .next)
    
    // Cria o campo de inserir senha
    var passwordTextField: TextFieldDefault = {
        let textField = TextFieldDefault(text: "Senha", keyboardType: .emailAddress, returnKeyType: .done)
        textField.isSecureTextEntry = true
        return textField
    }()
    
    let underlineViewEmail = UnderlineDefault()
    
    let underlineViewPassword = UnderlineDefault()
    
    // Cria o botão de login
    var loginButton = ButtonDefault(text: "LOGAR")
    
    // Cria o botão de registro
    var registerButton = ButtonDefault(text: "REGISTRAR")
    
    override func setupVisualElements() {
        super.setupVisualElements()
        emailTextField.delegate = self
        passwordTextField.delegate = self
        self.addSubview(imageLogin)
        self.addSubview(imageLabel)
        self.addSubview(emailTextField)
        self.addSubview(passwordTextField)
        self.addSubview(loginButton)
        self.addSubview(registerButton)
        self.addSubview(underlineViewEmail)
        self.addSubview(underlineViewPassword)
        
        registerButton.addTarget(self, action: #selector(registerTap), for: .touchUpInside)
        loginButton.addTarget(self, action: #selector(loginTap), for: .touchUpInside)
        NSLayoutConstraint.activate([
            imageLogin.widthAnchor.constraint(equalToConstant: 274.99),
            imageLogin.heightAnchor.constraint(equalToConstant: 82.64),
            imageLogin.topAnchor.constraint(equalTo: self.topAnchor, constant: 228),
            imageLogin.leadingAnchor.constraint(equalTo: self.leadingAnchor, constant: 57),
            imageLogin.trailingAnchor.constraint(equalTo: self.trailingAnchor, constant: -57),
            
            imageLabel.widthAnchor.constraint(equalToConstant: 100),
            imageLabel.topAnchor.constraint(equalTo: imageLogin.bottomAnchor, constant: 5),
            imageLabel.leadingAnchor.constraint(equalTo: self.leadingAnchor, constant: 25),
            imageLabel.trailingAnchor.constraint(equalTo: self.trailingAnchor, constant: -10),
            
            emailTextField.widthAnchor.constraint(equalToConstant: 374),
            emailTextField.heightAnchor.constraint(equalToConstant: 60),
            emailTextField.topAnchor.constraint(equalTo: imageLabel.bottomAnchor, constant: 70),
            emailTextField.leadingAnchor.constraint(equalTo: self.leadingAnchor, constant: 16),
            emailTextField.trailingAnchor.constraint(equalTo: self.trailingAnchor, constant: -16),
            
            underlineViewEmail.topAnchor.constraint(equalTo: emailTextField.bottomAnchor, constant: 5),
            underlineViewEmail.leadingAnchor.constraint(equalTo: emailTextField.leadingAnchor),
            underlineViewEmail.trailingAnchor.constraint(equalTo: emailTextField.trailingAnchor),
            underlineViewEmail.heightAnchor.constraint(equalToConstant: 1),
            
            passwordTextField.widthAnchor.constraint(equalToConstant: 374),
            passwordTextField.heightAnchor.constraint(equalToConstant: 60),
            passwordTextField.topAnchor.constraint(equalTo: emailTextField.bottomAnchor, constant: 25),
            passwordTextField.leadingAnchor.constraint(equalTo: self.leadingAnchor, constant: 16),
            passwordTextField.trailingAnchor.constraint(equalTo: self.trailingAnchor, constant: -16),
            
            underlineViewPassword.topAnchor.constraint(equalTo: passwordTextField.bottomAnchor, constant: 5),
            underlineViewPassword.leadingAnchor.constraint(equalTo: passwordTextField.leadingAnchor),
            underlineViewPassword.trailingAnchor.constraint(equalTo: passwordTextField.trailingAnchor),
            underlineViewPassword.heightAnchor.constraint(equalToConstant: 1),
            
            loginButton.widthAnchor.constraint(equalToConstant: 374),
            loginButton.heightAnchor.constraint(equalToConstant: 60),
            loginButton.topAnchor.constraint(equalTo: passwordTextField.bottomAnchor, constant: 25),
            loginButton.leadingAnchor.constraint(equalTo: self.leadingAnchor, constant: 16),
            loginButton.trailingAnchor.constraint(equalTo: self.trailingAnchor, constant: -16),
            
            registerButton.widthAnchor.constraint(equalToConstant: 374),
            registerButton.heightAnchor.constraint(equalToConstant: 60),
            registerButton.topAnchor.constraint(equalTo: loginButton.bottomAnchor, constant: 25),
            registerButton.leadingAnchor.constraint(equalTo: self.leadingAnchor, constant: 16),
            registerButton.trailingAnchor.constraint(equalTo: self.trailingAnchor, constant: -16),
        ])
    }
    
    //MARK: - Actions:
    @objc
    private func registerTap() {
        onRegisterTap?()
    }
    
    @objc
    private func loginTap() {
        onLoginTap?()
    }
}

extension LoginView: UITextFieldDelegate {
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        if textField == emailTextField {
            self.passwordTextField.becomeFirstResponder()
        } else {
            textField.resignFirstResponder()
        }
        
        return true
    }
}
