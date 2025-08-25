//
//  AnimationComponent.swift
//  Fall Game
//
//  Created by Thalisson Melo on 23/08/25.
//

import GameplayKit
import SpriteKit

class AnimationComponent: GKComponent {
    private var idleAction: SKAction
    private var runAction: SKAction
    private var node: SKNode?
    private var stateMachine: GKStateMachine?

    init(idleAction: SKAction, runAction: SKAction) {
        self.idleAction = idleAction
        self.runAction = runAction
        super.init()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    override func didAddToEntity() {
        node = entity?.component(ofType: GKSKNodeComponent.self)?.node
        if let node = node {

            let idleState = IdleState(node: node, action: idleAction)
            let runState = RunState(node: node, action: runAction)

            stateMachine = GKStateMachine(states: [idleState, runState])
            stateMachine?.enter(IdleState.self)
        }
    }

    public func playIdleAnimation() {
        stateMachine?.enterIfNeeded(IdleState.self)

    }

    public func playRunAnimation() {
        stateMachine?.enterIfNeeded(RunState.self)
    }
}
