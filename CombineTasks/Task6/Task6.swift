//
//  Task6.swift
//  CombineTasks
//
//  Created by Naira on 04.08.2025.
//

import Combine
import SwiftUI

struct Task6: View {
    private var task6API = Task6API()
    var body: some View {
        Text(/*@START_MENU_TOKEN@*/"Hello, World!"/*@END_MENU_TOKEN@*/)
            .onAppear {
                task6API.run()
            }
    }
}

#Preview {
    Task6()
}
final class Task6API {
    private var cancellable = Set<AnyCancellable>()
    
    func run() {
        let subject = PassthroughSubject<Int, Never>()
        subject
            .flatMap { number in
                Just(number*number)
            }
            .sink { squaredValue in
                print("Square of number: \(squaredValue)")
            }
            .store(in: &cancellable)
        [1,2,3,4,5,6].forEach { subject.send($0) }
    }
}
