//
//  22-SettingTheDate.swift
//  UIKit + RxSwift version: 22-SettingTheDate/SettingTheDate/ViewController.swift
//
//  UIKit read `datePicker.date` when the button's `rx.tap` fired and set the
//  view controller's title with a DateFormatter. Here the DatePicker writes
//  into @State and the title comes from `Date.formatted`.
//

import SwiftUI

struct SettingTheDateView: View {
    @State private var date = Date()
    @State private var title = "Date"

    var body: some View {
        VStack(spacing: 24) {
            DatePicker("Date", selection: $date, displayedComponents: .date)
                .datePickerStyle(.wheel)
                .labelsHidden()
            Button("Set Date") {
                // "MMM dd, yyyy", e.g. "Nov 11, 2016".
                title = date.formatted(.dateTime.month(.abbreviated).day(.twoDigits).year())
            }
            .buttonStyle(.borderedProminent)
            Spacer()
        }
        .padding()
        .toolbar {
            ToolbarItem(placement: .principal) {
                Text(title).font(.headline)
            }
        }
    }
}

#Preview {
    NavigationStack { SettingTheDateView() }
}
