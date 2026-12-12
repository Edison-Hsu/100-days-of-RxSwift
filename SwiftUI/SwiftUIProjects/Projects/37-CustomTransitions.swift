//
//  37-CustomTransitions.swift
//  UIKit + RxSwift version: 37-CustomTransitions/CustomTransitions/ViewController.swift
//
//  UIKit presented a view controller with a transitioning delegate whose
//  animator grew a CAShapeLayer mask out of the tapped circle. Here the
//  detail is an overlay in the same view, masked by a circle that is
//  positioned on the tapped button and scaled up with animation.
//

import SwiftUI

private struct ColorItem: Identifiable {
    let name: String
    let color: Color
    var id: String { name }
}

private let colorItems = [
    ColorItem(name: "Red", color: .red), ColorItem(name: "Orange", color: .orange),
    ColorItem(name: "Green", color: .green), ColorItem(name: "Teal", color: .teal),
    ColorItem(name: "Blue", color: .blue), ColorItem(name: "Purple", color: .purple),
]

struct CustomTransitionsView: View {
    @State private var selected: ColorItem?
    @State private var origin = CGPoint.zero
    @State private var isExpanded = false

    var body: some View {
        GeometryReader { geometry in
            let radius = hypot(geometry.size.width, geometry.size.height)
            ZStack {
                LazyVGrid(columns: [GridItem(.fixed(80), spacing: 40), GridItem(.fixed(80), spacing: 40)],
                          spacing: 40) {
                    ForEach(colorItems) { item in
                        GeometryReader { buttonGeometry in
                            Circle()
                                .fill(item.color)
                                .onTapGesture {
                                    let frame = buttonGeometry.frame(in: .named("container"))
                                    open(item, at: CGPoint(x: frame.midX, y: frame.midY))
                                }
                        }
                        .frame(width: 80, height: 80)
                    }
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)

                if let selected {
                    selected.color
                        .overlay {
                            VStack(spacing: 24) {
                                Text(selected.name)
                                    .font(.system(size: 44, weight: .heavy))
                                Button("Close", action: close)
                                    .font(.title3.weight(.semibold))
                            }
                            .foregroundStyle(.white)
                        }
                        .mask {
                            Circle()
                                .frame(width: isExpanded ? radius * 2 : 80,
                                       height: isExpanded ? radius * 2 : 80)
                                .position(origin)
                        }
                        .onAppear {
                            withAnimation(.easeInOut(duration: 0.5)) { isExpanded = true }
                        }
                }
            }
            .coordinateSpace(name: "container")
        }
    }

    private func open(_ item: ColorItem, at point: CGPoint) {
        origin = point
        isExpanded = false
        // The overlay grows in its onAppear, once it is on screen.
        selected = item
    }

    private func close() {
        withAnimation(.easeInOut(duration: 0.5)) {
            isExpanded = false
        } completion: {
            selected = nil
        }
    }
}

#Preview {
    NavigationStack { CustomTransitionsView() }
}
