//
//  SKEntityManager.swift
//  Fall Game
//
//  Created by Thalisson Melo on 23/08/25.
//

import GameplayKit
import SpriteKit

class SKEntityManager {
    var entities: Set<GKEntity> = []
    var scene: GameScene

    init(scene: GameScene) {
        self.scene = scene
    }

    func addEntity(_ entity: GKEntity) {
        entities.insert(entity)

        if let node = entity.component(ofType: GKSKNodeComponent.self)?.node {
            scene.addChild(node)
        }
    }

    func removeEntity(_ entity: GKEntity) {
        entities.remove(entity)
    }
}
