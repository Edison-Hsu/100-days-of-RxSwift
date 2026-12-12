//
//  34-SpringAnimations.swift
//  UIKit + RxSwift version: 34-SpringAnimations/SpringAnimations/ViewController.swift
//
//  UIKit combined the two sliders' `rx.value` with the tap through
//  `withLatestFrom` and called UIView.animate(usingSpringWithDamping:). Here
//  the sliders bind to @State and the tap runs `withAnimation(.interpolatingSpring)`.
//

import SwiftUI

struct SpringAnimationsView: View {
    @State private var damping = 0.3
    @State private var velocity = 5.0
    @State private var isUp = false

    var body: some View {
        VStack {
            Circle()
                .fill(.pink)
                .frame(width: 80, height: 80)
                .frame(maxHeight: .infinity, alignment: isUp ? .top : .center)
                .padding(.top, 40)
                .onTapGesture {
                    // Damping ratio and initial velocity, like UIView's spring.
                    withAnimation(.interpolatingSpring(duration: 1.2, bounce: 1 - damping,
                                                       initialVelocity: velocity)) {
                        isUp.toggle()
                    }
                }

            VStack(alignment: .leading) {
                Text("Damping: \(damping, format: .number.precision(.fractionLength(2)))")
                Slider(value: $damping, in: 0.1...1)
                Text("Initial velocity: \(velocity, format: .number.precision(.fractionLength(1)))")
                Slider(value: $velocity, in: 0...20)
            }
            .padding()
        }
    }
}

#Preview {
    NavigationStack { SpringAnimationsView() }
}
