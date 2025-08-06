//
//  Task8.swift
//  CombineTasks
//
//  Created by Naira on 06.08.2025.
//

import SwiftUI

struct Task8: View {
    @StateObject var dataLoader = DataLoader()
    var body: some View {
        VStack {
            if dataLoader.isLoading {
                ProgressView()
            } else {
                Button("Press me") {
                    dataLoader.fetchData()
                }
                .padding()
                .background(.blue)
                .foregroundStyle(.white)
                .cornerRadius(18)
            }
        }
    }
}

#Preview {
    Task8()
}
