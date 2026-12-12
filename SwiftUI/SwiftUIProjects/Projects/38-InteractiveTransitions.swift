//
//  38-InteractiveTransitions.swift
//  UIKit + RxSwift version: 38-InteractiveTransitions/InteractiveTransitions/ViewController.swift
//
//  UIKit drove a UIPercentDrivenInteractiveTransition from
//  `UIPanGestureRecognizer.rx.event`: update while dragging, then finish or
//  cancel. In SwiftUI the sheet's offset follows a DragGesture, and on release
//  it animates either off screen or back, using the predicted end of the drag
//  for flicks.
//

import SwiftUI

struct InteractiveTransitionsView: View {
    @State private var isOpen = false
    @State private var dragOffset: CGFloat = 0

    var body: some View {
        GeometryReader { geometry in
            let height = geometry.size.height + geometry.safeAreaInsets.bottom
            ZStack {
                Button("Open") {
                    withAnimation(.easeOut(duration: 0.4)) { isOpen = true }
                }
                .font(.title2.weight(.semibold))
                .frame(maxWidth: .infinity, maxHeight: .infinity)

                Color.indigo
                    .overlay(alignment: .top) {
                        Capsule()
                            .fill(.white.opacity(0.6))
                            .frame(width: 44, height: 6)
                            .padding(.top, 8)
                    }
                    .overlay {
                        Text("Drag down to close")
                            .font(.title3.weight(.semibold))
                            .foregroundStyle(.white)
                    }
                    .ignoresSafeArea(edges: .bottom)
                    .offset(y: isOpen ? max(dragOffset, 0) : height)
                    .gesture(
                        DragGesture()
                            .onChanged { dragOffset = $0.translation.height }
                            .onEnded { value in
                                let shouldClose = value.translation.height > height / 2
                                    || value.predictedEndTranslation.height > height
                                withAnimation(.easeOut(duration: 0.3)) {
                                    if shouldClose { isOpen = false }
                                    dragOffset = 0
                                }
                            }
                    )
                    .allowsHitTesting(isOpen)
            }
        }
    }
}

#Preview {
    NavigationStack { InteractiveTransitionsView() }
}
