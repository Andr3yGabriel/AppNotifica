//
//  HomeViewModel.swift
//  AppNotifica
//
//  Created by Andrey Gabriel Ferreira Gonçalves on 26/06/26.
//

import Foundation

class HomeViewModel {
    var coordinator: HomeCoordinator
    
    init(coordinator: HomeCoordinator) {
        self.coordinator = coordinator
    }
    
    func didTapAdd() {
        coordinator.presentNovaOcorrencia()
    }
}
