//
//  CounterIntent.swift
//  Counter MVI
//
//  Created by arga on 06/12/25.
//
import Foundation

enum CounterIntent {
    case increment
    case decrement
    case delayIncrement(seconds: TimeInterval)
    case delayDecrement(seconds: TimeInterval)
    case reset
}
