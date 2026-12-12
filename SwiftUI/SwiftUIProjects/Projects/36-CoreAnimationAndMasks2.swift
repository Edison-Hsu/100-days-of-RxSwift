//
//  36-CoreAnimationAndMasks2.swift
//  UIKit + RxSwift version: 36-CoreAnimationAndMasks2/CoreAnimationAndMasks2/ViewController.swift
//
//  UIKit masked a CAGradientLayer with a CATextLayer and animated the
//  gradient's `locations` forever, and bound a slider's `rx.value` to a
//  CAShapeLayer's `strokeEnd` with a custom Binder. In SwiftUI the text is
//  the gradient's mask, a repeating animation moves the gradient, and the
//  ring is a Circle trimmed to the slider value.
//

import SwiftUI

struct CoreAnimationAndMasks2View: View {
    @State private var shimmerPhase = -0.2
    @State private var progress = 0.6

    var body: some View {
        VStack(spacing: 40) {
            // Shimmering "slide to unlock" text.
            LinearGradient(
                stops: [
                    .init(color: .gray, location: shimmerPhase),
                    .init(color: .white, location: shimmerPhase + 0.1),
                    .init(color: .gray, location: shimmerPhase + 0.2),
                ],
                startPoint: .leading, endPoint: .trailing
            )
            .frame(height: 44)
            .mask {
                Text("slide to unlock >")
                    .font(.system(size: 28, weight: .light))
            }
            .onAppear {
                withAnimation(.linear(duration: 2).repeatForever(autoreverses: false)) {
                    shimmerPhase = 1
                }
            }

            Spacer()

            // Progress ring.
            ZStack {
                Circle()
                    .stroke(.white.opacity(0.15), lineWidth: 16)
                Circle()
                    .trim(from: 0, to: progress)
                    .stroke(.green, style: StrokeStyle(lineWidth: 16, lineCap: .round))
                    .rotationEffect(.degrees(-90))
                Text(progress, format: .percent.precision(.fractionLength(0)))
                    .font(.system(size: 32, weight: .bold).monospacedDigit())
                    .foregroundStyle(.white)
            }
            .frame(width: 184, height: 184)

            Spacer()

            Slider(value: $progress)
                .padding(.horizontal)
        }
        .padding(.vertical, 40)
        .frame(maxWidth: .infinity)
        .background(.black)
    }
}

#Preview {
    NavigationStack { CoreAnimationAndMasks2View() }
}
