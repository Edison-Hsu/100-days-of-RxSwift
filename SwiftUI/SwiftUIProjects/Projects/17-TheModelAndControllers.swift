//
//  17-TheModelAndControllers.swift
//  UIKit + RxSwift version: 17-TheModelAndControllers/Contacts/ContactsViewController.swift
//
//  Part 3 of the Contacts app: the data. UIKit bound an `Observable.just` of
//  `SectionModel`s to the table through RxDataSources and drew the headers in
//  a delegate method. SwiftUI's List takes the sections directly.
//

import SwiftUI

struct TheModelAndControllersView: View {
    private let sections = ContactStore.loadSections()

    var body: some View {
        List(sections) { section in
            Section {
                ForEach(section.contacts) { contact in
                    ContactRow(contact: contact)
                }
            } header: {
                ContactSectionHeader(title: section.title)
            }
        }
    }
}

#Preview {
    NavigationStack { TheModelAndControllersView() }
}
