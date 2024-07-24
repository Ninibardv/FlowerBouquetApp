//
//  HomeView.swift
//  FlowerCatalogAPP
//
//  Created by Nini Bardavelidze on 14.07.24.
//

import SwiftUI

// MARK: - HomeView
struct HomeView: View {
    @ObservedObject var flowerVM = FlowerViewModel()
    @ObservedObject var shopVM = ShopsViewModel()
    @Binding var selectedIndex: Int
    
    @State private var selectedFlower: Flower?
    @State private var showingDetails = false
    @State private var showingPopular = false
    @State private var showingSearch = false
    @State private var showingRandomFlowerPicker = false
    @State private var showingFlowerCareTips = false

    var body: some View {
        NavigationView {
            ScrollView {
                VStack(alignment: .leading) {
                    // MARK: - Header
                    HStack {
                        Image("logo")
                            .resizable()
                            .frame(width: 70, height: 70)
                        
                        Text("Bloom Blossom")
                            .font(.title)
                            .fontWeight(.bold)
                            .foregroundColor(Color(hex: "#FE6D98"))
                            .padding()
                        
                        Spacer()
                    }
                    .padding(.horizontal)
                    Spacer().frame(height: 35)
                    
                    // MARK: - Search Bar
                    HStack {
                        Text("იპოვე იდეალური ყვავილი შენთვის")
                            .font(.title)
                            .bold()
                        Spacer()
                        NavigationLink(destination: SearchViewControllerRepresentable()) {
                            Image(systemName: "magnifyingglass")
                                .resizable()
                                .frame(width: 24, height: 24)
                                .foregroundColor(.black)
                        }
                    }
                    .padding([.leading, .trailing, .bottom])
                    .padding(.bottom, 10)

                    // MARK: - Catalog Section
                    SectionHeaderView(title: "ყვავილების კატალოგი") {
                        selectedIndex = 1
                    }
                    .padding(.leading, 1)
                    .padding(.trailing, 1)
                    .padding(.top, 5)

                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 20) {
                            ForEach(flowerVM.flowers) { flower in
                                FlowerCardView(flower: flower)
                                    .onTapGesture {
                                        selectedFlower = flower
                                        showingDetails = true
                                    }
                            }
                        }
                        .padding(.horizontal)
                    }

                    // MARK: - Flower Petal Game
                    FlowerPetalGameCardView()
                        .contentShape(Rectangle())
                        .onTapGesture {
                            selectedIndex = 2
                        }
                        .padding(.horizontal)
                        .padding(.vertical, 25)

                    // MARK: - Popular Section
                    SectionHeaderView(title: "პოპულარული") {
                        showingPopular = true
                    }
                    .padding(.leading, 1)
                    .padding(.trailing, 1)
                    .padding(.top, 20)
                    
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 20) {
                            ForEach(flowerVM.popularFlowers) { flower in
                                FlowerCardView(flower: flower)
                                    .onTapGesture {
                                        selectedFlower = flower
                                        showingDetails = true
                                    }
                            }
                        }
                        .padding(.horizontal, 20)
                    }

                    // MARK: - Care Tips and Random Picker
                    HStack {
                        CustomCardView(
                            title: "თაიგულის მოვლის ხრიკები",
                            imageName: "FlowerCareTips",
                            destination: AnyView(FlowerCareTipsViewControllerRepresentable())
                        )
                        CustomCardView(
                            title: "თაიგულის ამომრჩევი",
                            imageName: "FlowerGenerator",
                            destination: AnyView(RandomFlowerPickerViewControllerRepresentable())
                        )
                    }
                    .padding(.horizontal)
                    .padding(.vertical, 25)

                    // MARK: - Shops Section
                    SectionHeaderView(title: "მაღაზიები") {
                        selectedIndex = 3
                    }
                    .padding(.leading, 1)
                    .padding(.trailing, 1)
                    .padding(.top, 20)

                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 20) {
                            ForEach(shopVM.stores) { store in
                                RecommendedShopsCardView(store: store)
                                    .onTapGesture {
                                        selectedIndex = 3
                                    }
                            }
                        }
                        .padding(.horizontal)
                    }
                }
                .padding(.bottom, 10)
            }
            .navigationBarHidden(true)
            .background(
                VStack {
                    if let flower = selectedFlower {
                        NavigationLink(
                            destination: FlowerDetailsViewControllerRepresentable(flower: flower),
                            isActive: $showingDetails,
                            label: { EmptyView() }
                        )
                    }
                }
            )
            .sheet(isPresented: $showingPopular) {
                PopularViewControllerRepresentable()
                    .edgesIgnoringSafeArea(.all)
            }
        }
    }
}

// MARK: - HomeView_Previews
struct HomeView_Previews: PreviewProvider {
    static var previews: some View {
        MainTabView()
    }
}
























