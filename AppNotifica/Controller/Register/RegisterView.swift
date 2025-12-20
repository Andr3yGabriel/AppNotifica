//
//  RegisterView.swift
//  AppNotifica
//
//  Created by Andrey Goncalves on 20/12/25.
//

import Foundation
import UIKit

class RegisterView: ViewDefault {
    //MARK: - Closures
    var onLoginTap: (() -> Void)?
    var onRegisterTap: (() -> Void)?
    
    //MARK: - Properties
    // Cria a label abaixo da imagem do login
    var imageLabel = LabelDefault(text: "Entre com seu email e senha para se registrar.", font: UIFont.systemFont(ofSize: 22, weight: .regular))
    
    // Cria o campo de inserir e-mail
    var emailTextField = TextFieldDefault(text: "E-mail", keyboardType: .emailAddress, returnKeyType: .next)
    
    // Cria o campo de inserir senha
    var passwordTextField: TextFieldDefault = {
       let textField = TextFieldDefault(text: "Senha", keyboardType: .emailAddress, returnKeyType: .next)
        textField.isSecureTextEntry = true
        return textField
    }()
    
    // Cria o campo de inserir senha
    var confirmPasswordTextField: TextFieldDefault = {
        let textField = TextFieldDefault(text: "Confirmar Senha", keyboardType: .emailAddress, returnKeyType: .done)
        textField.isSecureTextEntry = true
        return textField
    }()
    
    let underlineViewEmail = UnderlineDefault()
    
    let underlineViewPassword = UnderlineDefault()
    
    let underlineViewConfirmPassword = UnderlineDefault()
    
    // Cria o botão de login
    var loginButton = ButtonDefault(text: "LOGAR")
    
    // Cria o botão de registro
    var registerButton = ButtonDefault(text: "REGISTRAR")
    
    // Função para inserir os elemetos visuais na View
    override func setupVisualElements() {
        super.setupVisualElements()
        emailTextField.delegate = self
        passwordTextField.delegate = self
        confirmPasswordTextField.delegate = self
        self.addSubview(imageLabel)
        self.addSubview(emailTextField)
        self.addSubview(passwordTextField)
        self.addSubview(confirmPasswordTextField)
        self.addSubview(loginButton)
        self.addSubview(registerButton)
        self.addSubview(underlineViewEmail)
        self.addSubview(underlineViewPassword)
        self.addSubview(underlineViewConfirmPassword)
        
        loginButton.addTarget(self, action: #selector(loginTap), for: .touchUpInside)
        registerButton.addTarget(self, action: #selector(registerTap), for: .touchUpInside)
        NSLayoutConstraint.activate([
            imageLabel.widthAnchor.constraint(equalToConstant: 100),
            imageLabel.topAnchor.constraint(equalTo: self.topAnchor, constant: 228),
            imageLabel.leadingAnchor.constraint(equalTo: self.leadingAnchor, constant: 25),
            imageLabel.trailingAnchor.constraint(equalTo: self.trailingAnchor, constant: -10),
            
            emailTextField.widthAnchor.constraint(equalToConstant: 374),
            emailTextField.heightAnchor.constraint(equalToConstant: 60),
            emailTextField.topAnchor.constraint(equalTo: imageLabel.bottomAnchor, constant: 50),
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
            
            confirmPasswordTextField.widthAnchor.constraint(equalToConstant: 374),
            confirmPasswordTextField.heightAnchor.constraint(equalToConstant: 60),
            confirmPasswordTextField.topAnchor.constraint(equalTo: passwordTextField.bottomAnchor, constant: 25),
            confirmPasswordTextField.leadingAnchor.constraint(equalTo: self.leadingAnchor, constant: 16),
            confirmPasswordTextField.trailingAnchor.constraint(equalTo: self.trailingAnchor, constant: -16),
            
            underlineViewConfirmPassword.topAnchor.constraint(equalTo: confirmPasswordTextField.bottomAnchor, constant: 5),
            underlineViewConfirmPassword.leadingAnchor.constraint(equalTo: confirmPasswordTextField.leadingAnchor),
            underlineViewConfirmPassword.trailingAnchor.constraint(equalTo: confirmPasswordTextField.trailingAnchor),
            underlineViewConfirmPassword.heightAnchor.constraint(equalToConstant: 1),
            
            registerButton.widthAnchor.constraint(equalToConstant: 374),
            registerButton.heightAnchor.constraint(equalToConstant: 60),
            registerButton.topAnchor.constraint(equalTo: passwordTextField.bottomAnchor, constant: 125),
            registerButton.leadingAnchor.constraint(equalTo: self.leadingAnchor, constant: 16),
            registerButton.trailingAnchor.constraint(equalTo: self.trailingAnchor, constant: -16),
            
            loginButton.widthAnchor.constraint(equalToConstant: 374),
            loginButton.heightAnchor.constraint(equalToConstant: 60),
            loginButton.topAnchor.constraint(equalTo: registerButton.bottomAnchor, constant: 25),
            loginButton.leadingAnchor.constraint(equalTo: self.leadingAnchor, constant: 16),
            loginButton.trailingAnchor.constraint(equalTo: self.trailingAnchor, constant: -16),
        ])
    }
    
    //MARK: - Actions
    @objc
    private func loginTap() {
        onLoginTap?()
    }
    
    @objc
    private func registerTap() {
        onRegisterTap?()
    }
}

extension RegisterView: UITextFieldDelegate {
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        if textField == emailTextField {
            self.passwordTextField.becomeFirstResponder()
        } else if textField == passwordTextField {
            self.confirmPasswordTextField.becomeFirstResponder()
        } else {
            textField.resignFirstResponder()
        }
        
        return true
    }
}
