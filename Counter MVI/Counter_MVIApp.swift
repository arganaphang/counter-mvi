//
//  Counter_MVIApp.swift
//  Counter MVI
//
//  Created by arga on 06/12/25.
//

import SwiftUI

@main
struct Counter_MVIApp: App {
    var body: some Scene {
        WindowGroup {
            CounterView(store: CounterStore())
        }
    }
}
