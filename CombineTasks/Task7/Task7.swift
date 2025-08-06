//
//  Task7.swift
//  CombineTasks
//
//  Created by Naira on 04.08.2025.
//

import SwiftUI

struct Task7: View {
   @StateObject var viewModel = ButtonViewModel()
    var body: some View {
        VStack {
            Text("Press count: \(viewModel.buttonPressedCounter)")
            
            Button("Press me") {
                viewModel.buttonPressed()
            }
            .padding()
            .background(.blue)
            .foregroundStyle(.white)
            .cornerRadius(18)
        }
        .padding()
    }
}

#Preview {
    Task7()
}
