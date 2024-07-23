//
//  FlowerPedalGameViewModel.swift
//  FlowerCatalogAPP
//
//  Created by Nini Bardavelidze on 23.07.24.
//

import SpriteKit
import SwiftUI

class FlowerPetalScene: SKScene {
    private var petals: [SKSpriteNode] = []
    private var petalNodes: [SKNode] = []
    private let radius: CGFloat = 100
    private let showResult: (String) -> Void

    init(showResult: @escaping (String) -> Void) {
        self.showResult = showResult
        super.init(size: .zero)
    }

    required init?(coder aDecoder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    override func didMove(to view: SKView) {
        setupDaisy()
    }

    private func setupDaisy() {
        let daisyCenter = SKSpriteNode(imageNamed: "guli")
        daisyCenter.size = CGSize(width: 100, height: 100)
        daisyCenter.position = CGPoint(x: frame.midX, y: frame.midY)
        addChild(daisyCenter)
        
        let petalCount = Int.random(in: 18...22)
        let angleIncrement = CGFloat(360.0 / Double(petalCount))

        for i in 0..<petalCount {
            let angle = angleIncrement * CGFloat(i)
            let xOffset = radius * cos(angle * .pi / 180)
            let yOffset = radius * sin(angle * .pi / 180)

            let petal = SKSpriteNode(imageNamed: "petal1")
            petal.size = CGSize(width: 50, height: 100)
            petal.position = CGPoint(x: frame.midX + xOffset, y: frame.midY + yOffset)
            petal.zRotation = angle * .pi / 180 - .pi / 2
            petal.name = "petal\(i)"
            petals.append(petal)
            addChild(petal)
        }
    }

    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
        guard let touch = touches.first else { return }
        let location = touch.location(in: self)
        let nodes = nodes(at: location)
        
        for node in nodes {
            if let name = node.name, name.starts(with: "petal") {
                node.removeFromParent()
                if petals.allSatisfy({ $0.parent == nil }) {
                    let resultText = petals.count % 2 == 0 ? "უყიდე აუცილებლად!" : "სხვა დროისთვის გადადე :)"
                    showResult(resultText)
                }
                break
            }
        }
    }
}

