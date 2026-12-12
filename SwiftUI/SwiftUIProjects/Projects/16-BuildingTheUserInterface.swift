//
//  16-BuildingTheUserInterface.swift
//  UIKit version: 16-BuildingTheUserInterface/Base.lproj/Main.storyboard
//
//  Part 1 of the Contacts app: only the user interface, filled with the same
//  placeholder text as the storyboard. Projects 17 and 18 add the real data.
//

import SwiftUI

struct BuildingTheUserInterfaceView: View {
    private let placeholder = Contact(
        name: "First Name", avatar: nil, mobile: "123-456-7890",
        email: "first.last@example.com", notes: "Note"
    )

    var body: some View {
        List {
            placeholderSection(title: "RECENT", rows: 3)
            placeholderSection(title: "FRIENDS", rows: 6)
        }
        .listStyle(.plain)
        .toolbar {
            // The buttons are only laid out at this stage, as in the storyboard.
            ToolbarItem(placement: .topBarLeading) {
                Button("Settings", systemImage: "gearshape") {}
            }
            ToolbarItem(placement: .topBarTrailing) {
                Button("Add", systemImage: "plus") {}
            }
        }
    }

    private func placeholderSection(title: String, rows: Int) -> some View {
        Section {
            ForEach(0..<rows, id: \.self) { _ in
                NavigationLink {
                    ContactDetailView(contact: placeholder)
                } label: {
                    ContactRow(contact: placeholder)
                }
            }
        } header: {
            ContactSectionHeader(title: title)
        }
    }
}

#Preview {
    NavigationStack { BuildingTheUserInterfaceView() }
}
