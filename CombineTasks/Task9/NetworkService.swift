//
//  NetworkService.swift
//  CombineTasks
//
//  Created by Naira on 03.08.2025.
//

import Combine
import Foundation


final class NetworkService {
    
    let jsonDecoder: JSONDecoder = {
        let decoder = JSONDecoder()
        decoder.keyDecodingStrategy = .convertFromSnakeCase
        return decoder
    }()
    
    func fetchPosts() -> AnyPublisher<[Post], Error> {
        let url = URL(string: "https://jsonplaceholder.typicode.com/posts")!
        
        return URLSession.shared
            .dataTaskPublisher(for: url)
            .tryMap { output in
                guard
                    let response = output.response as? HTTPURLResponse,
                    response.statusCode == 200
                else {
                    throw URLError(.badServerResponse)
                }
                return output.data
            }
            .decode(type: [Post].self, decoder: jsonDecoder)
            .receive(on: DispatchQueue.main)
            .eraseToAnyPublisher()
    }
}
