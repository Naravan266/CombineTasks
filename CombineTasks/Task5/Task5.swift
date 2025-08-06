//
//  Task5.swift
//  CombineTasks
//
//  Created by Naira on 04.08.2025.
//
import Combine
import SwiftUI

struct Task5: View {
    let textInputSimulator = TextInputSimulator()
    var body: some View {
        Text(/*@START_MENU_TOKEN@*/"Hello, World!"/*@END_MENU_TOKEN@*/)
            .onAppear {
                textInputSimulator.simulateTyping("Hello")
            }
    }
}

#Preview {
    Task5()
}

final class TextInputSimulator {
    private let inputSubject = PassthroughSubject<String, Never>()
    private var cancellables = Set<AnyCancellable>()
    private var timer: Timer?
    
    var debouncedText: AnyPublisher<String, Never> {
        inputSubject
            .debounce(for: .seconds(0.3), scheduler: DispatchQueue.main)
            .eraseToAnyPublisher()
    }
    
    init() {
        debouncedText
            .sink { print("DEBOUNCED VALUE: \($0)") }
            .store(in: &cancellables)
    }
    
    func simulateTyping(_ text: String) {
        timer?.invalidate()
        
        var current = ""
        var index = text.startIndex
        let characters = text.map { String($0) }
        
        timer = Timer.scheduledTimer(withTimeInterval: 0.1, repeats: true) { [weak self] timer in
            guard index < text.endIndex else {
                timer.invalidate()
                return
            }
            
            current += characters[text.distance(from: text.startIndex, to: index)]
            print("Input: \(current)")
            self?.inputSubject.send(current)
            index = text.index(after: index)
        }
    }
}
