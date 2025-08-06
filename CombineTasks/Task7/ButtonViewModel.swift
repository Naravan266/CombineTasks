//
//  ButtonViewModel.swift
//  CombineTasks
//
//  Created by Naira on 06.08.2025.
//
import Combine
import Foundation

final class ButtonViewModel: ObservableObject {
    
    // MARK: Properties
    
    private var buttonPressedSubject = PassthroughSubject<Void,Never>()
    private var cancelablles = Set<AnyCancellable>()
    @Published var buttonPressedCounter = 0
    
    init() {
        setupSubscription()
    }
    
    private func setupSubscription() {
        
        buttonPressedSubject
            .map { _ in 1}
            .scan(0,+)
            .receive(on: DispatchQueue.main)
            .sink { [weak self] newValue in
                self?.buttonPressedCounter = newValue
                print("Button pressed! Total button press count \(newValue)")
            }
            .store(in: &cancelablles)
    }
    
    func buttonPressed() {
        buttonPressedSubject.send()
    }
}
