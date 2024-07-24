//
//  SectionHeaderView.swift
//  FlowerCatalogAPP
//
//  Created by Nini Bardavelidze on 14.07.24.
//

import SwiftUI

// MARK: - SectionHeaderView
struct SectionHeaderView: View {
    let title: String
    let action: () -> Void

    var body: some View {
        HStack {
            Text(title)
                .font(.title2)
                .fontWeight(.bold)
            Spacer()
            Button(action: action) {
                Text("მეტის ნახვა")
                    .foregroundColor(.pink)
            }
        }
        .padding(.horizontal)
    }
}

// MARK: - PopularSectionHeaderView
struct PopularSectionHeaderView: View {
    var title: String

    var body: some View {
        HStack {
            Text(title)
                .font(.title2)
                .fontWeight(.bold)
            Spacer()
            NavigationLink(destination: PopularViewControllerRepresentable()) {
                Text("მეტის ნახვა")
                    .foregroundColor(.pink)
            }
        }
        .padding(.horizontal)
    }
}



