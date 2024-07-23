//
//  CustomCardView.swift
//  FlowerCatalogAPP
//
//  Created by Nini Bardavelidze on 16.07.24.
//

import SwiftUI

struct CustomCardView: View {
    var title: String
    var imageName: String
    var destination: AnyView

    var body: some View {
            NavigationLink(destination: destination) {
                ZStack {
                    RoundedRectangle(cornerRadius: 10)
                        .fill(Color.white)
                        .shadow(color: Color.pink.opacity(0.2), radius: 4, x: 0, y: 2)
                        .overlay(
                            RoundedRectangle(cornerRadius: 10)
                                .stroke(Color.black.opacity(0.1), lineWidth: 1)
                                .shadow(color: Color.black.opacity(0.3), radius: 3, x: 3, y: 3)
                                .clipShape(
                                    RoundedRectangle(cornerRadius: 10)
                                )
                                .shadow(color: Color.white.opacity(0.5), radius: 3, x: -3, y: -3)
                                .clipShape(
                                    RoundedRectangle(cornerRadius: 10)
                                )
                        )

                VStack {
                    Image(imageName)
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .frame(width: 80, height: 80)
                        .padding(.bottom, 8)

                    Text(title)
                        .font(.body)
                        .fontWeight(.bold)
                        .foregroundColor(.black)
                        .lineLimit(3)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal, 4)
                        .fixedSize(horizontal: false, vertical: true)
                }
                .padding()
            }
            .frame(maxWidth: .infinity)
        }
    }
}

struct CustomCardView_Previews: PreviewProvider {
    static var previews: some View {
        CustomCardView(title: "თაიგულის მოვლის ხრიკები",  imageName: "FlowerCareTips", destination: AnyView(EmptyView()))
            .previewLayout(.sizeThatFits)
            .padding()
    }
}



