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
  @Query private var pets: [Pet] // used to fetch all instances of attached model from storage. Query retrieves pet names from temporary storage

  let layout = [
    GridItem(.flexible(minimum: 120)),
    GridItem(.flexible(minimum: 120))
  ]

    var body: some View {
      NavigationStack {
        ScrollView {
          LazyVGrid(columns: layout) {
            GridRow {
              ForEach(pets) { pet in
                NavigationLink(destination: EmptyView()) {
                  VStack {
                    Spacer()
                    Text(pet.name)
                      .font(.title)
                      .fontWeight(.light)
                      .padding(.vertical, 16)
                    Spacer()
                  }
                }
              } //: LOOP
            }
          }
        } //: SCROLL
        .overlay {
          if pets.isEmpty {
            CustomContentUnavailableView(
              icon: "dog.circle",
              title: "No Photo",
              description: "Add a photo to get started."
            )
          }
        }
      } //: NAV
    }
}

#Preview {
    ContentView()
    .modelContainer(for: Pet.self, inMemory: true) // to test visually
}

#Preview("Sample date") {
  ContentView()
    .modelContainer(Pet.preview) // to retrieve sample data from the model context
}
