//
//  DataManager.swift
//  AppNotifica
//
//  Created by Andrey Gabriel Ferreira Gonçalves on 26/06/26.
//

import Foundation

class DataManager {
    static var shared: DataManager = DataManager()
    
    var ocorrencias: [Ocorrencia] = []
    
    private init() {
        ocorrencias = [.init(title: "Ocorrência #1", description: "Descrição", location: "IFB - Campus Brasília", status: "Aberta"),
                       .init(title: "Ocorrência #2", description: "Descrição", location: "IFB - Campus Brasília", status: "Aberta")]
    }
    
    func add(ocorrencia: Ocorrencia) {
        ocorrencias.append(ocorrencia)
    }
}
