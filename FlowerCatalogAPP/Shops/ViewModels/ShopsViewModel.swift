//
//  ShopsViewModel.swift
//  FlowerCatalogAPP
//
//  Created by Nini Bardavelidze on 14.07.24.
//

import SwiftUI
import Combine
import SimpleNetworking

// MARK: - ShopsViewModel
final class ShopsViewModel: ObservableObject {
    @Published var stores: [Store] = []
    private var cancellables = Set<AnyCancellable>()
    private let urlString = "https://mocki.io/v1/caa37677-ce9f-48ef-94a3-1754b7efdf63"

    init() {
        fetchStores()
    }

    private func fetchStores() {
        NetworkService.shared.getData(urlString: urlString) { [weak self] (result: Result<StoreResponse, Error>) in
            switch result {
            case .success(let storeResponse):
                DispatchQueue.main.async {
                    self?.stores = storeResponse.Store
                }
            case .failure(let error):
                print("Error fetching stores: \(error)")
            }
        }
    }
}



