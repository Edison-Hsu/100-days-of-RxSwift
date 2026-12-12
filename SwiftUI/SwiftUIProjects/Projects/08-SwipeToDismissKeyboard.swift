//
//  08-SwipeToDismissKeyboard.swift
//  UIKit + RxSwift version: 08-SwipeToDismissKeyboard/SwipeToDismissKeyboard/ViewController.swift
//
//  UIKit added a swipe-down gesture recognizer and observed it with RxSwift.
//  SwiftUI has this behaviour built in: `scrollDismissesKeyboard`.
//

import SwiftUI

struct SwipeToDismissKeyboardView: View {
    @State private var text = "Swipe down on the text to dismiss the keyboard."
    @FocusState private var isFocused: Bool

    var body: some View {
        TextEditor(text: $text)
            .font(.title3)
            .padding()
            .focused($isFocused)
            .scrollDismissesKeyboard(.interactively)
            .onAppear { isFocused = true }
    }
}

#Preview {
    NavigationStack { SwipeToDismissKeyboardView() }
}
