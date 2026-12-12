//
//  18-DynamicDataForEachCell.swift
//  UIKit + RxSwift version: 18-DynamicDataForEachCell/Contacts/ContactsViewController.swift
//
//  Part 4 of the Contacts app: tapping a contact opens its details. UIKit
//  subscribed to `tableView.rx.itemSelected`, instantiated the details view
//  controller from the storyboard, copied five strings into it and pushed it.
//  Here the row is a NavigationLink that carries the Contact value.
//

import SwiftUI

struct DynamicDataForEachCellView: View {
    private let sections = ContactStore.loadSections()

    var body: some View {
        List(sections) { section in
            Section {
                ForEach(section.contacts) { contact in
                    NavigationLink(value: contact) {
                        ContactRow(contact: contact)
                    }
                }
            } header: {
                ContactSectionHeader(title: section.title)
            }
        }
        .navigationDestination(for: Contact.self) { contact in
            ContactDetailsView(contact: contact)
        }
    }
}

#Preview {
    NavigationStack { DynamicDataForEachCellView() }
}
