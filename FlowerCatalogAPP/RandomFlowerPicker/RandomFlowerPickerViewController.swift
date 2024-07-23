//
//  RandomFlowerPickerViewController.swift
//  FlowerCatalogAPP
//
//  Created by Nini Bardavelidze on 16.07.24.
//

import UIKit
import Combine

final class RandomFlowerPickerViewController: UIViewController {
    private var flowerVM = FlowerViewModel()
    private var cancellables = Set<AnyCancellable>()
    
    private let collectionView: UICollectionView = {
        let layout = UICollectionViewFlowLayout()
        layout.itemSize = CGSize(width: UIScreen.main.bounds.width - 40, height: UIScreen.main.bounds.height - 200)
        layout.minimumLineSpacing = 0
        layout.minimumInteritemSpacing = 0
        let collectionView = UICollectionView(frame: .zero, collectionViewLayout: layout)
        collectionView.translatesAutoresizingMaskIntoConstraints = false
        collectionView.isScrollEnabled = false
        collectionView.backgroundColor = UIColor(hex: "#F8E2E8")
        return collectionView
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = UIColor(hex: "#F8E2E8")
        setupNavigation()
        setupUI()
        setupBindings()
        flowerVM.fetchFlowers()
    }
    
    private func setupNavigation() {
        let backButton = CombineButton(type: .system)
        backButton.setImage(UIImage(systemName: "chevron.backward"), for: .normal)
        backButton.tintColor = .systemPink
        navigationItem.leftBarButtonItem = UIBarButtonItem(customView: backButton)
        
        backButton.tapPublisher
            .sink { [weak self] in
                self?.navigationController?.popViewController(animated: true)
            }
            .store(in: &cancellables)
    }
    
    private func setupUI() {
        view.addSubview(collectionView)
        collectionView.delegate = self
        collectionView.dataSource = self
        collectionView.register(RandomFlowerPickerCell.self, forCellWithReuseIdentifier: RandomFlowerPickerCell.reuseIdentifier)
        
        setupConstraints()
    }
    
    private func setupBindings() {
        flowerVM.$randomFlower
            .receive(on: DispatchQueue.main)
            .sink { [weak self] flower in
                self?.collectionView.reloadData()
            }
            .store(in: &cancellables)
    }
    
    private func setupConstraints() {
        NSLayoutConstraint.activate([
            collectionView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            collectionView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            collectionView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            collectionView.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])
    }
}

extension RandomFlowerPickerViewController: UICollectionViewDelegate, UICollectionViewDataSource {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return 1
    }

    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: RandomFlowerPickerCell.reuseIdentifier, for: indexPath) as! RandomFlowerPickerCell
        cell.configure(with: flowerVM.randomFlower)
        cell.onButtonTapped = { [weak self] in
            self?.flowerVM.pickRandomFlower()
        }
        cell.onSeeDetailsTapped = { [weak self] flower in
            let detailVC = FlowerDetailsViewController(flower: flower)
            self?.navigationController?.pushViewController(detailVC, animated: true)
        }
        return cell
    }
}













