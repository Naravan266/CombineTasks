//
//  RootView.swift
//  CombineTasks
//
//  Created by Naira on 03.08.2025.
//

import SwiftUI

struct RootView: View {
    var body: some View {
        NavigationView {
            VStack {
                NavigationLink("Task 1", destination: Task1()).padding()
                NavigationLink("Task 2", destination: Task2()).padding()
                NavigationLink("Task 3", destination: Task3()).padding()
                NavigationLink("Task 4", destination: Task4()).padding()
                NavigationLink("Task 5", destination: Task5()).padding()
                NavigationLink("Task 6", destination: Task6()).padding()
                NavigationLink("Task 7", destination: Task7()).padding()
                NavigationLink("Task 8", destination: Task8()).padding()
                NavigationLink("Task 9", destination: Task9()).padding()
            }
        }
        .padding()
    }
}

#Preview {
    RootView()
}
