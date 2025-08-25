//
//  States.swift
//  Fall Game
//
//  Created by Thalisson Melo on 23/08/25.
//

import GameplayKit
import SpriteKit

enum AnimKeys {
    static let base = "anim_base"
    static let enemyHurt = "anim_hurt"
}

class AnimationState: GKState {
    fileprivate weak var node: SKNode?
    fileprivate let action: SKAction

    init(node: SKNode, action: SKAction) {
        self.node = node
        self.action = action
    }

    override func didEnter(from previousState: GKState?) {
        node?.removeAction(forKey: AnimKeys.base)
        node?.run(action, withKey: AnimKeys.base)
    }
}

final class IdleState: AnimationState {}
final class RunState: AnimationState {}

final class NormalHurtState: GKState {}

final class HurtState: AnimationState {
    override func didEnter(from previousState: GKState?) {
        node?.removeAction(forKey: AnimKeys.enemyHurt)
        let seq = SKAction.sequence([
            action,
            .run { [weak self] in
                self?.stateMachine?.enter(NormalHurtState.self)
            },
        ])
        node?.run(seq, withKey: AnimKeys.enemyHurt)
    }
}
