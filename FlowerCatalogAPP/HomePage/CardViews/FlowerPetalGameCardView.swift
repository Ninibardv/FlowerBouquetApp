//
//  FlowerPetalGameCardView.swift
//  FlowerCatalogAPP
//
//  Created by Nini Bardavelidze on 14.07.24.
//

import SwiftUI

// MARK: - FlowerPetalGameCardView
struct FlowerPetalGameCardView: View {
    var body: some View {
        ZStack {
            // MARK: - Background Gradient
            LinearGradient(gradient: Gradient(colors: [Color(hex: "#FE6D98").opacity(0.77), Color(hex: "#F9D6F1")]), startPoint: .top, endPoint: .bottom)
                .cornerRadius(8)
            
            HStack {
                VStack(alignment: .leading, spacing: 15) {
                    // MARK: - Title
                    Text("ყვავილის თამაში")
                        .font(.title2)
                        .fontWeight(.bold)
                        .foregroundColor(.black)
                    
                    // MARK: - Description
                    VStack(alignment: .leading, spacing: 5) {
                        Text("სცადე შენი ბედი,")
                        Text("გიჭირს საჩუქრის არჩევა?")
                        Text("ვაჩუქო? არ ვაჩუქო?")
                    }
                    .font(.subheadline)
                    .foregroundColor(.black)
                    .fixedSize(horizontal: false, vertical: true)
                }
                .padding(.top, 10)
                .padding(.leading, 20)
                
                Spacer()
                
                // MARK: - Image
                Image("daisy")
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(width: 140, height: 200)
                    .padding(.trailing, 1)
                    .padding(.bottom, -40)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}












