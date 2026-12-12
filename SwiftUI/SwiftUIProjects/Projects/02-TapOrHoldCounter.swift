//
//  02-TapOrHoldCounter.swift
//  UIKit + RxSwift version: 02-TapOrHoldCounter/TapOrHoldCounter/ViewController.swift
//
//  A tap adds one. Holding keeps adding until the finger is lifted.
//  The repeating counter is a `Task` instead of a timer or an Rx interval.
//

import SwiftUI

struct TapOrHoldCounterView: View {
    @State private var count = 0
    @State private var pressStart: Date?
    @State private var holdTask: Task<Void, Never>?

    private let holdDelay: Duration = .milliseconds(300)

    var body: some View {
        VStack(spacing: 40) {
            Text(count, format: .number)
                .font(.system(size: 96, weight: .bold, design: .rounded))
                .contentTransition(.numericText())

            Text("Tap or Hold")
                .font(.title3.bold())
                .foregroundStyle(.white)
                .frame(width: 160, height: 160)
                .background(Circle().fill(pressStart == nil ? Color.accentColor : .orange))
                .onLongPressGesture(minimumDuration: .infinity) {
                } onPressingChanged: { isPressing in
                    isPressing ? pressBegan() : pressEnded()
                }
        }
        .toolbar {
            Button("Reset") {
                withAnimation { count = 0 }
            }
        }
    }

    private func pressBegan() {
        pressStart = .now
        holdTask = Task {
            try? await Task.sleep(for: holdDelay)
            while !Task.isCancelled {
                withAnimation { count += 1 }
                try? await Task.sleep(for: .milliseconds(100))
            }
        }
    }

    private func pressEnded() {
        holdTask?.cancel()
        holdTask = nil
        // A short press that never reached the hold delay counts as one tap.
        if let start = pressStart, Date.now.timeIntervalSince(start) < 0.3 {
            withAnimation { count += 1 }
        }
        pressStart = nil
    }
}

#Preview {
    NavigationStack { TapOrHoldCounterView() }
}
