//
//  04-TipCalculator.swift
//  UIKit + RxSwift version: 04-TipCalculator/TipCalculator/ViewController.swift
//
//  RxSwift listened to the slider and the Done button and recalculated.
//  Here tip and total are computed properties, so they are always current.
//

import SwiftUI

struct TipCalculatorView: View {
    @State private var amount: Double?
    @State private var percent = 0.15
    @FocusState private var isEditingAmount: Bool

    private let currencyCode = Locale.current.currency?.identifier ?? "USD"

    private var tip: Double { (amount ?? 0) * percent }
    private var total: Double { (amount ?? 0) + tip }

    var body: some View {
        Form {
            Section("Bill") {
                TextField("Amount", value: $amount, format: .currency(code: currencyCode))
                    .keyboardType(.decimalPad)
                    .focused($isEditingAmount)
            }

            Section {
                Slider(value: $percent, in: 0...0.3, step: 0.01)
            } header: {
                Text("Tip \(percent, format: .percent.precision(.fractionLength(0)))")
            }

            Section {
                LabeledContent("Tip", value: tip, format: .currency(code: currencyCode))
                LabeledContent("Total", value: total, format: .currency(code: currencyCode))
                    .bold()
            }
        }
        .toolbar {
            ToolbarItemGroup(placement: .keyboard) {
                Spacer()
                Button("Done") { isEditingAmount = false }
            }
        }
    }
}

#Preview {
    NavigationStack { TipCalculatorView() }
}
