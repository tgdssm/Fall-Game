//
//  MovementComponent.swift
//  Fall Game
//
//  Created by Thalisson Melo on 23/08/25.
//

import GameplayKit
import SpriteKit

enum Direction: CGFloat {
    case left = -1
    case right = 1
    case none = 0
}

class MovementComponent: GKComponent {

    private var node: SKNode?
    private var speed: CGFloat
    private var direction: Direction = .none

    var animationComponent: AnimationComponent?

    init(speed: CGFloat) {
        self.speed = speed
        super.init()
    }

    required init?(coder aDecoder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    override func didAddToEntity() {
        node = entity?.component(ofType: GKSKNodeComponent.self)?.node
        animationComponent = entity?.component(ofType: AnimationComponent.self)
    }

    override func update(deltaTime seconds: TimeInterval) {
        node?.position.x += speed * direction.rawValue
    }

    public func change(direction: Direction) {
        self.direction = direction

        if self.direction == .none {
            animationComponent?.playIdleAnimation()
        } else {
            node?.xScale = abs(node?.xScale ?? 1) * direction.rawValue
            animationComponent?.playRunAnimation()
        }
    }

}
