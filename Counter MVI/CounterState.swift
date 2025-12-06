//
//  CounterState.swift
//  Counter MVI
//
//  Created by arga on 06/12/25.
//

import Foundation

struct CounterState: Equatable {
    var count: Int = 0
    var isLoading: Bool = false
}
