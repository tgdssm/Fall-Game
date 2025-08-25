//
//  SpawnEnemyComponent.swift
//  Fall Game
//
//  Created by Thalisson Melo on 25/08/25.
//

import GameplayKit
import SpriteKit

class SpawnEnemyComponent: GKComponent {
    var action: SKAction
    var node: SKNode?

    init(action: SKAction) {
        self.action = action
        super.init()
    }

    required init(coder aDecoder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func didAddToEntity() {
        node = entity?.component(ofType: GKSKNodeComponent.self)?.node
        run()
    }
    
    public func run() {
        node?.run(action)
    }
}
