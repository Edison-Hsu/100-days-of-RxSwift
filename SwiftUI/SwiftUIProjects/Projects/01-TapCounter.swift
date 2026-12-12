//
//  01-TapCounter.swift
//  UIKit + RxSwift version: 01-TapCounter/TapCounter/ViewController.swift
//
//  RxSwift subscribed to `rx.tap` and wrote the new number into the label.
//  In SwiftUI the label reads `count`, so changing the state is enough.
//

import SwiftUI

struct TapCounterView: View {
    @State private var count = 0

    var body: some View {
        VStack(spacing: 40) {
            Text(count, format: .number)
                .font(.system(size: 96, weight: .bold, design: .rounded))
                .contentTransition(.numericText())

            Button("Tap") {
                withAnimation { count += 1 }
            }
            .buttonStyle(.borderedProminent)
            .controlSize(.large)
        }
        .toolbar {
            Button("Reset") {
                withAnimation { count = 0 }
            }
        }
    }
}

#Preview {
    NavigationStack { TapCounterView() }
}
