//
//  17-TheModelAndControllers.swift
//  UIKit + RxSwift version: 17-TheModelAndControllers/Contacts/ContactsViewController.swift
//
//  Part 2 of the Contacts app: real data from JSON, in two sections.
//  RxSwift bound an Observable of SectionModels to the table through
//  RxDataSources; here the List iterates over the sections directly.
//

import SwiftUI

struct TheModelAndControllersView: View {
    var body: some View {
        List {
            ForEach(ContactData.sections) { section in
                Section {
                    ForEach(section.contacts) { contact in
                        ContactRow(contact: contact)
                    }
                } header: {
                    ContactSectionHeader(title: section.title)
                }
            }
        }
        .listStyle(.plain)
    }
}

#Preview {
    NavigationStack { TheModelAndControllersView() }
}
