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
  @State private var path: [Pet] = [] // can't initialize if array is empty(has only type)
  @State private var isEditing = false

  let layout = [
    GridItem(.flexible(minimum: 120)),
    GridItem(.flexible(minimum: 120))
  ]

    // new pet object with default pet name and inserts it into context
  func addPet() {
    isEditing = false
    let pet = Pet(name: "Best Friend")
    modelContext.insert(pet)
    path = [pet]
  }

  var body: some View {
    NavigationStack(path: $path) {
      ScrollView {
        LazyVGrid(columns: layout) {
          GridRow {
            ForEach(pets) { pet in
              NavigationLink(value: pet) {
                VStack {
                  if let imageData = pet.photo {
                    if let image = UIImage(data: imageData) { // if image data is valid
                      Image(uiImage: image)
                        .resizable()
                        .scaledToFit()
                      .clipShape(.rect(cornerRadius: 8))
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
                .overlay(alignment: .topTrailing) {
                  if isEditing {
                    Menu {
                      Button("Delete", systemImage: "trash", role: .destructive) {
                        withAnimation {
                          modelContext.delete(pet)
                          try? modelContext.save()
                        }
                      }
                    } label: {
                      Image(systemName: "trash.circle.fill")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 36, height: 36)
                        .foregroundStyle(.red)
                        .symbolRenderingMode(.multicolor)
                        .padding()
                    }

                  }
                }
              } //: NAVLINK
              .foregroundStyle(.primary)
            } //: LOOP
          }
        } //: LAZYV
        .padding(.horizontal, 16)
      } //: SCROLL
      .navigationTitle(pets.isEmpty ? "" : "Paws")
      .navigationDestination(
        for: Pet.self,
        destination: EditPetView.init
      )
      .toolbar {
        ToolbarItem(placement: .topBarLeading) {
          Button {
            withAnimation {
              isEditing.toggle()
            }
          } label: {
            Image(systemName: "slider.horizontal.3")
          }
        }
        ToolbarItem(placement: .topBarTrailing) {
          Button("Add a New Pet", systemImage: "plus.circle") {
            addPet()
          }
        }
      }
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

#Preview("Sample data") {
  ContentView()
  .modelContainer(Pet.preview) // to retrieve sample data from the model context via @Query
}
