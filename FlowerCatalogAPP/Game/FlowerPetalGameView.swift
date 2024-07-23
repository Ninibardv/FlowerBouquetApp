//
//  FlowerPetalGameView.swift
//  FlowerCatalogAPP
//
//  Created by Nini Bardavelidze on 14.07.24.
//

import SwiftUI
import SpriteKit

struct FlowerPetalGameView: View {
    @Environment(\.presentationMode) var presentationMode
    @State private var showTryAgainButton = false
    @State private var resultText = ""

    var scene: SKScene {
        let scene = FlowerPetalScene(showResult: { result in
            self.resultText = result
            self.showTryAgainButton = true
        })
        scene.size = UIScreen.main.bounds.size
        scene.scaleMode = .resizeFill
        return scene
    }

    var body: some View {
        VStack {
            Text("ყვავილების თამაში")
                .font(.title)
                .fontWeight(.bold)
                .foregroundColor(.white)
                .padding(.top, 60)
                .padding(.horizontal)
                .multilineTextAlignment(.center)

            Text("ვუყიდო თაიგული? თუ სხვა დროისთვის გადავდო?")
                .font(.title)
                .fontWeight(.bold)
                .foregroundColor(Color(hex: "#FE6D98"))
                .padding(.top, 20)
                .padding(.horizontal)
                .multilineTextAlignment(.center)

            Text("მოდი ვნახოთ თუ არის ყვავილები შენს მომავალში.")
                .font(.subheadline)
                .foregroundColor(Color(hex: "#FE6D98"))
                .padding(.top, 20)
                .padding(.horizontal)
                .multilineTextAlignment(.center)

            Spacer()

            SpriteView(scene: scene)
                .frame(width: UIScreen.main.bounds.width, height: UIScreen.main.bounds.height / 2)
                .background(Color.clear)

            Spacer()

            if showTryAgainButton {
                Text(resultText)
                    .font(.largeTitle)
                    .foregroundColor(.white)
                    .padding(.horizontal, 20)
                    .multilineTextAlignment(.center)
                    .padding(.bottom, 20)

                Button(action: {
                    self.showTryAgainButton = false
                    self.resultText = ""
                    let newScene = FlowerPetalScene(showResult: { result in
                        self.resultText = result
                        self.showTryAgainButton = true
                    })
                    newScene.size = UIScreen.main.bounds.size
                    newScene.scaleMode = .resizeFill
                }) {
                    Text("ცადე თავიდან")
                        .font(.headline)
                        .foregroundColor(.white)
                        .padding()
                        .background(Color.pink)
                        .cornerRadius(10)
                }
                .padding(.bottom, 50)
            }
        }
        .background(Color.daisyBackgroundColor)
        .edgesIgnoringSafeArea(.all)
        .navigationBarTitle("", displayMode: .inline)
    }
}

struct FlowerPetalGameView_Previews: PreviewProvider {
    static var previews: some View {
        NavigationView {
            FlowerPetalGameView()
        }
    }
}














