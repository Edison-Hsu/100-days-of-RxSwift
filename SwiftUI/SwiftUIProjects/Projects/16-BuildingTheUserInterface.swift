//
//  16-BuildingTheUserInterface.swift
//  UIKit + RxSwift version: 16-BuildingTheUserInterface/Base.lproj/Main.storyboard
//
//  Part 2 of the Contacts app: only the screens, with placeholder text and no
//  data yet. The storyboard needed a navigation controller, a table view and
//  Auto Layout constraints; SwiftUI lays out List and stacks for every size.
//

import SwiftUI

struct BuildingTheUserInterfaceView: View {
    var body: some View {
        List {
            Section {
                ForEach(0..<6, id: \.self) { _ in
                    NavigationLink {
                        ContactDetailsView(
                            avatar: nil, name: "First Name", mobile: "123-456-7890",
                            email: "first.last@example.com", notes: "Note"
                        )
                    } label: {
                        HStack(spacing: 12) {
                            ContactAvatar(name: nil, size: 36)
                            Text("Name")
                        }
                    }
                }
            } header: {
                ContactSectionHeader(title: "CONTACTS")
            }
        }
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Image(systemName: "gearshape")
            }
        }
    }
}

#Preview {
    NavigationStack { BuildingTheUserInterfaceView() }
}
