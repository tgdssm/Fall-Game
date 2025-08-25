//
//  SpawnEnemyEntity.swift
//  Fall Game
//
//  Created by Thalisson Melo on 25/08/25.
//

import GameplayKit
import SpriteKit

class SpawnEnemyEntity: GKEntity {
    public init(entityManager: SKEntityManager) {
        super.init()

        let node = SKNode()
        self.addComponent(GKSKNodeComponent(node: node))

        let spawnEnemyComponent = SpawnEnemyComponent(
            action: .repeatForever(
                .sequence([
                    .wait(forDuration: 2),
                    .run {
                        entityManager.addEntity(
                            EnemyEntity(
                                position: .init(
                                    x: .random(in: -300...300),
                                    y: 1700
                                ),
                                entityManager: entityManager
                            )
                        )
                    },
                ])
            )
        )
        addComponent(spawnEnemyComponent)
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}
