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
    let viewModel: NovaOcorrenciaViewModel
    init(viewModel: NovaOcorrenciaViewModel) {
        self.viewModel = viewModel
        super.init(nibName: nil, bundle: nil)
    }
    
    @MainActor required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    lazy var novaOcorrenciaView: NovaOcorrenciaView = {
        let novaOcorrenciaView = NovaOcorrenciaView(viewModel: viewModel)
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
