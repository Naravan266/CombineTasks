//
//  Task3.swift
//  CombineTasks
//
//  Created by Naira on 03.08.2025.
//

import SwiftUI
import Combine

struct Task3: View {
    let task3API = Task3API()
    var body: some View {
        Text(/*@START_MENU_TOKEN@*/"Hello, World!"/*@END_MENU_TOKEN@*/)
            .onAppear {
                task3API.getNameSurname()
            }
    }
}

#Preview {
    Task3()
}

final class Task3API {
    
    private var cancellables = Set<AnyCancellable>()
    
    func getNameSurname() {
        let namePublisher = Just("Petr")
        let surnamePublisher = Just("Ivanov")
        
        namePublisher
            .map { $0.uppercased() }
            .combineLatest(surnamePublisher)
            .map { "\($0) \($1)" }
            .sink { print($0) }
            .store(in: &cancellables)
    }
}
