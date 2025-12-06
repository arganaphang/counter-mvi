//
//  CounterReducer.swift
//  Counter MVI
//
//  Created by arga on 06/12/25.
//

import Foundation

struct Effect {
    let id: UUID = UUID()
    
    let run: (@escaping (CounterIntent) -> Void) -> Void
}

func counterReducer(state: CounterState, intent: CounterIntent) -> (CounterState, [Effect]) {
    var newState = state
    
    var effects: [Effect] = []
    
    switch intent {
    case .increment:
        newState.isLoading = false
        newState.count += 1
    case .decrement:
        newState.isLoading = false
        newState.count -= 1
    case .delayIncrement(let seconds):
        newState.isLoading = true
        let effect = Effect { callback in
            DispatchQueue.global().asyncAfter(deadline: .now() + seconds) {
                callback(.increment)
            }
        }
        effects.append(effect)
    case .delayDecrement(let seconds):
        let effect = Effect { callback in
            DispatchQueue.global().asyncAfter(deadline: .now() + seconds) {
                callback(.decrement)
            }
        }
        effects.append(effect)
    
    case .reset:
        newState.count = 0
        
    }
    
    return (newState, effects)
}
