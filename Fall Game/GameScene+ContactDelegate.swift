//
//  GameScene+ContactDelegate.swift
//  Fall Game
//
//  Created by Thalisson Melo on 24/08/25.
//

import GameplayKit
import SpriteKit

extension GameScene: SKPhysicsContactDelegate {
    func didBegin(_ contact: SKPhysicsContact) {
        contact.route(between: [.enemy], and: [.ground, .player]) {
            enemyNode,
            otherNode,
            matched in
            if enemyNode.entity is EnemyEntity {
                enemyNode.entity?.component(ofType: HurtComponent.self)?
                    .playHurt()
            }
            
            if otherNode.entity is PlayerEntity {
                otherNode.entity?.component(ofType: HurtComponent.self)?
                    .playHurt()
            }
        }
    }

    private func detectContactBetweenPlayerAndEnemy(
        entityA: GKEntity,
        entityB: GKEntity
    ) {
        if entityA is PlayerEntity && entityB is EnemyEntity {
            entityB.component(ofType: HurtComponent.self)?.playHurt()
        }
    }
}
