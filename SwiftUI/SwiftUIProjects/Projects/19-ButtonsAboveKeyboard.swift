//
//  19-ButtonsAboveKeyboard.swift
//  UIKit + RxSwift version: 19-ButtonsAboveKeyboard/TimelineExercises/AddPostViewController.swift
//
//  UIKit built a UIToolbar by hand and set it as the text view's
//  `inputAccessoryView`. In SwiftUI a toolbar item with the `.keyboard`
//  placement appears above the keyboard while the field is focused.
//

import SwiftUI

struct ButtonsAboveKeyboardView: View {
    @State private var text = ""
    @State private var lastTapped = ""
    @FocusState private var isFocused: Bool

    var body: some View {
        VStack(alignment: .leading) {
            TextField("What's happening?", text: $text, axis: .vertical)
                .lineLimit(5...)
                .focused($isFocused)
            if !lastTapped.isEmpty {
                Text(lastTapped)
                    .font(.footnote)
                    .foregroundStyle(.secondary)
            }
            Spacer()
        }
        .padding()
        .onAppear { isFocused = true }
        .toolbar {
            ToolbarItemGroup(placement: .keyboard) {
                Button("Camera", systemImage: "camera.fill") { lastTapped = "Camera tapped" }
                Button("Location", systemImage: "location.fill") { lastTapped = "Location tapped" }
                Spacer()
                Button("Done") { isFocused = false }
            }
        }
    }
}

#Preview {
    NavigationStack { ButtonsAboveKeyboardView() }
}
