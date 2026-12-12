//
//  09-AddPhotoFromCameraRoll.swift
//  UIKit + RxSwift version: 09-AddPhotoFromCameraRoll/AddPhotoFromCameraRoll/ViewController.swift
//
//  UIKit presented a UIImagePickerController through a custom Rx delegate
//  proxy, then scaled the picked image to the text view's width and inserted
//  it as an NSTextAttachment. PhotosPicker needs no delegate and no photo
//  library permission; the photos are shown under the text, scaled to fit the
//  width without stretching.
//

import PhotosUI
import SwiftUI

struct AddPhotoFromCameraRollView: View {
    @State private var text = ""
    @State private var selection: PhotosPickerItem?
    @State private var photos: [PickedPhoto] = []

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 12) {
                TextField("Write something…", text: $text, axis: .vertical)
                    .lineLimit(3...)
                ForEach(photos) { photo in
                    Image(uiImage: photo.image)
                        .resizable()
                        // Keeps the aspect ratio, what the scale factor did in UIKit.
                        .scaledToFit()
                        .frame(maxWidth: .infinity)
                        .clipShape(RoundedRectangle(cornerRadius: 8))
                }
            }
            .padding()
        }
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                PhotosPicker(selection: $selection, matching: .images) {
                    Image(systemName: "photo.badge.plus")
                }
            }
        }
        .task(id: selection) {
            guard let selection,
                  let data = try? await selection.loadTransferable(type: Data.self),
                  let image = UIImage(data: data)
            else { return }
            photos.append(PickedPhoto(image: image))
            self.selection = nil
        }
    }
}

private struct PickedPhoto: Identifiable {
    let id = UUID()
    let image: UIImage
}

#Preview {
    NavigationStack { AddPhotoFromCameraRollView() }
}
