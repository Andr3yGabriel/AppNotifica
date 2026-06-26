//
//  HomeViewController.swift
//  AppNotifica
//
//  Created by Andrey Goncalves on 20/12/25.
//

import Foundation
import UIKit

class HomeViewController: ViewControllerDefault {
    //MARK: - Closures
    
    //MARK: - Initialize
    let viewModel: HomeViewModel
    
    init(viewModel: HomeViewModel) {
        self.viewModel = viewModel
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    lazy var homeView: HomeView = {
        let homeView = HomeView(viewModel: viewModel)
        
        return homeView
    }()
    
    override func loadView() {
        self.view = homeView
    }
    
    @objc
    func handleAdd() {
        viewModel.didTapAdd()
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        self.title = "Home"
        navigationItem.rightBarButtonItem = .init(title: "Add", style: .plain, target: self, action: #selector(handleAdd))
        refreshData()
    }
    
    func refreshData() {
        viewModel.fetchData()
        homeView.tableView.reloadData()
    }
}
