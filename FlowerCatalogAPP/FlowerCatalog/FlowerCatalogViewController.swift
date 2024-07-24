//
//  FlowerCatalogViewController.swift
//  FlowerCatalogAPP
//
//  Created by Nini Bardavelidze on 14.07.24.
//

import UIKit
import SimpleNetworking

final class FlowerCatalogViewController: UIViewController {
    private var flowers: [Flower] = []
    private let collectionView: UICollectionView = {
        let layout = UICollectionViewFlowLayout()
        layout.itemSize = CGSize(width: (UIScreen.main.bounds.width - 60) / 2, height: 260)
        layout.minimumLineSpacing = 20
        layout.minimumInteritemSpacing = 20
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
        collectionView.register(FlowerCardCell.self, forCellWithReuseIdentifier: FlowerCardCell.reuseIdentifier)
        setupUI()
        fetchData()
    }

    // MARK: - Setup UI
    private func setupUI() {
        let titleLabel = UILabel()
        titleLabel.text = "ყვავილების კატალოგი"
        titleLabel.font = UIFont.boldSystemFont(ofSize: 24)
        titleLabel.translatesAutoresizingMaskIntoConstraints = false
        titleLabel.textAlignment = .center
        titleLabel.textColor = .black
        
        view.addSubview(titleLabel)
        view.addSubview(collectionView)
        
        NSLayoutConstraint.activate([
            titleLabel.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: -20),
            titleLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            titleLabel.heightAnchor.constraint(equalToConstant: 30),
            
            collectionView.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 40),
            collectionView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            collectionView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            collectionView.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])
    }

    // MARK: - Fetch Data
    private func fetchData() {
        NetworkService.shared.getData(urlString: "https://mocki.io/v1/58abc14f-3022-4d56-8b41-656c5104c21f") { [weak self] (result: Result<[Flower], Error>) in
            switch result {
            case .success(let modelData):
                DispatchQueue.main.async {
                    self?.flowers = modelData
                    self?.collectionView.reloadData()
                }
            case .failure(let error):
                print(error)
            }
        }
    }
}

// MARK: - UICollectionViewDataSource, UICollectionViewDelegate
extension FlowerCatalogViewController: UICollectionViewDataSource, UICollectionViewDelegate {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return flowers.count
    }

    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: FlowerCardCell.reuseIdentifier, for: indexPath) as! FlowerCardCell
        let flower = flowers[indexPath.item]
        cell.configure(with: flower)
        return cell
    }

    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        let flower = flowers[indexPath.item]
        let viewModel = FlowerDetailsViewModel(flower: flower)
        let detailsVC = FlowerDetailsViewController(viewModel: viewModel)
        navigationController?.pushViewController(detailsVC, animated: true)
    }
}










