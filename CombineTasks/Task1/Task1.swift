//
//  Task1.swift
//  CombineTasks
//
//  Created by Naira on 03.08.2025.
//

import SwiftUI
import Combine

struct Task1: View {
    
    let task1API = Task1API()
    var body: some View {
        Text(/*@START_MENU_TOKEN@*/"Hello, World!"/*@END_MENU_TOKEN@*/)
            .onAppear {
                task1API.run()
            }
    }
}

#Preview {
    Task1()
}

final class Task1API {
    private var cancellables = Set<AnyCancellable>()
    
    func run() {
        let publisher = Just("Hello Combine!")
        
        publisher.sink { value in
            print(value)
        }
        .store(in: &cancellables)
    }
}
