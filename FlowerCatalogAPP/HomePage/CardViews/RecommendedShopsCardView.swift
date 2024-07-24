//
//  RecommendedShopsCardView.swift
//  FlowerCatalogAPP
//
//  Created by Nini Bardavelidze on 14.07.24.
//

import SwiftUI

// MARK: - RecommendedShopsCardView
struct RecommendedShopsCardView: View {
    var store: Store

    var body: some View {
        VStack(alignment: .leading) {
            // MARK: - Store Image
            if let url = URL(string: store.picture) {
                AsyncImage(url: url) { phase in
                    switch phase {
                    case .empty:
                        ProgressView()
                    case .success(let image):
                        image
                            .resizable()
                            .aspectRatio(contentMode: .fill)
                            .frame(width: 150, height: 150)
                            .cornerRadius(10)
                    case .failure:
                        Image(systemName: "photo")
                            .resizable()
                            .aspectRatio(contentMode: .fill)
                            .frame(width: 150, height: 150)
                            .cornerRadius(10)
                    @unknown default:
                        EmptyView()
                    }
                }
            } else {
                Image(systemName: "photo")
                    .resizable()
                    .aspectRatio(contentMode: .fill)
                    .frame(width: 150, height: 150)
                    .cornerRadius(10)
            }

            // MARK: - Store Information
            VStack(alignment: .leading) {
                Text(store.name)
                    .font(.headline)
                    .fontWeight(.bold)
                    .lineLimit(1)
                    .minimumScaleFactor(1)
                    .padding(.top, 5)
                
                Text(store.address)
                    .font(.body)
                    .foregroundColor(.gray)
                    .lineLimit(2)
                    .minimumScaleFactor(0.8)
                    .padding(.top, -1)
            }
        }
        .frame(width: 150)
        .padding(.vertical)
    }
}









