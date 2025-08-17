//
//  CustomContentUnavailableView.swift
//  PawsApp
//
//  Created by Anthony on 17/8/25.
//

import SwiftUI

struct CustomContentUnavailableView: View {
  var icon: String
  var title: String
  var description: String

    var body: some View {
      ContentUnavailableView(
        title,
        systemImage: icon,
        description: Text(description)
      )
      // customized
//      ContentUnavailableView {
//        Image(systemName: icon)
//          .resizable()
//          .scaledToFit()
//          .frame(width: 90)
//        Text(title)
//          .font(.title)
//      } description: {
//        Text(description)
//      }
//      .foregroundStyle(.tertiary)
    }
}

#Preview {
  CustomContentUnavailableView(
    icon: "cat.circle",
    title: "No Photo",
    description: "Add a photo to get started."
  )
}
