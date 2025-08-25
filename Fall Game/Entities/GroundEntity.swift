//
//  GroundEntity.swift
//  Fall Game
//
//  Created by Thalisson Melo on 23/08/25.
//

import GameplayKit
import SpriteKit

class GroundEntity: GKEntity {

    init(size: CGSize, position: CGPoint) {
        super.init()
        
        let node = SKSpriteNode(color: .clear, size: size)
        node.position = position
        self.addComponent(GKSKNodeComponent(node: node))
        
        let physicsBody = SKPhysicsBody(rectangleOf: size)
        physicsBody.isDynamic = false
        physicsBody.affectedByGravity = false
        physicsBody.category = .ground
        self.addComponent(PhysicsComponent(body: physicsBody))
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

}
