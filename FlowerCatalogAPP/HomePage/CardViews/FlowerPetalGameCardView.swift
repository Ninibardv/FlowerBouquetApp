//
//  FlowerPetalGameCardView.swift
//  FlowerCatalogAPP
//
//  Created by Nini Bardavelidze on 14.07.24.
//

import SwiftUI

struct FlowerPetalGameCardView: View {
    var body: some View {
        ZStack {
            LinearGradient(gradient: Gradient(colors: [Color(hex: "#FE6D98").opacity(0.77), Color(hex: "#F9D6F1")]), startPoint: .top, endPoint: .bottom)
                .cornerRadius(8)
            
            HStack {
                VStack(alignment: .leading, spacing: 15) {
                    Text("ყვავილის თამაში")
                        .font(.title2)
                        .fontWeight(.bold)
                        .foregroundColor(.black)
                    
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

struct FlowerPetalGameCardView_Previews: PreviewProvider {
    static var previews: some View {
        FlowerPetalGameCardView()
    }
}










