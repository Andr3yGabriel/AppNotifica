//
//  NovaOcorrenciaViewModel.swift
//  AppNotifica
//
//  Created by Andrey Gabriel Ferreira Gonçalves on 26/06/26.
//

import Foundation

class NovaOcorrenciaViewModel {
    var coordinator: HomeCoordinator
    
    init(coordinator: HomeCoordinator) {
        self.coordinator = coordinator
    }
    
    func didTapSave(ocorrencia: Ocorrencia) {
        DataManager.shared.add(ocorrencia: ocorrencia)
        coordinator.continueAfterNovaOcorrencia()
    }
}
