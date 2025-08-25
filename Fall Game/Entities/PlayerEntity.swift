//
//  PlayerEntity.swift
//  Fall Game
//
//  Created by Thalisson Melo on 23/08/25.
//

import GameplayKit
import SpriteKit

class PlayerEntity: GKEntity {

    var moveComponent: MovementComponent? {
        return component(ofType: MovementComponent.self)
    }

    override init() {
        super.init()
        let node = SKSpriteNode(imageNamed: "idle1.png")
        node.anchorPoint = .init(x: 0.46, y: 0)
        self.addComponent(GKSKNodeComponent(node: node))

        let size = CGSize(width: 28 * 7, height: 40 * 7)
        let body = SKPhysicsBody(
            rectangleOf: size,
            center: .init(x: 0, y: size.height / 2)
        )
        body.set(
            category: .player,
            collidesWith: [.enemy, .ground],
            contactsWith: [.enemy]
        )
        self.addComponent(PhysicsComponent(body: body))

        let animationComp = AnimationComponent(
            idleAction: .repeatForever(
                .animate(
                    with: .init(withFormat: "idle%@.png", range: 1...10),
                    timePerFrame: 0.1
                )
            ),
            runAction: .repeatForever(
                .animate(
                    with: .init(withFormat: "run%@.png", range: 1...10),
                    timePerFrame: 0.1
                )
            )
        )
        self.addComponent(animationComp)

        let movComp = MovementComponent(speed: 12)
        self.addComponent(movComp)

        let hurtComp = HurtComponent(
            animation: .sequence([
                .repeat(
                    .sequence(
                        [
                            .colorize(
                                with: .white,
                                colorBlendFactor: 1,
                                duration: 0.05
                            ),
                            .colorize(
                                with: .black,
                                colorBlendFactor: 1,
                                duration: 0.05
                            ),
                        ]
                    ),
                    count: 5,
                ),
                .colorize(
                    withColorBlendFactor: 0,
                    duration: 0.05
                ),
            ])
        )

        self.addComponent(hurtComp)
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}
