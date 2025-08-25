//
//  HurtComponent.swift
//  Fall Game
//
//  Created by Thalisson Melo on 24/08/25.
//

import GameplayKit
import SpriteKit

final class HurtComponent: GKComponent {
    private let animation: SKAction
    private weak var node: SKNode?
    private var stateMachine: GKStateMachine?

    init(animation: SKAction) {
        self.animation = animation
        super.init()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    override func didAddToEntity() {
        node = entity?.component(ofType: GKSKNodeComponent.self)?.node
        if let node {
            let normal = NormalHurtState()
            let hurt = HurtState(node: node, action: animation)
            stateMachine = GKStateMachine(states: [normal, hurt])
        }
    }

    public func playHurt() {
        stateMachine?.enterIfNeeded(HurtState.self)
    }
}
