  //
  //  EditPetView.swift
  //  PawsApp
  //
  //  Created by Anthony on 18/8/25.
  //

import SwiftUI
import SwiftData
import PhotosUI

struct EditPetView: View {
  @Environment(\.dismiss) private var dismiss
  @Bindable var pet: Pet
  @State private var photosPickerItem: PhotosPickerItem? // storage for a Photos Picker item to save the user’s selection and an image property to store the loaded asset.


  var body: some View {
    Form {
        //MARK: - IMAGE
      if let imageData = pet.photo {
        if let image = UIImage(data: imageData) { // if image data is valid
          Image(uiImage: image)
            .resizable()
            .scaledToFit()
          .clipShape(.rect(cornerRadius: 8))
          .frame(minWidth: 0, maxWidth: .infinity, minHeight: 0, maxHeight: 300)
          .padding(.top)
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
      PhotosPicker(
        selection: $photosPickerItem,
        matching: .images) {
          Label("Select a Photo", systemImage: "photo.badge.plus")
            .frame(minWidth: 0, maxWidth: .infinity)
        }
        .listRowSeparator(.hidden)


        //MARK: - TEXT FIELD
      TextField("Name", text: $pet.name) // name input
        .textFieldStyle(.roundedBorder)
        .font(.largeTitle)
        .fontWeight(.light)
        .padding(.vertical, 16)

        //MARK: - BUTTON
      Button {
        dismiss()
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
    } //: FORM
    .listStyle(.plain)
    .navigationTitle("Edit \(pet.name)")
    .navigationBarTitleDisplayMode(.inline)
    .navigationBarBackButtonHidden()
    .onChange(of: photosPickerItem) {
      Task {
        pet.photo = try? await photosPickerItem?.loadTransferable(type: Data.self)
      } // method attempts to load an instance of the data type we specified from the photos picker item provider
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
