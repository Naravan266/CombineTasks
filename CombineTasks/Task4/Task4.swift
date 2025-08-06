//
//  Task4.swift
//  CombineTasks
//
//  Created by Naira on 03.08.2025.
//

import SwiftUI
import Combine

struct Task4: View {
    var task4API = Task4API()
    var body: some View {
        Text(/*@START_MENU_TOKEN@*/"Hello, World!"/*@END_MENU_TOKEN@*/)
            .onAppear {
                task4API.run()
            }
    }
}

#Preview {
    Task4()
}

final class Task4API {
    private var cancellable = Set<AnyCancellable>()
    
    func run() {
        let subject = PassthroughSubject<Int, Never>()
        subject
            .filter {$0.isMultiple(of: 2)}
            .sink { completion in
                print("Completion: \(completion)")
            } receiveValue: { value in
                print("Received even number: \(value)")
            }
            .store(in: &cancellable)
        [1,2,3,4,5,6].forEach { subject.send($0) }
        subject.send(completion: .finished)
    }
}
