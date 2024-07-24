//
//  UIViewControllerRepresentable.swift
//  FlowerCatalogAPP
//
//  Created by Nini Bardavelidze on 20.07.24.
//

import SwiftUI
import UIKit

struct FlowerCatalogViewControllerRepresentable: UIViewControllerRepresentable {
    func makeUIViewController(context: Context) -> UINavigationController {
        let catalogVC = FlowerCatalogViewController()
        let navigationController = UINavigationController(rootViewController: catalogVC)
        return navigationController
    }

    func updateUIViewController(_ uiViewController: UINavigationController, context: Context) {
    }
}

struct RecommendedShopsViewControllerRepresentable: UIViewControllerRepresentable {
    func makeUIViewController(context: Context) -> UINavigationController {
        let catalogVC = RecommendedShopsViewController()
        let navigationController = UINavigationController(rootViewController: catalogVC)
        return navigationController
    }

    func updateUIViewController(_ uiViewController: UINavigationController, context: Context) {
    }
}

struct PopularViewControllerRepresentable: UIViewControllerRepresentable {
    func makeUIViewController(context: Context) -> UINavigationController {
        let popularVC = PopularViewController()
        let navigationController = UINavigationController(rootViewController: popularVC)
        return navigationController
    }

    func updateUIViewController(_ uiViewController: UINavigationController, context: Context) {
    }
}

struct FlowerDetailsViewControllerRepresentable: UIViewControllerRepresentable {
    var flower: Flower
    
    func makeUIViewController(context: Context) -> FlowerDetailsViewController {
        let viewModel = FlowerDetailsViewModel(flower: flower)
        let detailsVC = FlowerDetailsViewController(viewModel: viewModel)
        return detailsVC
    }

    func updateUIViewController(_ uiViewController: FlowerDetailsViewController, context: Context) {
    }
}

struct SearchViewControllerRepresentable: UIViewControllerRepresentable {
    func makeUIViewController(context: Context) -> SearchViewController {
        return SearchViewController()
    }

    func updateUIViewController(_ uiViewController: SearchViewController, context: Context) {}
}

struct RandomFlowerPickerViewControllerRepresentable: UIViewControllerRepresentable {
    func makeUIViewController(context: Context) -> RandomFlowerPickerViewController {
        return RandomFlowerPickerViewController()
    }

    func updateUIViewController(_ uiViewController: RandomFlowerPickerViewController, context: Context) {}
}

struct FlowerCareTipsViewControllerRepresentable: UIViewControllerRepresentable {
    func makeUIViewController(context: Context) -> UINavigationController {
        let careTipsVC = FlowerCareTipsViewController()
        let navigationController = UINavigationController(rootViewController: careTipsVC)
        return navigationController
    }

    func updateUIViewController(_ uiViewController: UINavigationController, context: Context) {}
}


