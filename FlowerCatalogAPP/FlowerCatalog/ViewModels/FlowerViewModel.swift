//
//  FlowerViewModel.swift
//  FlowerCatalogAPP
//
//  Created by Nini Bardavelidze on 14.07.24.
//

import Foundation
import SwiftUI
import Combine
import SimpleNetworking

// MARK: - FlowerViewModel
final class FlowerViewModel: ObservableObject {
    @Published var flowers: [Flower] = []
    @Published var popularFlowers: [Flower] = []
    @Published var randomFlower: Flower?
    var cancellables = Set<AnyCancellable>() // Changed from private to internal
    private let urlString = "https://mocki.io/v1/58abc14f-3022-4d56-8b41-656c5104c21f"
    
    init() {
        fetchFlowers()
    }
    
    func fetchFlowers() {
        NetworkService.shared.getData(urlString: urlString) { [weak self] (result: Result<[Flower], Error>) in
            switch result {
            case .success(let flowers):
                DispatchQueue.main.async {
                    self?.flowers = flowers
                    self?.popularFlowers = Array(flowers.prefix(10))
                }
            case .failure(let error):
                print("Error fetching flowers: \(error)")
            }
        }
    }
    
    func pickRandomFlower() {
        randomFlower = flowers.randomElement()
    }
}





