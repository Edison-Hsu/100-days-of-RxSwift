//
//  06-CurrentDateTime.swift
//  UIKit + RxSwift version: 06-GettingCurrentDateAndTime/6-GettingCurrentDateAndTime/ViewController.swift
//
//  RxSwift mapped each tap to a formatted string and bound it to the label.
//  Here the button stores the date and `Text` formats it.
//

import SwiftUI

struct CurrentDateTimeView: View {
    @State private var now = Date.now

    var body: some View {
        VStack(spacing: 24) {
            Text("Current Date and Time")
                .font(.headline)
                .foregroundStyle(.secondary)

            Text(now.formatted(date: .abbreviated, time: .standard))
                .font(.title2.monospacedDigit())

            Button("Refresh") { now = .now }
                .buttonStyle(.borderedProminent)
        }
    }
}

#Preview {
    NavigationStack { CurrentDateTimeView() }
}
