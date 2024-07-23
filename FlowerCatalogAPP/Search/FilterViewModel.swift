//
//  FilterViewModel.swift
//  FlowerCatalogAPP
//
//  Created by Nini Bardavelidze on 23.07.24.
//

import Foundation

class FilterViewModel {
    var flowers: [Flower] = []
    var filteredFlowers: [Flower] = []
    
    var selectedOccasion: Set<String> = []
    var selectedColor: Set<String> = []
    var selectedType: Set<String> = []
    
    func applyFilters() {
        filteredFlowers = flowers.filter { flower in
            var isMatching = true
            
            
            if !selectedColor.isEmpty {
                isMatching = isMatching && selectedColor.contains(flower.color)
            }
            
            return isMatching
        }
    }
    
    func resetFilters() {
        selectedColor.removeAll()
    }
}
