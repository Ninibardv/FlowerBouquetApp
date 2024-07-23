//
//  SearchViewController.swift
//  FlowerCatalogAPP
//
//  Created by Nini Bardavelidze on 17.07.24.
//

import UIKit
import SimpleNetworking

final class SearchViewController: UIViewController, UISearchBarDelegate, UICollectionViewDelegate, UICollectionViewDataSource {
    private var flowers: [Flower] = []
    private var filteredFlowers: [Flower] = []

    private let titleLabel: UILabel = {
        let label = UILabel()
        label.text = "ძიება"
        label.font = UIFont.boldSystemFont(ofSize: 24)
        label.translatesAutoresizingMaskIntoConstraints = false
        label.textAlignment = .center
        label.textColor = .black
        return label
    }()
    
    private let searchBar: UISearchBar = {
        let searchBar = UISearchBar()
        searchBar.placeholder = "მოძებნე ყვავილები"
        searchBar.searchTextField.font = UIFont.systemFont(ofSize: 18, weight: .bold)
        searchBar.searchBarStyle = .minimal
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
    
    private let collectionView: UICollectionView = {
        let layout = UICollectionViewFlowLayout()
        layout.sectionInset = UIEdgeInsets(top: 20, left: 20, bottom: 20, right: 20)
        layout.itemSize = CGSize(width: 180, height: 240)
        layout.minimumLineSpacing = 20
        layout.minimumInteritemSpacing = 10
        let collectionView = UICollectionView(frame: .zero, collectionViewLayout: layout)
        collectionView.translatesAutoresizingMaskIntoConstraints = false
        collectionView.register(FlowerCardCell.self, forCellWithReuseIdentifier: FlowerCardCell.reuseIdentifier)
        collectionView.backgroundColor = .white
        return collectionView
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white
        searchBar.delegate = self
        collectionView.delegate = self
        collectionView.dataSource = self
        filterButton.addAction(UIAction { [weak self] _ in
            self?.filterButtonTapped()
        }, for: .touchUpInside)
        setupUI()
        fetchFlowers()
    }
    
    private func setupUI() {
        view.addSubview(titleLabel)
        view.addSubview(searchBar)
        view.addSubview(filterButton)
        view.addSubview(collectionView)
        
        NSLayoutConstraint.activate([
            titleLabel.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: -50),
            titleLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            
            searchBar.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 40),
            searchBar.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            searchBar.trailingAnchor.constraint(equalTo: filterButton.leadingAnchor, constant: -10),
            searchBar.heightAnchor.constraint(equalToConstant: 50),
            
            filterButton.centerYAnchor.constraint(equalTo: searchBar.centerYAnchor),
            filterButton.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            filterButton.widthAnchor.constraint(equalToConstant: 35),
            filterButton.heightAnchor.constraint(equalToConstant: 35),
            
            collectionView.topAnchor.constraint(equalTo: searchBar.bottomAnchor, constant: 20),
            collectionView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            collectionView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            collectionView.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])
    }
    
    private func fetchFlowers() {
        NetworkService.shared.getData(urlString: "https://mocki.io/v1/58abc14f-3022-4d56-8b41-656c5104c21f") { [weak self] (result: Result<[Flower], Error>) in
            switch result {
            case .success(let modelData):
                DispatchQueue.main.async {
                    self?.flowers = modelData
                    self?.filteredFlowers = modelData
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
            filteredFlowers = flowers.filter {
                $0.name.lowercased().contains(searchText.lowercased()) ||
                $0.details.lowercased().contains(searchText.lowercased())
            }
        }
        collectionView.reloadData()
    }
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return filteredFlowers.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: FlowerCardCell.reuseIdentifier, for: indexPath) as! FlowerCardCell
        let flower = filteredFlowers[indexPath.item]
        cell.configure(with: flower)
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        let flower = filteredFlowers[indexPath.item]
        let detailsVC = FlowerDetailsViewController(flower: flower)
        navigationController?.pushViewController(detailsVC, animated: true)
    }
    
    private func filterButtonTapped() {
        let filterVC = FilterViewController()
        filterVC.delegate = self
        navigationController?.pushViewController(filterVC, animated: true)
    }
}

extension SearchViewController: FilterViewControllerDelegate {
    func applyFilters(color: [String]) {
        filteredFlowers = flowers.filter { flower in
            color.isEmpty || color.contains(flower.color)
        }
        collectionView.reloadData()
    }
}













