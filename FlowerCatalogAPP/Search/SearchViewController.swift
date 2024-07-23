//
//  SearchViewController.swift
//  FlowerCatalogAPP
//
//  Created by Nini Bardavelidze on 17.07.24.
//

import UIKit
import SimpleNetworking

final class SearchViewController: UIViewController, UISearchBarDelegate, UITableViewDelegate, UITableViewDataSource {
    private var flowers: [Flower] = []
    private var filteredFlowers: [Flower] = []
    
    private let searchBar: UISearchBar = {
        let searchBar = UISearchBar()
        searchBar.placeholder = "მოძებნე ყვავილები"
        searchBar.searchTextField.font = UIFont.systemFont(ofSize: 18, weight: .bold)
        searchBar.translatesAutoresizingMaskIntoConstraints = false
        return searchBar
    }()
    
    private let filterButton: UIButton = {
        let button = UIButton(type: .system)
        button.setImage(UIImage(systemName: "slider.horizontal.3"), for: .normal)
        button.tintColor = .systemPink
        button.translatesAutoresizingMaskIntoConstraints = false
        return button
    }()
    
    private let tableView: UITableView = {
        let tableView = UITableView()
        tableView.translatesAutoresizingMaskIntoConstraints = false
        return tableView
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white
        searchBar.delegate = self
        tableView.delegate = self
        tableView.dataSource = self
        tableView.register(UITableViewCell.self, forCellReuseIdentifier: "cell")
        filterButton.addAction(UIAction { [weak self] _ in
            self?.filterButtonTapped()
        }, for: .touchUpInside)
        setupUI()
        fetchFlowers()
    }
    
    private func setupUI() {
        view.addSubview(searchBar)
        view.addSubview(filterButton)
        view.addSubview(tableView)
        
        NSLayoutConstraint.activate([
            searchBar.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 10),
            searchBar.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            searchBar.trailingAnchor.constraint(equalTo: filterButton.leadingAnchor, constant: 1),
            searchBar.heightAnchor.constraint(equalToConstant: 50),
            
            filterButton.centerYAnchor.constraint(equalTo: searchBar.centerYAnchor),
            filterButton.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            filterButton.widthAnchor.constraint(equalToConstant: 30),
            filterButton.heightAnchor.constraint(equalToConstant: 30),
            
            tableView.topAnchor.constraint(equalTo: searchBar.bottomAnchor, constant: 10),
            tableView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            tableView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            tableView.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])
    }
    
    private func fetchFlowers() {
        NetworkService.shared.getData(urlString: "https://mocki.io/v1/58abc14f-3022-4d56-8b41-656c5104c21f") { [weak self] (result: Result<[Flower], Error>) in
            switch result {
            case .success(let modelData):
                DispatchQueue.main.async {
                    self?.flowers = modelData
                    self?.filteredFlowers = modelData
                    self?.tableView.reloadData()
                }
            case .failure(let error):
                print(error)
            }
        }
    }
    
    func searchBar(_ searchBar: UISearchBar, textDidChange searchText: String) {
        if searchText.isEmpty {
            filteredFlowers = flowers
        } else {
            filteredFlowers = flowers.filter { $0.name.lowercased().contains(searchText.lowercased()) }
        }
        tableView.reloadData()
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return filteredFlowers.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "cell", for: indexPath)
        let flower = filteredFlowers[indexPath.row]
        cell.textLabel?.text = flower.name
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
        let flower = filteredFlowers[indexPath.row]
        let detailsVC = FlowerDetailsViewController(flower: flower)
        navigationController?.pushViewController(detailsVC, animated: true)
    }
    
    private func filterButtonTapped() {
        print("Filter button tapped")
    }
}




