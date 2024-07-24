//
//  HomeViewModel.swift
//  FlowerCatalogAPP
//
//  Created by Nini Bardavelidze on 24.07.24.
//

import Foundation
import Combine

// MARK: - FlowerViewModel
final class HomeViewModel: ObservableObject {
    @Published var flowers: [Flower] = []
    @Published var popularFlowers: [Flower] = []
    
    func fetchFlowers() {
    }
    func fetchPopularFlowers() {
    }
}

