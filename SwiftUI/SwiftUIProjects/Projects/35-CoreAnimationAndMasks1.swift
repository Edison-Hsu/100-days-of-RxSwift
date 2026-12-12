//
//  35-CoreAnimationAndMasks1.swift
//  UIKit + RxSwift version: 35-CoreAnimationAndMasks1/CoreAnimationAndMasks1/ViewController.swift
//
//  UIKit masked the picture with a star CAShapeLayer and grew it with a
//  CABasicAnimation on `transform.scale`. In SwiftUI any view can be a mask:
//  a custom Star shape with a `scaleEffect`, animated with a timing curve.
//

import SwiftUI

private struct Star: Shape {
    func path(in rect: CGRect) -> Path {
        let center = CGPoint(x: rect.midX, y: rect.midY)
        let outer = min(rect.width, rect.height) / 2
        let inner = outer * 0.45
        var path = Path()
        for point in 0..<10 {
            let radius = point.isMultiple(of: 2) ? outer : inner
            let angle = Double(point) * .pi / 5 - .pi / 2
            let p = CGPoint(x: center.x + radius * cos(angle), y: center.y + radius * sin(angle))
            if point == 0 { path.move(to: p) } else { path.addLine(to: p) }
        }
        path.closeSubpath()
        return path
    }
}

struct CoreAnimationAndMasks1View: View {
    @State private var isRevealed = false

    var body: some View {
        GeometryReader { geometry in
            let fullScale = hypot(geometry.size.width, geometry.size.height) / 120 * 2.5
            LinearGradient(colors: [.pink, .orange, .yellow, .teal],
                           startPoint: .topLeading, endPoint: .bottomTrailing)
                .overlay {
                    Image(systemName: "sparkles")
                        .font(.system(size: 140))
                        .foregroundStyle(.white)
                }
                .mask {
                    Star()
                        .frame(width: 120, height: 120)
                        .scaleEffect(isRevealed ? fullScale : 1)
                }
        }
        .background(.black)
        .toolbar {
            ToolbarItem(placement: .topBarLeading) {
                Button("Reset") { animate(to: false) }
            }
            ToolbarItem(placement: .topBarTrailing) {
                Button("Reveal") { animate(to: true) }
            }
        }
    }

    private func animate(to revealed: Bool) {
        // The same curve as the CAMediaTimingFunction: a small anticipation.
        withAnimation(.timingCurve(0.6, -0.3, 0.3, 1, duration: 0.8)) {
            isRevealed = revealed
        }
    }
}

#Preview {
    NavigationStack { CoreAnimationAndMasks1View() }
}
