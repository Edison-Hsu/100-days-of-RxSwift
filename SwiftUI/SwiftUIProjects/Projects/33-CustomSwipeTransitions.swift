//
//  33-CustomSwipeTransitions.swift
//  UIKit + RxSwift version: 33-CustomSwipeTransitions/CustomSwipeTransitions/ViewController.swift
//
//  UIKit pushed a new card on `UISwipeGestureRecognizer.rx.event` and gave the
//  navigation controller a custom UIViewControllerAnimatedTransitioning. Here
//  a DragGesture changes the card index, and an asymmetric `.transition`
//  slides the new card in while the old one shrinks and fades.
//

import SwiftUI

private let cardColors: [Color] = [.red, .orange, .yellow, .green, .blue, .purple]

struct CustomSwipeTransitionsView: View {
    @State private var index = 0
    @State private var isForward = true

    var body: some View {
        ZStack {
            card(index)
                .id(index)
                .transition(isForward ? forward : backward)
        }
        .clipped()
        .contentShape(Rectangle())
        .gesture(
            DragGesture(minimumDistance: 30).onEnded { value in
                if value.translation.width < -50 {
                    isForward = true
                    withAnimation(.easeInOut(duration: 0.45)) { index += 1 }
                } else if value.translation.width > 50, index > 0 {
                    isForward = false
                    withAnimation(.easeInOut(duration: 0.45)) { index -= 1 }
                }
            }
        )
        .toolbar {
            ToolbarItem(placement: .principal) {
                Text("Card \(index + 1)").font(.headline)
            }
        }
    }

    private var forward: AnyTransition {
        .asymmetric(insertion: .move(edge: .trailing),
                    removal: .scale(scale: 0.85).combined(with: .opacity))
    }

    private var backward: AnyTransition {
        .asymmetric(insertion: .scale(scale: 0.85).combined(with: .opacity),
                    removal: .move(edge: .trailing))
    }

    private func card(_ index: Int) -> some View {
        cardColors[index % cardColors.count]
            .overlay {
                VStack {
                    Text("\(index + 1)")
                        .font(.system(size: 120, weight: .black))
                    Text("Swipe left for the next card, right to go back")
                        .multilineTextAlignment(.center)
                        .opacity(0.8)
                }
                .foregroundStyle(.white)
                .padding()
            }
            .ignoresSafeArea(edges: .bottom)
    }
}

#Preview {
    NavigationStack { CustomSwipeTransitionsView() }
}
