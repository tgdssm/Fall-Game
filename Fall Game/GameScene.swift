//
//  GameScene.swift
//  Fall Game
//
//  Created by Thalisson Melo on 23/08/25.
//

import GameplayKit
import SpriteKit

class GameScene: SKScene {

    var entityManager: SKEntityManager?
    private var lastUpdateTime: TimeInterval = 0
    weak var playerEntity: PlayerEntity?

    override func sceneDidLoad() {
        entityManager = SKEntityManager(scene: self)

        self.physicsWorld.contactDelegate = self

        let playerEntity = PlayerEntity()
        entityManager?.addEntity(playerEntity)
        self.playerEntity = playerEntity

        let scenarioEntity = ScenarioEntity(
            named: "Level01.sks",
            entityManager: entityManager!
        )
        entityManager?.addEntity(scenarioEntity)

        let cameraNode = SKCameraNode()
        self.addChild(cameraNode)
        self.camera = cameraNode
        self.camera?.setScale(2.5)

        let spawnEnemyEntity = SpawnEnemyEntity(entityManager: entityManager!)
        entityManager?.addEntity(spawnEnemyEntity)
    }

    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
        captureInput(touches)
    }

    override func touchesEnded(_ touches: Set<UITouch>, with event: UIEvent?) {
        playerEntity?.moveComponent?.change(direction: .none)
    }

    override func touchesMoved(_ touches: Set<UITouch>, with event: UIEvent?) {
        captureInput(touches)
    }

    public func captureInput(_ touches: Set<UITouch>) {
        if let location = touches.first?.location(in: self) {
            if location.x < 0 {
                playerEntity?.moveComponent?.change(direction: .left)
            } else {
                playerEntity?.moveComponent?.change(direction: .right)
            }
        }
    }

    override func update(_ currentTime: TimeInterval) {
        if self.lastUpdateTime == 0 {
            self.lastUpdateTime = currentTime
        }

        let dt = currentTime - self.lastUpdateTime

        if let entities = entityManager?.entities {
            for entity in entities {
                entity.update(deltaTime: dt)
            }
        }

        self.lastUpdateTime = currentTime
    }
}
