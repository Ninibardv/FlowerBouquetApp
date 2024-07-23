//
//  FlowerCardView.swift
//  FlowerCatalogAPP
//
//  Created by Nini Bardavelidze on 14.07.24.
//

import SwiftUI

// MARK: - FlowerCardView
struct FlowerCardView: View {
    var flower: Flower

    var body: some View {
        VStack(alignment: .leading) {
            if let url = URL(string: flower.picture) {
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

            VStack(alignment: .leading) {
                Text(flower.name)
                    .font(.headline)
                    .fontWeight(.bold)
                    .lineLimit(1)
                    .minimumScaleFactor(0.5)
                    .padding(.top, 5)
                
                Text(flower.details)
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

struct FlowerCardView_Previews: PreviewProvider {
    static var previews: some View {
        FlowerCardView(flower: Flower(id: 0, name: "Test Flower", details: "Details", lifespan: "1 week", color: "Red", length: "30cm", looksBestWith: "Lilies", picture: ""))
    }
}

