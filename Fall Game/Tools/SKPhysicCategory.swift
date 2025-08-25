//
//  SKPhysicsCategory
//  Fall Game
//
//  Created by Thalisson Melo on 24/08/25.
//

import Foundation
import SpriteKit

public struct SKPhysicsCategory: OptionSet {
    public let rawValue: UInt32
    public init(rawValue: UInt32) { self.rawValue = rawValue }

    public static let none: SKPhysicsCategory = []
    public static let player: SKPhysicsCategory = SKPhysicsCategory(
        rawValue: 1 << 0
    )
    public static let enemy: SKPhysicsCategory = SKPhysicsCategory(
        rawValue: 1 << 1
    )
    public static let ground: SKPhysicsCategory = SKPhysicsCategory(
        rawValue: 1 << 2
    )

    public static let all: SKPhysicsCategory = [.player, .enemy, .ground]

    public static func all(except banned: SKPhysicsCategory)
        -> SKPhysicsCategory
    {
        SKPhysicsCategory(
            rawValue: SKPhysicsCategory.all.rawValue & ~banned.rawValue
        )
    }
}

extension SKPhysicsBody {
    public var category: SKPhysicsCategory {
        get { SKPhysicsCategory(rawValue: categoryBitMask) }
        set { categoryBitMask = newValue.rawValue }
    }
    public var collidesWith: SKPhysicsCategory {
        get { SKPhysicsCategory(rawValue: collisionBitMask) }
        set { collisionBitMask = newValue.rawValue }
    }
    public var contactsWith: SKPhysicsCategory {
        get { SKPhysicsCategory(rawValue: contactTestBitMask) }
        set { contactTestBitMask = newValue.rawValue }
    }

    public func set(
        category: SKPhysicsCategory,
        collidesWith: SKPhysicsCategory = [],
        contactsWith: SKPhysicsCategory = []
    ) {
        self.category = category
        self.collidesWith = collidesWith
        self.contactsWith = contactsWith
    }
}

extension SKPhysicsContact {
    @discardableResult
    func route(
        between leftSet: [SKPhysicsCategory],
        and rightSet: [SKPhysicsCategory],
        _ handler: (_ leftNode: SKNode, _ rightNode: SKNode, _ matchedCategory: SKPhysicsCategory) -> Void
    ) -> Bool {
        guard let aNode = bodyA.node, let bNode = bodyB.node else { return false }
        let ca = SKPhysicsCategory(rawValue: bodyA.categoryBitMask)
        let cb = SKPhysicsCategory(rawValue: bodyB.categoryBitMask)

        for x in leftSet {
            for y in rightSet {
                if ca.contains(x) && cb.contains(y) {
                    handler(aNode, bNode, y)
                    return true
                } else if ca.contains(y) && cb.contains(x) {
                    handler(bNode, aNode, y)
                    return true
                }
            }
        }
        return false
    }
}
