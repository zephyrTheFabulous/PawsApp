  //
  //  EditPetView.swift
  //  PawsApp
  //
  //  Created by Anthony on 18/8/25.
  //

import SwiftUI
import SwiftData

struct EditPetView: View {
  @Bindable var pet: Pet

  var body: some View {
    Form {
        //MARK: - IMAGE
      if let imageData = pet.photo {
        if let image = UIImage(data: imageData) { // if image data is valid
          Image(uiImage: image)
        }
      } else { // if no photo is present
        CustomContentUnavailableView(
          icon: "pawprint.circle",
          title: "No Photo",
          description: "Add a photo of your favorite pet to make it easier to find them"
        )
        .padding(.top, 16)
      }
        //MARK: - PHOTO PICKER

        //MARK: - TEXT FIELD
      TextField("Name", text: $pet.name) // name input
        .textFieldStyle(.roundedBorder)
        .font(.largeTitle)
        .fontWeight(.light)
        .padding(.vertical, 16)

        //MARK: - BUTTON
      Button {

      } label: {
        Text("Save")
          .font(.title3)
          .fontWeight(.medium)
          .padding(8)
          .frame(minWidth: 0, maxWidth: .infinity)
      }
      .buttonStyle(.borderedProminent)
      .listRowSeparator(.hidden)
      .padding(.bottom, 16)
    }
  }
}

#Preview { // sample data
  NavigationStack {
    do {
      let configuration = ModelConfiguration(isStoredInMemoryOnly: true)
      let container = try! ModelContainer(for: Pet.self, configurations: configuration)
      let sampleData = Pet(name: "Daisy")

      return EditPetView(pet: sampleData)
        .modelContainer(container)
    } catch {
      fatalError("Couldn't load preview data. \(error.localizedDescription)")
    }
  }

}
