//
//  MainTabView.swift
//  FlowerCatalogAPP
//
//  Created by Nini Bardavelidze on 14.07.24.
//

import SwiftUI

struct MainTabView: View {
    @StateObject private var flowerVM = FlowerViewModel()
    @StateObject private var shopVM = ShopsViewModel()
    @State private var selectedIndex: Int = 0

    var body: some View {
        TabView(selection: $selectedIndex) {
            HomeView(selectedIndex: $selectedIndex)
                .tabItem {
                    Label("მთავარი", systemImage: "house")
                }
                .tag(0)

            FlowerCatalogViewControllerRepresentable()
                .tabItem {
                    Label("კატალოგი", systemImage: "list.dash")
                }
                .tag(1)

            NavigationView {
                FlowerPetalGameView()
            }
            .tabItem {
                Label("თამაში", systemImage: "gamecontroller")
            }
            .tag(2)

            RecommendedShopsViewControllerRepresentable()
                .tabItem {
                    Label("მაღაზიები", systemImage: "bag")
                }
                .tag(3)
        }
        .tint(Color(hex: "#FE6D98"))
    }
}

struct MainTabView_Previews: PreviewProvider {
    static var previews: some View {
        MainTabView()
    }
}















