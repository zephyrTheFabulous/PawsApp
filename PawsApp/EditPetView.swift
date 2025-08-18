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

        //MARK: - PHOTO PICKER

        //MARK: - TEXT FIELD

        //MARK: - BUTTOn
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
