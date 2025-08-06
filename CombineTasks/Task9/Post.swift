//
//  Post.swift
//  CombineTasks
//
//  Created by Naira on 03.08.2025.
//

import Foundation

struct Post: Decodable, Equatable, Identifiable {
    let userId: Int
    let id: Int
    let title: String
    let body: String
}
