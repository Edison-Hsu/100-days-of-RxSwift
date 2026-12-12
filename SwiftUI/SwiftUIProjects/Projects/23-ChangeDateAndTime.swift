//
//  23-ChangeDateAndTime.swift
//  UIKit + RxSwift version: 23-ChangeDateAndTime/ChangeDateAndTime/ViewController.swift
//
//  UIKit pushed a picker screen and followed its `datePicker.rx.date` with
//  `flatMapLatest` into a BehaviorRelay. Here the picker screen gets a
//  Binding, so it edits the same @State directly.
//

import SwiftUI

struct ChangeDateAndTimeView: View {
    @State private var date = Date()

    var body: some View {
        VStack(spacing: 12) {
            Text(date, format: .dateTime.weekday(.wide).month(.wide).day().year())
                .font(.title.bold())
                .multilineTextAlignment(.center)
            Text(date, format: .dateTime.hour().minute())
                .font(.system(size: 48, weight: .light).monospacedDigit())
        }
        .padding()
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                NavigationLink("Change") {
                    DatePicker("Date & Time", selection: $date)
                        .datePickerStyle(.graphical)
                        .padding()
                        .frame(maxHeight: .infinity, alignment: .top)
                        .navigationTitle("Set Date & Time")
                }
            }
        }
    }
}

#Preview {
    NavigationStack { ChangeDateAndTimeView() }
}
