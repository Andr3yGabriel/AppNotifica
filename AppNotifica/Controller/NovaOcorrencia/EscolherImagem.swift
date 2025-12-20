//
//  EscolherImagem.swift
//  AppNotifica
//
//  Created by Andrey Goncalves on 20/12/25.
//

import Foundation
import UIKit

class EscolherImagem: NSObject, UIImagePickerControllerDelegate, UINavigationControllerDelegate {
    var selector = UIImagePickerController()
    
    var alert = UIAlertController(title: "Escolha uma Opção", message: nil, preferredStyle: .actionSheet)
    
    var viewController: UIViewController?
    
    var selectorReturn: ((UIImage) -> ())?
    
    func imageSelect(_ viewController: UIViewController, _ retorno: @escaping((UIImage) -> ())) {
        selectorReturn = retorno
        self.viewController = viewController
        let camera = UIAlertAction(title: "Câmera", style: .default) {
            UIAlertAction in
            self.openCamera()
        }
        
        let gallery = UIAlertAction(title: "Galeria", style: .default) {
            UIAlertAction in
            self.openGallery()
        }
        
        let cancel = UIAlertAction(title: "Cancelar", style: .cancel) {
            UIAlertAction in
        }
        
        selector.delegate = self
        alert.addAction(camera)
        alert.addAction(gallery)
        alert.addAction(cancel)
        
        alert.popoverPresentationController?.sourceView = self.self .viewController!.view
        viewController.present(alert, animated: true, completion: nil)
    }
    
    func openCamera(){
        alert.dismiss(animated: true, completion: nil)
        
        if(UIImagePickerController .isSourceTypeAvailable(.camera)){
            selector.sourceType = .camera
            self.viewController?.present(selector, animated: true, completion: nil)
        } else {
            let alert = UIAlertController(title: "Alerta", message: "Sua câmera está indisponível", preferredStyle: .actionSheet)
            
            let cancel = UIAlertAction(title: "Cancelar", style: .cancel) {
                UIAlertAction in
            }
            
            alert.addAction(cancel)
            self.viewController?.present(alert, animated: true, completion: nil)
        }
    }
    
    func openGallery(){
        alert.dismiss(animated: true, completion: nil)
        
        selector.sourceType = .photoLibrary
        
        self.viewController?.present(selector, animated: true, completion: nil)
    }
    
    func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]) {
        
        picker.dismiss(animated: true, completion: nil)
        
        guard let image = info[.originalImage] as? UIImage else {
            fatalError("Esperava-se uma imagem, mas foi dado o seguinte: \(info)")
        }
        
        selectorReturn?(image)
    }
}
