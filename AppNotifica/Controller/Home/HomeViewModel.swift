//
//  HomeViewModel.swift
//  AppNotifica
//
//  Created by Andrey Gabriel Ferreira Gonçalves on 26/06/26.
//

import Foundation

class HomeViewModel {
    var coordinator: HomeCoordinator
    
    var ocorrencias: [Ocorrencia] = []
    
    init(coordinator: HomeCoordinator) {
        self.coordinator = coordinator
    }
    
    func didTapAdd() {
        coordinator.presentNovaOcorrencia()
    }
    
    func fetchData() {
        self.ocorrencias = DataManager.shared.ocorrencias
    }
}
