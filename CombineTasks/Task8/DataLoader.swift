//
//  DataLoader.swift
//  CombineTasks
//
//  Created by Naira on 06.08.2025.
//

import Foundation
import Combine

final class DataLoader: ObservableObject {
    
    var cancellables = Set<AnyCancellable>()
    @Published var isLoading = false
    
    init() {
        setupSubscription()
    }
    
    private func setupSubscription() {
        $isLoading
            .sink { [weak self] loadingState in
                guard let self = self else { return }
                print("Loading state changed to: \(loadingState ? "Loading..." : "Finished")")
                print("Current status: \(self.isLoading ? "⏳" : "✅")")
            }
            .store(in: &cancellables)
    }
    
    func fetchData() {
        isLoading = true
        
        DispatchQueue.global().asyncAfter(deadline: .now() + 2) { [weak self] in
            guard let self = self else { return }
            DispatchQueue.main.async {
                self.isLoading = false
            }
        }
    }
}
