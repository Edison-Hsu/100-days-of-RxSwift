//
//  20-SaveDateLocationPhoto.swift
//  UIKit + RxSwift version: 20-SaveDateLocationPhoto/SaveDateLocationPhoto/ViewController.swift
//                          and AddPostViewController.swift
//
//  A small timeline: write a post, attach a photo and your location from the
//  buttons above the keyboard, and it is saved with the date. UIKit used a
//  BehaviorRelay of items bound to the table, a delegate protocol to send the
//  new item back, an Rx image picker and an Rx location service. SwiftUI uses
//  @State, a closure, PhotosPicker and LocationFetcher.
//

import PhotosUI
import SwiftUI

private struct TimelinePost: Identifiable {
    let id = UUID()
    let image: UIImage?
    let date: Date
    let content: String
    let location: String?
}

struct SaveDateLocationPhotoView: View {
    @State private var posts: [TimelinePost] = []
    @State private var isAdding = false

    var body: some View {
        List(posts) { post in
            PostRow(post: post)
        }
        .overlay {
            if posts.isEmpty {
                ContentUnavailableView("No Posts", systemImage: "square.and.pencil",
                                       description: Text("Tap + to write one."))
            }
        }
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button("Add Post", systemImage: "plus") { isAdding = true }
            }
        }
        .sheet(isPresented: $isAdding) {
            NavigationStack {
                AddPostView { posts.insert($0, at: 0) }
            }
        }
    }
}

private struct PostRow: View {
    let post: TimelinePost

    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            if let image = post.image {
                Image(uiImage: image)
                    .resizable()
                    .scaledToFill()
                    .frame(width: 64, height: 64)
                    .clipShape(RoundedRectangle(cornerRadius: 6))
            }
            VStack(alignment: .leading, spacing: 4) {
                Text(post.date, format: .dateTime.year().month(.wide).day().hour().minute().second())
                    .font(.caption)
                    .foregroundStyle(.secondary)
                Text(post.content)
                if let location = post.location {
                    Label(location, systemImage: "location.fill")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
            }
        }
    }
}

private struct AddPostView: View {
    let onSave: (TimelinePost) -> Void

    @Environment(\.dismiss) private var dismiss
    @State private var text = ""
    @State private var selection: PhotosPickerItem?
    @State private var image: UIImage?
    @State private var location = LocationFetcher()
    @FocusState private var isFocused: Bool

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            TextField("What's happening?", text: $text, axis: .vertical)
                .lineLimit(5...)
                .focused($isFocused)
            HStack {
                if let address = location.address {
                    Label(address, systemImage: "location.fill")
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                        .lineLimit(1)
                        .minimumScaleFactor(0.6)
                } else if location.isLocating {
                    ProgressView()
                }
                Spacer()
                if let image {
                    Image(uiImage: image)
                        .resizable()
                        .scaledToFill()
                        .frame(width: 40, height: 40)
                        .clipShape(RoundedRectangle(cornerRadius: 4))
                }
            }
            Spacer()
        }
        .padding()
        .navigationTitle("New Post")
        .navigationBarTitleDisplayMode(.inline)
        .onAppear { isFocused = true }
        .toolbar {
            ToolbarItem(placement: .cancellationAction) {
                Button("Cancel") { dismiss() }
            }
            ToolbarItem(placement: .confirmationAction) {
                Button("Done", action: save)
                    .disabled(text.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
            }
            ToolbarItemGroup(placement: .keyboard) {
                PhotosPicker(selection: $selection, matching: .images) {
                    Image(systemName: "camera.fill")
                }
                Button("Location", systemImage: "location.fill") { location.requestLocation() }
                Spacer()
            }
        }
        .task(id: selection) {
            guard let selection,
                  let data = try? await selection.loadTransferable(type: Data.self)
            else { return }
            image = UIImage(data: data)
        }
    }

    private func save() {
        onSave(TimelinePost(image: image, date: .now, content: text, location: location.address))
        dismiss()
    }
}

#Preview {
    NavigationStack { SaveDateLocationPhotoView() }
}
