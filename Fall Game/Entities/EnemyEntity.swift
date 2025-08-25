//
//  EnemyEntity.swift
//  Fall Game
//
//  Created by Thalisson Melo on 24/08/25.
//

import GameplayKit
import SpriteKit

class EnemyEntity: GKEntity {

    public init(position: CGPoint = .zero, entityManager: SKEntityManager) {
        super.init()

        let node = SKSpriteNode(imageNamed: "Rock Head1")
        node.position = position
        self.addComponent(GKSKNodeComponent(node: node))

        let body = SKPhysicsBody(rectangleOf: .init(width: 320, height: 320))
        body.set(
            category: .enemy,
            collidesWith: [.player, .ground],
            contactsWith: [.player, .ground]
        )
        body.restitution = 0
        self.addComponent(PhysicsComponent(body: body))

        let hurtAnim = SKAction.sequence(
            [
                .animate(
                    with: .init(withFormat: "Rock Head%@", range: 1...4),
                    timePerFrame: 0.1
                ),
                .fadeOut(withDuration: 0.1),
                .run { [weak self] in
                    guard let self = self else { return }
                    entityManager.removeEntity(self)
                },
            ]
        )

        let hurtComp = HurtComponent(
            animation: hurtAnim,
        )
        addComponent(hurtComp)
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    deinit {
        if let node = self.component(ofType: GKSKNodeComponent.self)?.node {
            node.removeFromParent()
        }
    }
}
