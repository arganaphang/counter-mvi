//
//  ContentView.swift
//  Counter MVI
//
//  Created by arga on 06/12/25.
//

import SwiftUI

struct CounterView: View {
    @ObservedObject var store: CounterStore
    var body: some View {
        VStack {
            
            HStack {
                Button("-") {
                    store.send(.decrement)
                }
                Text("Counter: \(store.state.count)")
                Button("+") {
                    store.send(.increment)
                }
            }
            
            Button("Reset") {
                store.send(.reset)
            }
            
            Button("Delayed Decrement") {
                store.send(.delayDecrement(seconds: 2))
            }
            
            Button("Delayed Increment") {
                store.send(.delayIncrement(seconds: 2))
            }
            
            if store.state.isLoading {
                ProgressView()
            }
        }
    }
}

#Preview {
    let store = CounterStore()
    CounterView(store: store)
}
