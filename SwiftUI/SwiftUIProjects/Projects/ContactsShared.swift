//
//  ContactsShared.swift
//  Shared code for the Contacts projects 16, 17 and 18.
//
//  The UIKit versions kept each contact as a [String: String] dictionary,
//  loaded dict.json with JSONSerialization and fed RxDataSources with
//  SectionModels. Here a Decodable struct and Codable decoding do the same.
//

import SwiftUI

struct Contact: Decodable, Identifiable, Hashable {
    let name: String
    let avatar: String?
    let mobile: String
    let email: String
    let notes: String

    var id: String { "\(name)|\(mobile)" }
}

struct ContactSection: Identifiable {
    let title: String
    let contacts: [Contact]
    var id: String { title }
}

enum ContactData {
    /// Hard-coded in the UIKit version as well.
    static let recent: [Contact] = [
        Contact(
            name: "Mrs. Carolyn Tillman", avatar: "avatar13", mobile: "1-764-949-9148",
            email: "ardella.mueller@hotmail.com",
            notes: "Quod pickled vel post-ironic et. Sit consequatur consectetur quod. Et salvia small batch exercitationem."
        ),
        Contact(
            name: "Geovanni Will", avatar: "avatar14", mobile: "905-253-0435",
            email: "antonina@hotmail.com",
            notes: "Et gentrify enim art party dolorum sint sunt wes anderson. Et cray literally id totam."
        ),
        Contact(
            name: "Edythe Stoltenberg", avatar: "avatar15", mobile: "696-408-8248",
            email: "viviane_lockman@gmail.com",
            notes: "Farm-to-table ea non nesciunt chambray quia. Bitters voluptatem paleo sed."
        ),
    ]

    /// Loaded from Resources/Contacts.json (the UIKit version's dict.json).
    static let friends: [Contact] = loadFriends()

    static let sections = [
        ContactSection(title: "RECENT", contacts: recent),
        ContactSection(title: "FRIENDS", contacts: friends),
    ]

    private static func loadFriends() -> [Contact] {
        guard let url = Bundle.main.url(forResource: "Contacts", withExtension: "json") else {
            assertionFailure("Contacts.json is missing from the app bundle")
            return []
        }
        do {
            return try JSONDecoder().decode([Contact].self, from: Data(contentsOf: url))
        } catch {
            assertionFailure("Could not decode Contacts.json: \(error)")
            return []
        }
    }
}

/// The brown section header colour of the original design.
struct ContactSectionHeader: View {
    let title: String

    var body: some View {
        Text(title)
            .font(.subheadline.bold())
            .foregroundStyle(Color(red: 139 / 255, green: 87 / 255, blue: 42 / 255))
    }
}

/// A round avatar. UIKit drew the image into a 36x36 context and rounded the
/// layer; SwiftUI only needs a frame and a clip shape.
struct AvatarView: View {
    let imageName: String?
    var size: CGFloat = 36

    var body: some View {
        Group {
            if let imageName {
                Image(imageName)
                    .resizable()
                    .scaledToFill()
            } else {
                Image(systemName: "person.crop.circle.fill")
                    .resizable()
                    .foregroundStyle(.secondary)
            }
        }
        .frame(width: size, height: size)
        .clipShape(Circle())
    }
}

struct ContactRow: View {
    let contact: Contact

    var body: some View {
        HStack(spacing: 12) {
            AvatarView(imageName: contact.avatar)
            Text(contact.name)
        }
    }
}

/// UIKit version: DetailsViewController in projects 17 and 18.
struct ContactDetailView: View {
    let contact: Contact

    var body: some View {
        List {
            Section {
                VStack(spacing: 12) {
                    AvatarView(imageName: contact.avatar, size: 100)
                    Text(contact.name)
                        .font(.title2.bold())
                }
                .frame(maxWidth: .infinity)
                .listRowBackground(Color.clear)
            }

            Section {
                LabeledContent("Mobile", value: contact.mobile)
                LabeledContent("Email", value: contact.email)
            }

            Section("Note") {
                // UIKit had to set numberOfLines = 0 and a line break mode;
                // Text wraps onto as many lines as it needs by default.
                Text(contact.notes)
            }
        }
        .listStyle(.insetGrouped)
        .navigationTitle(contact.name)
        .navigationBarTitleDisplayMode(.inline)
    }
}
