//
//  32-BasicAnimation.swift
//  UIKit + RxSwift version: 32-BasicAnimation/BasicAnimation/ViewController.swift
//
//  UIKit merged five button taps into one stream and changed the view's
//  center, transform, alpha and color inside UIView.animate. In SwiftUI each
//  button changes @State inside withAnimation, and the modifiers animate.
//

import SwiftUI

private let squareColors: [Color] = [.blue, .pink, .green, .orange]

struct BasicAnimationView: View {
    @State private var isMoved = false
    @State private var isScaled = false
    @State private var rotation = 0.0
    @State private var opacity = 1.0
    @State private var colorIndex = 0

    var body: some View {
        VStack {
            RoundedRectangle(cornerRadius: 16)
                .fill(squareColors[colorIndex])
                .frame(width: 120, height: 120)
                .scaleEffect(isScaled ? 1.6 : 1)
                .rotationEffect(.degrees(rotation))
                .opacity(opacity)
                .frame(maxHeight: .infinity, alignment: isMoved ? .top : .center)
                .padding(.top, 40)

            HStack {
                Button("Move") { withAnimation(.easeInOut(duration: 0.5)) { isMoved.toggle() } }
                Button("Scale") { withAnimation(.easeInOut(duration: 0.4)) { isScaled.toggle() } }
                Button("Rotate") { withAnimation(.easeInOut(duration: 0.4)) { rotation += 90 } }
                Button("Fade") {
                    withAnimation(.easeInOut(duration: 0.3)) { opacity = 0 } completion: {
                        withAnimation(.easeInOut(duration: 0.3)) { opacity = 1 }
                    }
                }
                Button("Color") {
                    withAnimation(.easeInOut(duration: 0.4)) {
                        colorIndex = (colorIndex + 1) % squareColors.count
                    }
                }
            }
            .font(.callout.weight(.semibold))
            .frame(maxWidth: .infinity)
            .padding()
        }
    }
}

#Preview {
    NavigationStack { BasicAnimationView() }
}
