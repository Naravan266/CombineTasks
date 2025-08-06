//
//  PostsViewModel.swift
//  CombineTasks
//
//  Created by Naira on 03.08.2025.
//

import Combine
import Foundation

final class PostsViewModel: ObservableObject {
    @Published var posts: [Post] = []
    
    var cancellables = Set<AnyCancellable>()
    
    let networkService: NetworkService
    
    init(networkService: NetworkService) {
        self.networkService = networkService
    }
    
    func fetchInitialData() {
        networkService.fetchPosts()
            .sink(receiveCompletion: { completion in
                if case .failure(let error) = completion {
                    print("Error: \(error.localizedDescription)")
                }
            }, receiveValue: { [weak self] posts in
                print("Received \(posts.count) posts")
                self?.posts = posts
            })
            .store(in: &cancellables)
    }
}
