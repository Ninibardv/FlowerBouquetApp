//
//  CareTipsView.swift
//  FlowerCatalogAPP
//
//  Created by Nini Bardavelidze on 16.07.24.
//

import SwiftUI

struct CareTipsView: View {
    var body: some View {
        Text("Care Tips")
            .font(.largeTitle)
            .fontWeight(.bold)
            .padding()
        
        ScrollView {
            VStack(alignment: .leading, spacing: 10) {
                Text("Tip 1: Water regularly")
                Text("Tip 2: Place in sunlight")
            }
            .padding()
        }
        .navigationTitle("Care Tips")
        .navigationBarTitleDisplayMode(.inline)
    }
}

struct CareTipsView_Previews: PreviewProvider {
    static var previews: some View {
        CareTipsView()
    }
}
