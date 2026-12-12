//
//  28-ImageCarousel.swift
//  UIKit + RxSwift version: 28-ImageCarousel/ImageCarousel/ViewController.swift
//
//  UIKit subclassed UICollectionViewFlowLayout to snap to a card, sized and
//  inset the cards in `viewDidLayoutSubviews`, and mapped `rx.contentOffset`
//  to the caption. Here `.scrollTargetBehavior(.viewAligned)` snaps,
//  `containerRelativeFrame` sizes the cards, and `scrollPosition(id:)`
//  reports the centered card.
//

import SwiftUI

private struct Slide: Identifiable {
    let title: String
    let subtitle: String
    let symbol: String
    let colors: [Color]
    var id: String { title }
}

private let slides = [
    Slide(title: "Sunrise", subtitle: "Start early", symbol: "sunrise.fill", colors: [.orange, .pink]),
    Slide(title: "Ocean", subtitle: "Dive in", symbol: "tortoise.fill", colors: [.teal, .blue]),
    Slide(title: "Forest", subtitle: "Take a walk", symbol: "leaf.fill", colors: [.green, .teal]),
    Slide(title: "Night", subtitle: "Look up", symbol: "moon.stars.fill", colors: [.indigo, .purple]),
    Slide(title: "Storm", subtitle: "Stay inside", symbol: "cloud.bolt.rain.fill", colors: [.gray, .indigo]),
]

struct ImageCarouselView: View {
    @State private var currentID: String? = slides[0].id

    private var current: Slide {
        slides.first { $0.id == currentID } ?? slides[0]
    }

    var body: some View {
        VStack(spacing: 24) {
            ScrollView(.horizontal) {
                LazyHStack(spacing: 16) {
                    ForEach(slides) { slide in
                        RoundedRectangle(cornerRadius: 20)
                            .fill(LinearGradient(colors: slide.colors,
                                                 startPoint: .topLeading, endPoint: .bottomTrailing))
                            .overlay {
                                Image(systemName: slide.symbol)
                                    .font(.system(size: 96))
                                    .foregroundStyle(.white)
                            }
                            .containerRelativeFrame(.horizontal) { width, _ in width * 0.75 }
                            .frame(height: 340)
                            .scrollTransition { content, phase in
                                content.scaleEffect(phase.isIdentity ? 1 : 0.9)
                            }
                    }
                }
                .scrollTargetLayout()
            }
            .contentMargins(.horizontal, 48, for: .scrollContent)
            .scrollTargetBehavior(.viewAligned)
            .scrollIndicators(.hidden)
            .scrollPosition(id: $currentID, anchor: .center)
            .frame(height: 360)

            VStack(spacing: 4) {
                Text(current.title).font(.title.bold())
                Text(current.subtitle).foregroundStyle(.secondary)
            }
            .animation(.default, value: currentID)
        }
        .frame(maxHeight: .infinity)
    }
}

#Preview {
    NavigationStack { ImageCarouselView() }
}
