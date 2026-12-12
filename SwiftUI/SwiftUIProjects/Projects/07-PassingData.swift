//
//  07-PassingData.swift
//  UIKit version: 07-PassingDataToAnotherView/PassingDataToAnotherView/ViewController.swift
//
//  UIKit passed the text in `prepare(for:sender:)` during the segue.
//  In SwiftUI the destination view simply takes the text as a parameter.
//

import SwiftUI

struct PassingDataView: View {
    @State private var text = ""

    var body: some View {
        Form {
            TextField("Type something", text: $text)

            NavigationLink("Send") {
                ReceivedTextView(text: text)
            }
            .disabled(text.isEmpty)
        }
    }
}

private struct ReceivedTextView: View {
    let text: String

    var body: some View {
        Text(text)
            .font(.largeTitle)
            .padding()
            .navigationTitle("Second View")
    }
}

#Preview {
    NavigationStack { PassingDataView() }
}
