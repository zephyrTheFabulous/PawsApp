//
//  PawsAppApp.swift
//  PawsApp
//
//  Created by Anthony on 17/8/25.
//

import SwiftUI
import SwiftData

@main
struct PawsAppApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
            .modelContainer(for: Pet.self) // container to store the provided model
        }
    }
}
