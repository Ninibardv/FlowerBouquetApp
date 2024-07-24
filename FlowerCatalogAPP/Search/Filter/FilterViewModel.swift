//
//  FilterViewModel.swift
//  FlowerCatalogAPP
//
//  Created by Nini Bardavelidze on 23.07.24.
//

import Foundation
import Combine

// MARK: - FilterViewModel
final class FilterViewModel: ObservableObject {
    // MARK: - Published Properties
    @Published var selectedColor = Set<String>()
    @Published var filteredFlowers: [Flower] = []
    
    // MARK: - Data
    var flowers: [Flower] = []
    
    let colorOptions = ["წითელი", "ყვითელი", "იასამნისფერი", "ლურჯი", "ვარდისფერი", "თეთრი", "ნარინჯისფერი"]
    
    // MARK: - Filter Methods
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
    
    func toggleColor(_ color: String) {
        if selectedColor.contains(color) {
            selectedColor.remove(color)
        } else {
            selectedColor.insert(color)
        }
        applyFilters()
    }
}
 
