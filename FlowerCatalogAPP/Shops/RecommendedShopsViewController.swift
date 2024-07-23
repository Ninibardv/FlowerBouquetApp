//
//  ReccomendedShopsViewController.swift
//  FlowerCatalogAPP
//
//  Created by Nini Bardavelidze on 21.07.24.
//

import UIKit
import SimpleNetworking
import SwiftUI

class RecommendedShopsViewController: UIViewController {
    private var stores: [Store] = []
    private let collectionView: UICollectionView = {
        let layout = UICollectionViewFlowLayout()
        layout.itemSize = CGSize(width: UIScreen.main.bounds.width - 40, height: 315)
        layout.minimumLineSpacing = 40
        layout.minimumInteritemSpacing = 10
        let collectionView = UICollectionView(frame: .zero, collectionViewLayout: layout)
        collectionView.translatesAutoresizingMaskIntoConstraints = false
        collectionView.backgroundColor = .white
        return collectionView
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white
        collectionView.dataSource = self
        collectionView.delegate = self
        collectionView.register(RecommendedShopsCell.self, forCellWithReuseIdentifier: RecommendedShopsCell.reuseIdentifier)
        setupUI()
        fetchData()
    }

    private func setupUI() {
        let titleLabel = UILabel()
        titleLabel.text = "რეკომენდირებული მაღაზიები"
        titleLabel.font = UIFont.boldSystemFont(ofSize: 24)
        titleLabel.translatesAutoresizingMaskIntoConstraints = false
        titleLabel.textAlignment = .center
        titleLabel.textColor = .black

        view.addSubview(titleLabel)
        view.addSubview(collectionView)
        
        NSLayoutConstraint.activate([
            titleLabel.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: -15),
            titleLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            titleLabel.heightAnchor.constraint(equalToConstant: 30),
            
            collectionView.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 40),
            collectionView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            collectionView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            collectionView.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])
    }

    private func fetchData() {
        NetworkService.shared.getData(urlString: "https://mocki.io/v1/caa37677-ce9f-48ef-94a3-1754b7efdf63") { [weak self] (result: Result<StoreResponse, Error>) in
            switch result {
            case .success(let storeResponse):
                DispatchQueue.main.async {
                    self?.stores = storeResponse.Store
                    self?.collectionView.reloadData()
                }
            case .failure(let error):
                print(error)
            }
        }
    }
}

extension RecommendedShopsViewController: UICollectionViewDataSource, UICollectionViewDelegate {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return stores.count
    }

    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: RecommendedShopsCell.reuseIdentifier, for: indexPath) as! RecommendedShopsCell
        let store = stores[indexPath.item]
        cell.configure(with: store)
        return cell
    }
}

