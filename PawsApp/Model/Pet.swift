//
//  Pet.swift
//  PawsApp
//
//  Created by Anthony on 17/8/25.
//

import Foundation
import SwiftData

// stored model
@Model final class Pet {
  var name: String
  @Attribute(.externalStorage) var photo: Data? // specifies custom behavior to the annotated property when managing the owning class. External storage attribute stores the property's value as binary data adjacent to the model storage.

  init(name: String, photo: Data? = nil) {
    self.name = name
    self.photo = photo
  }
}
