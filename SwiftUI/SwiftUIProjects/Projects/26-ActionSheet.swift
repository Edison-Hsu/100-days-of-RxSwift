//
//  26-ActionSheet.swift
//  UIKit + RxSwift version: 26-ActionSheet/ActionSheet/ViewController.swift
//
//  UIKit wrapped a UIAlertController in `Observable.create` so the chosen
//  action could be chained with `flatMapFirst`, and anchored it to a view for
//  iPad. `confirmationDialog` is declared next to the button and shown from
//  a Bool.
//

import SwiftUI

struct ActionSheetView: View {
    @State private var isShowingSheet = false
    @State private var result = "Nothing chosen yet"

    private let actions = ["Messages", "Mail", "Save to Photos"]

    var body: some View {
        VStack(spacing: 16) {
            Button("Share Photo") { isShowingSheet = true }
                .font(.title3.weight(.semibold))
                .confirmationDialog("Share this photo", isPresented: $isShowingSheet,
                                    titleVisibility: .visible) {
                    ForEach(actions, id: \.self) { action in
                        Button(action) { result = "You chose \(action)" }
                    }
                    Button("Cancel", role: .cancel) { result = "Cancelled" }
                } message: {
                    Text("Choose where to send it")
                }
            Text(result)
                .foregroundStyle(.secondary)
        }
    }
}

#Preview {
    NavigationStack { ActionSheetView() }
}
