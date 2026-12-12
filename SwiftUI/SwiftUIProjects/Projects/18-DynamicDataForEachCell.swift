//
//  18-DynamicDataForEachCell.swift
//  UIKit + RxSwift version: 18-DynamicDataForEachCell/Contacts/ContactsViewController.swift
//
//  Part 3 of the Contacts app: tapping a contact opens its details.
//  RxSwift subscribed to `itemSelected`, instantiated DetailsViewController
//  from the storyboard and copied five strings into it. Here the row is a
//  NavigationLink that hands the whole Contact to the detail view.
//

import SwiftUI

struct DynamicDataForEachCellView: View {
    var body: some View {
        List {
            ForEach(ContactData.sections) { section in
                Section {
                    ForEach(section.contacts) { contact in
                        NavigationLink {
                            ContactDetailView(contact: contact)
                        } label: {
                            ContactRow(contact: contact)
                        }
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
    NavigationStack { DynamicDataForEachCellView() }
}
