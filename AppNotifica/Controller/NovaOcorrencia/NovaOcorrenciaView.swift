//
//  NovaOcorrenciaView.swift
//  AppNotifica
//
//  Created by Andrey Goncalves on 20/12/25.
//

import Foundation
import UIKit

class NovaOcorrenciaView: ViewDefault {
    //MARK: - Inits
    var viewModel: NovaOcorrenciaViewModel
    
    init(viewModel: NovaOcorrenciaViewModel) {
        self.viewModel = viewModel
        super.init(frame: .zero)
    }
    
    @MainActor required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    //MARK: - Closures
    var onTapCamera: (() -> Void)?
    
    //MARK: - Properties
    lazy var image: UIImageView = {
        let view = UIImageView()
        view.image = UIImage(named: "imagemCamera")
        let tapGR = UITapGestureRecognizer(target: self, action: #selector(tapCamera))
        view.addGestureRecognizer(tapGR)
        view.isUserInteractionEnabled = true
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()
    
    lazy var titleTextField = TextFieldDefault(text: "Título ", keyboardType: .default, returnKeyType: .next)
    lazy var descriptionTextField = TextFieldDefault(text: "Descrição ", keyboardType: .default, returnKeyType: .next)
    lazy var localizationTextField = TextFieldDefault(text: "Localização ", keyboardType: .default, returnKeyType: .next)
    lazy var statusTextField = TextFieldDefault(text: "Status ", keyboardType: .default, returnKeyType: .done)
    let underlineViewTitle = UnderlineDefault()
    let underlineViewDescription = UnderlineDefault()
    let underlineViewLocalization = UnderlineDefault()
    let underlineViewStatus = UnderlineDefault()
    lazy var saveButton = ButtonDefault(text: "SALVAR")
    
    override func setupVisualElements() {
        self.addSubview(image)
        self.addSubview(titleTextField)
        self.addSubview(descriptionTextField)
        self.addSubview(localizationTextField)
        self.addSubview(statusTextField)
        self.addSubview(saveButton)
        self.addSubview(underlineViewTitle)
        self.addSubview(underlineViewDescription)
        self.addSubview(underlineViewLocalization)
        self.addSubview(underlineViewStatus)
        saveButton.addTarget(self, action: #selector(handleSave), for: .touchUpInside)
        
        NSLayoutConstraint.activate([
            image.heightAnchor.constraint(equalToConstant: 200),
            image.topAnchor.constraint(equalTo: self.safeAreaLayoutGuide.topAnchor, constant: 20),
            image.leadingAnchor.constraint(equalTo: self.leadingAnchor, constant: 15),
            image.trailingAnchor.constraint(equalTo: self.trailingAnchor, constant: -15),
            
            titleTextField.widthAnchor.constraint(equalToConstant: 374),
            titleTextField.heightAnchor.constraint(equalToConstant: 60),
            titleTextField.topAnchor.constraint(equalTo: image.bottomAnchor, constant: 20),
            titleTextField.leadingAnchor.constraint(equalTo: self.leadingAnchor, constant: 15),
            titleTextField.trailingAnchor.constraint(equalTo: self.trailingAnchor, constant: -15),
            
            underlineViewTitle.topAnchor.constraint(equalTo: titleTextField.bottomAnchor, constant: 5),
            underlineViewTitle.leadingAnchor.constraint(equalTo: titleTextField.leadingAnchor),
            underlineViewTitle.trailingAnchor.constraint(equalTo: titleTextField.trailingAnchor),
            underlineViewTitle.heightAnchor.constraint(equalToConstant: 1),
            
            descriptionTextField.widthAnchor.constraint(equalToConstant: 374),
            descriptionTextField.heightAnchor.constraint(equalToConstant: 60),
            descriptionTextField.topAnchor.constraint(equalTo: titleTextField.bottomAnchor, constant: 20),
            descriptionTextField.leadingAnchor.constraint(equalTo: self.leadingAnchor, constant: 15),
            descriptionTextField.trailingAnchor.constraint(equalTo: self.trailingAnchor, constant: -15),
            
            underlineViewDescription.topAnchor.constraint(equalTo: descriptionTextField.bottomAnchor, constant: 5),
            underlineViewDescription.leadingAnchor.constraint(equalTo: descriptionTextField.leadingAnchor),
            underlineViewDescription.trailingAnchor.constraint(equalTo: descriptionTextField.trailingAnchor),
            underlineViewDescription.heightAnchor.constraint(equalToConstant: 1),
            
            localizationTextField.widthAnchor.constraint(equalToConstant: 374),
            localizationTextField.heightAnchor.constraint(equalToConstant: 60),
            localizationTextField.topAnchor.constraint(equalTo: descriptionTextField.bottomAnchor, constant: 20),
            localizationTextField.leadingAnchor.constraint(equalTo: self.leadingAnchor, constant: 15),
            localizationTextField.trailingAnchor.constraint(equalTo: self.trailingAnchor, constant: -15),
            
            underlineViewLocalization.topAnchor.constraint(equalTo: localizationTextField.bottomAnchor, constant: 5),
            underlineViewLocalization.leadingAnchor.constraint(equalTo: localizationTextField.leadingAnchor),
            underlineViewLocalization.trailingAnchor.constraint(equalTo: localizationTextField.trailingAnchor),
            underlineViewLocalization.heightAnchor.constraint(equalToConstant: 1),
            
            statusTextField.widthAnchor.constraint(equalToConstant: 374),
            statusTextField.heightAnchor.constraint(equalToConstant: 60),
            statusTextField.topAnchor.constraint(equalTo: localizationTextField.bottomAnchor, constant: 20),
            statusTextField.leadingAnchor.constraint(equalTo: self.leadingAnchor, constant: 15),
            statusTextField.trailingAnchor.constraint(equalTo: self.trailingAnchor, constant: -15),
            
            underlineViewStatus.topAnchor.constraint(equalTo: statusTextField.bottomAnchor, constant: 5),
            underlineViewStatus.leadingAnchor.constraint(equalTo: statusTextField.leadingAnchor),
            underlineViewStatus.trailingAnchor.constraint(equalTo: statusTextField.trailingAnchor),
            underlineViewStatus.heightAnchor.constraint(equalToConstant: 1),
            
            saveButton.widthAnchor.constraint(equalToConstant: 374),
            saveButton.heightAnchor.constraint(equalToConstant: 60),
            saveButton.topAnchor.constraint(equalTo: statusTextField.bottomAnchor, constant: 20),
            saveButton.leadingAnchor.constraint(equalTo: self.leadingAnchor, constant: 15),
            saveButton.trailingAnchor.constraint(equalTo: self.trailingAnchor, constant: -15),
        ])
        
    }
    
    //MARK: - Actions
    @objc
    private func tapCamera() {
        self.onTapCamera?()
    }
    
    func setImage(selectedImage: UIImage) {
        image.image = selectedImage
    }
    
    @objc
    func handleSave() {
        let title = titleTextField.text ?? ""
        let description = descriptionTextField.text ?? ""
        let location = localizationTextField.text ?? ""
        let status = statusTextField.text ?? ""
        let ocorrencia = Ocorrencia(title: title, description: description, location: location, status: status)
        
        viewModel.didTapSave(ocorrencia: ocorrencia)
    }
}
