//
//  SKTexture+Array.swift
//  Fall Game
//
//  Created by Thalisson Melo on 23/08/25.
//

import SpriteKit

extension Array where Element == SKTexture {
    init(withFormat format: String, range: ClosedRange<Int>) {
        self = range.map { (index) in
            let imageNamed = String(format: format, "\(index)")
            let texture = SKTexture(imageNamed: imageNamed)
            texture.filteringMode = .nearest
            return texture
        }
    }
}
