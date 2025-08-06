//
//  Task9.swift
//  CombineTasks
//
//  Created by Naira on 03.08.2025.
//

import SwiftUI

struct Task9: View {
    @StateObject var viewModel = PostsViewModel(networkService: NetworkService())
    var body: some View {
        List(viewModel.posts) { post in
                VStack(alignment: .leading) {
                    Text(post.title)
                        .font(.headline)
                    Text(post.body)
                        .font(.caption)
                        .lineLimit(3)
                }
            }
        .onAppear {
            viewModel.fetchInitialData()
        }
    }
}
#Preview {
    Task9()
}
