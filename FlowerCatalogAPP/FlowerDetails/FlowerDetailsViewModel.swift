//
//  FlowerDetailsViewModel.swift
//  FlowerCatalogAPP
//
//  Created by Nini Bardavelidze on 24.07.24.
//

import Foundation
import UIKit

// MARK: - FlowerDetailsViewModel
final class FlowerDetailsViewModel {
    // MARK: - Properties
    var flower: Flower
    
    var name: String { flower.name }
    var details: String { flower.details }
    var color: String { "ფერი: \(flower.color)" }
    var length: String { "სიმაღლე: \(flower.length)" }
    var looksBestWith: String { "კარგად გამოიყურება: \(flower.looksBestWith)" }
    var lifespan: String { "სიცოცხლის ხანგრძლივობა: \(flower.lifespan)" }
    var pictureURL: URL? { URL(string: flower.picture) }
    
    // MARK: - Initializer
    init(flower: Flower) {
        self.flower = flower
    }
    
    // MARK: - Fetch Image
    func fetchImage(completion: @escaping (UIImage?) -> Void) {
        guard let url = pictureURL else {
            completion(UIImage(systemName: "photo"))
            return
        }
        URLSession.shared.dataTask(with: url) { data, _, _ in
            if let data = data, let image = UIImage(data: data) {
                completion(image)
            } else {
                completion(UIImage(systemName: "photo"))
            }
        }.resume()
    }
}
