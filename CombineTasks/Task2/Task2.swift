//
//  Task2.swift
//  CombineTasks
//
//  Created by Naira on 03.08.2025.
//

import SwiftUI
import Combine

struct Task2: View {
    
    let subscriber = NewSubscriptionHolder()
    var body: some View {
        Text(/*@START_MENU_TOKEN@*/"Hello, World!"/*@END_MENU_TOKEN@*/)
            .onAppear {
                subscriber.subscribe()
            }
    }
}

#Preview {
    Task2()
}

final class NewSubscriptionHolder {
    private var cancellables = Set<AnyCancellable>()
    
    func subscribe() {
        let publisher = Future<String, Never> { promise in
            DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
                promise(.success("Hello from the future, Combine!"))
            }
        }
        
        publisher.sink { value in
            print(value)
            
        }
        .store(in: &cancellables)
    }
}
