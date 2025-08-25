//
//  PhysicsComponent.swift
//  Fall Game
//
//  Created by Thalisson Melo on 23/08/25.
//

import GameplayKit
import SpriteKit

class PhysicsComponent: GKComponent {
    private var body: SKPhysicsBody?

    init(body: SKPhysicsBody) {
        self.body = body
        super.init()
    }

    required init?(coder aDecoder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    override func didAddToEntity() {
        if let node = self.entity?.component(ofType: GKSKNodeComponent.self)?
            .node
        {
            node.physicsBody = self.body
        }
    }
}
