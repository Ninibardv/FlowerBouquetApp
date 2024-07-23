//
//  CareTipsViewModel.swift
//  FlowerCatalogAPP
//
//  Created by Nini Bardavelidze on 14.07.24.
//

import SwiftUI
import Combine
import SimpleNetworking

// MARK: - CareTipsViewModel
final class CareTipsViewModel: ObservableObject {
    @Published var careTips: [CareTip] = []
    private var cancellables = Set<AnyCancellable>()
    private let urlString = "https://mocki.io/v1/2be926a8-0019-4ae6-9010-d201cd470b2b"

    init() {
        fetchCareTips()
    }

    private func fetchCareTips() {
        NetworkService.shared.getData(urlString: urlString) { [weak self] (result: Result<[CareTip], Error>) in
            switch result {
            case .success(let careTips):
                DispatchQueue.main.async {
                    self?.careTips = careTips
                }
            case .failure(let error):
                print("Error fetching care tips: \(error)")
            }
        }
    }
}

