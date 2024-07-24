//
//  FilterViewControllerDelegate.swift
//  FlowerCatalogAPP
//
//  Created by Nini Bardavelidze on 24.07.24.
//


import Foundation

// MARK: - FilterViewControllerDelegate
protocol FilterViewControllerDelegate: AnyObject {
    func applyFilters(color: [String])
}
