//
//  Contacts.swift
//  Shared model and views for the Contacts app of projects 16, 17 and 18.
//  The UIKit versions read `dict.json` into `[[String: String]]`; here it is
//  decoded into a `Contact` struct with Codable.
//

import SwiftUI

struct Contact: Identifiable, Hashable, Decodable {
    let name: String
    let avatar: String
    let mobile: String
    let email: String
    let notes: String
    var id: String { name + mobile }
}

struct ContactSection: Identifiable {
    let title: String
    let contacts: [Contact]
    var id: String { title }
}

enum ContactStore {
    /// The three hard-coded "RECENT" contacts of the UIKit version.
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

    /// The "FRIENDS" section, read from `contacts.json` in the app bundle.
    static func loadFriends() -> [Contact] {
        guard let url = Bundle.main.url(forResource: "contacts", withExtension: "json"),
              let data = try? Data(contentsOf: url),
              let contacts = try? JSONDecoder().decode([Contact].self, from: data)
        else { return [] }
        return contacts
    }

    static func loadSections() -> [ContactSection] {
        [
            ContactSection(title: "RECENT", contacts: recent),
            ContactSection(title: "FRIENDS", contacts: loadFriends()),
        ]
    }
}

/// The brown section header color of the UIKit version.
let contactsHeaderColor = Color(red: 139 / 255, green: 87 / 255, blue: 42 / 255)

struct ContactAvatar: View {
    let name: String?
    let size: CGFloat

    var body: some View {
        Group {
            if let name {
                Image(name).resizable().scaledToFill()
            } else {
                Image(systemName: "person.fill")
                    .resizable()
                    .scaledToFit()
                    .padding(size / 5)
                    .foregroundStyle(.white)
                    .background(.gray.opacity(0.5))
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
            ContactAvatar(name: contact.avatar, size: 36)
            Text(contact.name)
        }
    }
}

struct ContactSectionHeader: View {
    let title: String

    var body: some View {
        Text(title)
            .font(.subheadline.bold())
            .foregroundStyle(contactsHeaderColor)
    }
}

/// The details screen: a round avatar, the name, then Mobile, Email and Note.
struct ContactDetailsView: View {
    let avatar: String?
    let name: String
    let mobile: String
    let email: String
    let notes: String

    init(contact: Contact) {
        self.init(avatar: contact.avatar, name: contact.name, mobile: contact.mobile,
                  email: contact.email, notes: contact.notes)
    }

    init(avatar: String?, name: String, mobile: String, email: String, notes: String) {
        self.avatar = avatar
        self.name = name
        self.mobile = mobile
        self.email = email
        self.notes = notes
    }

    var body: some View {
        List {
            Section {
                VStack(spacing: 12) {
                    ContactAvatar(name: avatar, size: 100)
                    Text(name).font(.title2.bold())
                }
                .frame(maxWidth: .infinity)
                .listRowBackground(Color.clear)
            }
            Section {
                LabeledContent("Mobile", value: mobile)
                LabeledContent("Email", value: email)
                VStack(alignment: .leading, spacing: 4) {
                    Text("Note")
                    // Text wraps onto as many lines as it needs, what
                    // `numberOfLines = 0` did for the UILabel.
                    Text(notes).foregroundStyle(.secondary)
                }
            }
        }
        .navigationTitle(name)
        .navigationBarTitleDisplayMode(.inline)
    }
}
