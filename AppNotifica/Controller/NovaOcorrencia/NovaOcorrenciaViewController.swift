//
//  NovaOcorrenciaViewController.swift
//  AppNotifica
//
//  Created by Andrey Goncalves on 20/12/25.
//

import Foundation
import UIKit

class NovaOcorrenciaViewController: ViewControllerDefault {
    //MARK: - Closures
    
    //MARK: - Initialize
    lazy var novaOcorrenciaView: NovaOcorrenciaView = {
        let novaOcorrenciaView = NovaOcorrenciaView()
        novaOcorrenciaView.onTapCamera = {
            EscolherImagem().imageSelect(self) {
                image in novaOcorrenciaView.setImage(selectedImage: image)
            }
        }
        return novaOcorrenciaView
    }()
    
    override func loadView() {
        self.view = novaOcorrenciaView
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        self.title = "Nova Ocorrência"
    }
}
