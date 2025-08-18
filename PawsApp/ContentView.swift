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
                    if let imageData = pet.photo {
                      if let image = UIImage(data: imageData) { // if image data is valid
                        Image(uiImage: image)
                      }
                    } else { // if no photo is present
                      Image(systemName: "pawprint.circle")
                        .resizable()
                        .scaledToFit()
                        .padding(40)
                        .foregroundStyle(.quaternary)
                    }

                    Spacer()
                    Text(pet.name)
                      .font(.title)
                      .fontWeight(.light)
                      .padding(.vertical, 16)
                    Spacer()
                  } //: VS
                  .frame(
                    minWidth: 0,
                    maxWidth: .infinity,
                    minHeight: 0,
                    maxHeight: .infinity
                  )
                  .background(.ultraThinMaterial)
                  .clipShape(.rect(cornerRadius: 8))
                } //: NAVLINK
                .foregroundStyle(.primary)
              } //: LOOP
            }
          } //: LAZYV
          .padding(.horizontal, 16)
        } //: SCROLL
        .navigationTitle(pets.isEmpty ? "" : "Paws")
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
    .modelContainer(Pet.preview) // to retrieve sample data from the model context via @Query
}
