//
//  StateMachine+GKStateMachine.swift
//  Fall Game
//
//  Created by Thalisson Melo on 24/08/25.
//

import GameplayKit

extension GKStateMachine {
    @discardableResult
    func enterIfNeeded<T: GKState>(_ stateClass: T.Type) -> Bool {
        if currentState is T { return false }
        return enter(stateClass)
    }
}
