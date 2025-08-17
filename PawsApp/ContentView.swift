//
//  ContentView.swift
//  PawsApp
//
//  Created by Anthony on 17/8/25.
//

import SwiftUI
import SwiftData

struct ContentView: View {
  @Environment(\.modelContext) var modelContext //modelContext is used for queries and model operations
  @Query private var pets: [Pet] // used to fetch all instances of attached model from storage

    var body: some View {
        VStack {
            Image(systemName: "globe")
                .imageScale(.large)
                .foregroundStyle(.tint)
            Text("Hello, world!")
        }
        .padding()
    }
}

#Preview {
    ContentView()
    .modelContainer(for: Pet.self, inMemory: true) // to test visually
}
