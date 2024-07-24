//
//  SearchViewModel.swift
//  FlowerCatalogAPP
//
//  Created by Nini Bardavelidze on 24.07.24.
//

import Foundation
import Combine
import SimpleNetworking

// MARK: - SearchViewModel
final class SearchViewModel: ObservableObject {
    // MARK: - Properties
    @Published var flowers: [Flower] = []
    @Published var filteredFlowers: [Flower] = []

    private var cancellables = Set<AnyCancellable>()

    // MARK: - Fetch Flowers
    func fetchFlowers() {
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

    // MARK: - Filter Flowers
    func filterFlowers(by searchText: String) {
        if searchText.isEmpty {
            filteredFlowers = flowers
        } else {
            filteredFlowers = flowers.filter {
                $0.name.lowercased().contains(searchText.lowercased()) ||
                $0.details.lowercased().contains(searchText.lowercased())
            }
        }
    }

    func applyFilters(color: [String]) {
        filteredFlowers = flowers.filter { flower in
            color.isEmpty || color.contains { selectedColor in
                flower.color.localizedCaseInsensitiveContains(selectedColor)
            }
        }
    }
}
