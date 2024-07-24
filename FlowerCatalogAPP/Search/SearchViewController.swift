//
//  SearchViewController.swift
//  FlowerCatalogAPP
//
//  Created by Nini Bardavelidze on 17.07.24.
//

import UIKit
import Combine

// MARK: - SearchViewController
final class SearchViewController: UIViewController, UISearchBarDelegate, UICollectionViewDelegate, UICollectionViewDataSource {
    // MARK: - Properties
    private var viewModel = SearchViewModel()
    private var cancellables = Set<AnyCancellable>()
    private let searchView = SearchView()

    // MARK: - Lifecycle
    override func loadView() {
        view = searchView
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        setupBindings()
        fetchFlowers()
    }

    // MARK: - UI Setup
    private func setupUI() {
        searchView.searchBar.delegate = self
        searchView.collectionView.delegate = self
        searchView.collectionView.dataSource = self
        searchView.filterButton.addAction(UIAction { [weak self] _ in
            self?.filterButtonTapped()
        }, for: .touchUpInside)
    }

    // MARK: - Bindings
    private func setupBindings() {
        viewModel.$filteredFlowers
            .receive(on: DispatchQueue.main)
            .sink { [weak self] _ in
                self?.searchView.collectionView.reloadData()
            }
            .store(in: &cancellables)
    }

    // MARK: - Data Fetching
    private func fetchFlowers() {
        viewModel.fetchFlowers()
    }

    // MARK: - Collection View Data Source
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return viewModel.filteredFlowers.count
    }

    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: FlowerCardCell.reuseIdentifier, for: indexPath) as! FlowerCardCell
        let flower = viewModel.filteredFlowers[indexPath.item]
        cell.configure(with: flower)
        return cell
    }

    // MARK: - Collection View Delegate
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        let flower = viewModel.filteredFlowers[indexPath.item]
        let detailsViewModel = FlowerDetailsViewModel(flower: flower)
        let detailsVC = FlowerDetailsViewController(viewModel: detailsViewModel)
        navigationController?.pushViewController(detailsVC, animated: true)
    }

    // MARK: - Filter Button Action
    private func filterButtonTapped() {
        let filterVC = FilterViewController()
        filterVC.delegate = self
        navigationController?.pushViewController(filterVC, animated: true)
    }

    // MARK: - UISearchBarDelegate
    func searchBar(_ searchBar: UISearchBar, textDidChange searchText: String) {
        viewModel.filterFlowers(by: searchText)
    }
}

// MARK: - FilterViewControllerDelegate
extension SearchViewController: FilterViewControllerDelegate {
    func applyFilters(color: [String]) {
        viewModel.applyFilters(color: color)
    }
}



















